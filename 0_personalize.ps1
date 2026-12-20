# 0_personalize.ps1 - Ask for this machine's personal config, then apply it
#
# Usage:
#   .\0_personalize.ps1              # asks, offering current values as defaults
#   .\0_personalize.ps1 -Defaults    # asks nothing: keeps every current value
#
# Run this BEFORE bootstrap.ps1 on a fresh machine. Safe to run again - it offers your current
# values as defaults, so pressing Enter through it changes nothing. -Defaults is that same Enter
# pressed for you, for a machine whose config.env is already filled in; a value it has no answer
# for falls back to the same default the prompt would have offered.
#
# What it does:
#   - Asks for identity, paths, AI extension and backup-remote capability
#   - Writes them to the shared config.env at the repo root
#   - Configures git identity, and points git at Windows OpenSSH with GitHub over port 443
#   - Writes this machine's attributes into TDBI's config\machine.local.json
#
# It ASKS rather than making you hand-edit config.env. That is deliberate: this runs on a fresh
# machine with possibly no editor set up yet, where "open
# config.env and fill it in" is a worse first instruction than four questions.

param([switch]$Defaults)

$ErrorActionPreference = 'Stop'    # exit immediately if any command fails

$RepoDir = Split-Path -Parent $MyInvocation.MyCommand.Path        # repo root
$DotfilesRoot = $RepoDir
$ConfigFile = Join-Path $DotfilesRoot 'config.env'

# Every file this script writes is UTF-8 with NO byte order mark. `Out-File -Encoding utf8` in
# Windows PowerShell 5.1 writes one, and Python's json.load rejects it ("Unexpected UTF-8 BOM"):
# lib/machine.py catches that as an unreadable file and runs on defaults, so a BOM in
# machine.local.json makes the grid silently ignore every value declared in it.
$Utf8NoBom = New-Object System.Text.UTF8Encoding($false)

Write-Host '================================================'
Write-Host '  dotfiles personalization (Windows, no admin)'
Write-Host '  Run this before bootstrap.ps1'
Write-Host '================================================'
Write-Host ''

# ── Load any existing config so re-running is safe ────────────────────────────
$Config = [ordered]@{}
if (Test-Path $ConfigFile) {
    foreach ($line in Get-Content $ConfigFile) {
        $trimmed = $line.Trim()
        if ($trimmed -eq '' -or $trimmed.StartsWith('#')) { continue }
        $parts = $trimmed -split '=', 2
        if ($parts.Count -eq 2) {
            $Config[$parts[0].Trim()] = $parts[1].Trim().Trim('"').Trim("'")
        }
    }
    Write-Host "Loaded existing config.env - press Enter to keep any current value."
} else {
    Write-Host 'No config.env yet - this will create one.'
}
Write-Host ''

function Ask-Value {
    param([string]$Key, [string]$Prompt, [string]$Fallback = '')

    $current = $Config[$Key]
    if ([string]::IsNullOrWhiteSpace($current)) { $current = $Fallback }

    if ($Defaults -and -not [string]::IsNullOrWhiteSpace($current)) {
        Write-Host "$Prompt [$current] (kept)"
        return $current.Trim()
    }
    if ([string]::IsNullOrWhiteSpace($current)) {
        $answer = Read-Host $Prompt
    } else {
        $answer = Read-Host "$Prompt [$current]"
        if ([string]::IsNullOrWhiteSpace($answer)) { $answer = $current }
    }
    return $answer.Trim()
}

# ── Identity ──────────────────────────────────────────────────────────────────
Write-Host '-- Identity --'
$Config['DOTFILES_USER_NAME'] = Ask-Value 'DOTFILES_USER_NAME' 'Your full name'
$Config['DOTFILES_USER_EMAIL'] = Ask-Value 'DOTFILES_USER_EMAIL' 'Your email'
$Config['DOTFILES_GITHUB_USERNAME'] = Ask-Value 'DOTFILES_GITHUB_USERNAME' 'Your GitHub username'
$Config['DOTFILES_WINDOWS_USERNAME'] = Ask-Value 'DOTFILES_WINDOWS_USERNAME' 'Your Windows username' $env:USERNAME

# ── Paths ─────────────────────────────────────────────────────────────────────
Write-Host ''
Write-Host '-- Paths --'
# ASK WINDOWS where Documents is, never assume %USERPROFILE%\Documents (O-1248). OneDrive commonly
# redirects Documents, and on a redirected machine those are two different folders: the assumed
# path does not exist, so `mkdir -Force` silently CREATES a second Documents that Explorer never
# shows under that name. Found live -- the repos cloned fine, ran fine, and sat outside OneDrive
# entirely, which is the kind of wrong that only surfaces when you go looking for a folder.
$documents = [Environment]::GetFolderPath('MyDocuments')
if ([string]::IsNullOrWhiteSpace($documents)) {
    $documents = Join-Path $env:USERPROFILE 'Documents'    # only if the shell folder is unreadable
}
$defaultGithub = Join-Path $documents 'GitHub'
Write-Host "  Windows reports Documents as: $documents"
$Config['DOTFILES_GITHUB_PATH_WIN'] = Ask-Value 'DOTFILES_GITHUB_PATH_WIN' 'GitHub directory' $defaultGithub

# ── AI extension ──────────────────────────────────────────────────────────────
# A machine with no local admin may not be permitted every assistant, and 'none' is a complete
# answer rather than a missing value. The list is closed on purpose: a free-text extension id
# with a typo installs nothing and reports nothing.
Write-Host ''
Write-Host '-- AI extension --'
Write-Host '  1) GitHub Copilot        (GitHub.copilot)'
Write-Host '  2) Claude Code           (anthropic.claude-code)'
Write-Host '  3) Continue              (Continue.continue)'
Write-Host '  4) None'

$extensionByChoice = @{
    '1' = 'GitHub.copilot'
    '2' = 'anthropic.claude-code'
    '3' = 'Continue.continue'
    '4' = 'none'
}

$currentExtension = $Config['DOTFILES_AI_EXTENSION']
$defaultChoice = '4'
foreach ($entry in $extensionByChoice.GetEnumerator()) {
    if ($entry.Value -eq $currentExtension) { $defaultChoice = $entry.Key }
}

do {
    $choice = if ($Defaults) { $defaultChoice } else { Read-Host "Choose 1-4 [$defaultChoice]" }
    if ([string]::IsNullOrWhiteSpace($choice)) { $choice = $defaultChoice }
    $choice = $choice.Trim()
    if (-not $extensionByChoice.ContainsKey($choice)) {
        Write-Host '      Enter 1, 2, 3 or 4.'
    }
} while (-not $extensionByChoice.ContainsKey($choice))

$Config['DOTFILES_AI_EXTENSION'] = $extensionByChoice[$choice]
Write-Host "      Chose: $($Config['DOTFILES_AI_EXTENSION'])"

# ── Backup remote ─────────────────────────────────────────────────────────────
# This decides whether TDBI's evidence gate BLOCKS or warns. False is the safe answer: it makes
# the gate warn, which is correct for a machine with nowhere to copy L0 content to. Answering
# true when no remote exists creates a gate that can never be cleared.
Write-Host ''
Write-Host '-- git-annex backup remote --'
Write-Host '  Does this machine have a git-annex remote it can actually copy L0 content to?'
Write-Host '  Answer no unless you have deliberately wired one. No is correct for a laptop.'

$currentBackup = $Config['DOTFILES_BACKUP_REMOTE']
$defaultBackup = if ($currentBackup -eq 'true') { 'y' } else { 'n' }
$backupAnswer = if ($Defaults) { $defaultBackup } else { Read-Host "Backup remote available? (y/n) [$defaultBackup]" }
if ([string]::IsNullOrWhiteSpace($backupAnswer)) { $backupAnswer = $defaultBackup }
$Config['DOTFILES_BACKUP_REMOTE'] = if ($backupAnswer.Trim().ToLower().StartsWith('y')) { 'true' } else { 'false' }

# ── First project ─────────────────────────────────────────────────────────────
# Optional, and 'none' is the right answer more often than not. This scaffolds a VS Code workspace
# folder under the COMMITTED 2_vscode/projects/ tree, which means two things: a machine whose work
# is cloned repos rather than scratch projects has no use for it, and it must never be named after
# a client -- a company name in a committed folder is precisely what the gitignored company
# registry exists to keep out of this tree.
Write-Host ''
Write-Host '-- First project (optional) --'
Write-Host '  A VS Code workspace scaffold. Enter none if you do not want one.'
Write-Host '  Never name it after a client: this folder is committed.'
do {
    $Config['DOTFILES_FIRST_PROJECT'] = Ask-Value 'DOTFILES_FIRST_PROJECT' 'First project (p###-name, or none)' 'none'
    $answer = $Config['DOTFILES_FIRST_PROJECT']
    $valid = ($answer -eq 'none') -or ([string]::IsNullOrWhiteSpace($answer)) -or ($answer -match '^p[0-9]{3}-.+')
    if (-not $valid) { Write-Host '      Must look like p008-my-project, or none.' }
} while (-not $valid)
if ([string]::IsNullOrWhiteSpace($Config['DOTFILES_FIRST_PROJECT'])) {
    $Config['DOTFILES_FIRST_PROJECT'] = 'none'
}

# ── Write config.env ──────────────────────────────────────────────────────────
# Written in `KEY="value"` syntax, the shape it had when a bash tree read it too (retired O-1605).
# Kept so an existing machine's config.env still parses; every module here reads it the same way.
Write-Host ''
Write-Host 'Writing config.env...'

$lines = @('# config.env - personal configuration. Gitignored, never committed.',
           "# Written by 0_personalize.ps1", '')
foreach ($key in $Config.Keys) {
    $lines += "$key=`"$($Config[$key])`""
}
[System.IO.File]::WriteAllLines($ConfigFile, [string[]]$lines, $Utf8NoBom)
Write-Host "  Wrote $ConfigFile"

# ── Git identity ──────────────────────────────────────────────────────────────
Write-Host ''
Write-Host 'Configuring git identity...'
if (Get-Command git -ErrorAction SilentlyContinue) {
    & git config --global user.name $Config['DOTFILES_USER_NAME']
    & git config --global user.email $Config['DOTFILES_USER_EMAIL']
    & git config --global init.defaultBranch main
    Write-Host "  Name:  $($Config['DOTFILES_USER_NAME'])"
    Write-Host "  Email: $($Config['DOTFILES_USER_EMAIL'])"
} else {
    Write-Host '  WARNING: git is not on PATH - skipping. Install Git and run this again.'
}

# ── Git over SSH: Windows OpenSSH, GitHub on port 443 ─────────────────────────
# The grid pushes from git on this machine with no one at the keyboard (the close, the grid task),
# so every piece of the SSH path has to answer without a prompt:
#
#   - core.sshCommand names Windows OpenSSH. Git for Windows otherwise uses its OWN bundled ssh,
#     which has no agent and reads a different config, so a key that works from PowerShell's
#     `ssh` is refused by git (ANGLACHEL, O-1605).
#   - GitHub is reached over port 443 (ssh.github.com). Port 22 hangs on networks that throttle
#     it, and a push that hangs blocks a close rather than failing it.
#   - GitHub's host keys are pinned into known_hosts from api.github.com/meta, fetched over HTTPS.
#     An unknown host key is a yes/no prompt, and a prompt with no terminal is a failed push.
#
# The KEY is not here and never will be: a private key does not travel through a repo. Put it in
# %USERPROFILE%\.ssh by hand; 4_test of 2_vscode reports whether git can reach the grid.
Write-Host ''
Write-Host 'Configuring git to reach GitHub over SSH...'
$openSsh = Join-Path $env:WINDIR 'System32\OpenSSH\ssh.exe'
$sshDir = Join-Path $env:USERPROFILE '.ssh'
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host '  WARNING: git is not on PATH - skipping.'
} elseif (-not (Test-Path $openSsh)) {
    Write-Host "  WARNING: Windows OpenSSH not found at $openSsh - skipping. Add the OpenSSH Client"
    Write-Host '  optional feature and run this again.'
} else {
    & git config --global core.sshCommand ($openSsh -replace '\\', '/')
    Write-Host "  core.sshCommand = $($openSsh -replace '\\', '/')"

    New-Item -ItemType Directory -Path $sshDir -Force | Out-Null
    $sshConfig = Join-Path $sshDir 'config'
    $existing = if (Test-Path $sshConfig) { [System.IO.File]::ReadAllText($sshConfig) } else { '' }
    if ($existing -match '(?im)^\s*Host\s+(.*\s)?github\.com(\s|$)') {
        Write-Host "  $sshConfig already has a github.com entry - left as it is."
    } else {
        $block = "Host github.com`n  Hostname ssh.github.com`n  Port 443`n  User git`n"
        $text = if ($existing) { $existing.TrimEnd() + "`n`n" + $block } else { $block }
        [System.IO.File]::WriteAllText($sshConfig, $text, $Utf8NoBom)
        Write-Host "  Wrote the github.com over port 443 entry to $sshConfig"
    }

    $knownHosts = Join-Path $sshDir 'known_hosts'
    $known = if (Test-Path $knownHosts) { [System.IO.File]::ReadAllText($knownHosts) } else { '' }
    if ($known -match [regex]::Escape('[ssh.github.com]:443')) {
        Write-Host '  GitHub host keys already pinned.'
    } else {
        try {
            $meta = Invoke-RestMethod 'https://api.github.com/meta' -UseBasicParsing -TimeoutSec 20
            $pinned = foreach ($key in $meta.ssh_keys) { "[ssh.github.com]:443 $key"; "github.com $key" }
            $text = $known.TrimEnd()
            if ($text) { $text += "`n" }
            $text += ($pinned -join "`n") + "`n"
            [System.IO.File]::WriteAllText($knownHosts, $text, $Utf8NoBom)
            Write-Host "  Pinned $(@($meta.ssh_keys).Count) GitHub host key(s) into $knownHosts"
        } catch {
            Write-Host "  WARNING: could not fetch GitHub's host keys ($($_.Exception.Message))."
            Write-Host '  The first push will stop at a host key prompt. Run this again when online.'
        }
    }

    $keys = @(Get-ChildItem $sshDir -Filter 'id_*' -ErrorAction SilentlyContinue | Where-Object { $_.Extension -ne '.pub' })
    if ($keys.Count -eq 0) {
        Write-Host "  NOTE: no private key in $sshDir yet. Put this machine's GitHub key there by hand."
    }
}

# ── Machine attributes for TDBI ───────────────────────────────────────────────
# Written only if a TDBI checkout is there. dotfiles is normally deployed BEFORE the repos are
# cloned, so a missing TDBI is the ordinary case on a fresh machine, not a failure: print the
# file and where it goes, and carry on.
Write-Host ''
Write-Host 'Recording machine attributes for TDBI...'

$machineName = $env:COMPUTERNAME.ToUpper()
$tdbiRoot = Join-Path (Split-Path -Parent $DotfilesRoot) 'TDBI'
$pythonPath = Join-Path $env:LOCALAPPDATA 'miniforge3\python.exe'

$machine = [ordered]@{
    platform      = 'windows'
    backup_remote = ($Config['DOTFILES_BACKUP_REMOTE'] -eq 'true')
    ai_extension  = $Config['DOTFILES_AI_EXTENSION']
    python        = $pythonPath
}
$machineJson = $machine | ConvertTo-Json

$tdbiConfig = Join-Path $tdbiRoot 'config'
if (Test-Path $tdbiConfig) {
    $target = Join-Path $tdbiConfig 'machine.local.json'
    [System.IO.File]::WriteAllText($target, ($machineJson -replace "`r`n", "`n") + "`n", $Utf8NoBom)
    Write-Host "  Wrote $target"
    Write-Host "  Machine: $machineName"
} else {
    Write-Host "  No TDBI checkout at $tdbiRoot - nothing written."
    Write-Host '  After you clone TDBI, save this as TDBI\config\machine.local.json:'
    Write-Host ''
    $machineJson -split "`n" | ForEach-Object { Write-Host "    $_" }
}

# ── Summary ───────────────────────────────────────────────────────────────────
Write-Host ''
Write-Host '================================================'
Write-Host '  Personalization complete.'
Write-Host ''
Write-Host "  Machine:   $machineName"
Write-Host "  Name:      $($Config['DOTFILES_USER_NAME'])"
Write-Host "  GitHub:    $($Config['DOTFILES_GITHUB_USERNAME'])"
Write-Host "  AI:        $($Config['DOTFILES_AI_EXTENSION'])"
Write-Host "  Backup:    $($Config['DOTFILES_BACKUP_REMOTE'])"
Write-Host ''
Write-Host '  Next step: .\bootstrap.ps1'
Write-Host '================================================'
