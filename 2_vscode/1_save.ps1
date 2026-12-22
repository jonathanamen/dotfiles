# 1_save.ps1 - Snapshot live VS Code state into this repo
#
# Usage:
#   .\1_save.ps1
#
# Files written:
#   global\settings.json       - live settings
#   global\keybindings.json    - live keybindings
#   global\extensions.snapshot - everything currently installed
#   claude\settings.json       - Claude Code's global settings, the grid's hooks stripped
#   claude\memory\             - Claude Code's memory for the TDBI checkout, mirrored
#
# extensions.txt is NOT overwritten. It is the curated intentional list; the snapshot is live
# reality. Edit extensions.txt by hand when you want to change what a deploy installs.

$ErrorActionPreference = 'Stop'    # exit immediately if any command fails

$RepoDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$GlobalDir = Join-Path $RepoDir 'global'
$ClaudeDir = Join-Path $RepoDir 'claude'
$UserDir = Join-Path $env:APPDATA 'Code\User'

Write-Host '=== VS Code Save ==='

# ── 1. Settings and keybindings ───────────────────────────────────────────────
Write-Host ''
Write-Host '[1/4] Saving settings and keybindings...'

if (-not (Test-Path $UserDir)) {
    Write-Host "      ERROR: VS Code user directory not found at $UserDir"
    exit 1
}

foreach ($file in @('settings.json', 'keybindings.json')) {
    $source = Join-Path $UserDir $file
    if (Test-Path $source) {
        Copy-Item $source (Join-Path $GlobalDir $file) -Force
        Write-Host "      Saved global\$file."
    } else {
        Write-Host "      SKIP: $file does not exist yet on this machine."
    }
}

# ── 2. Installed extensions ───────────────────────────────────────────────────
Write-Host ''
Write-Host '[2/4] Snapshotting installed extensions...'

& code --list-extensions | Out-File -FilePath (Join-Path $GlobalDir 'extensions.snapshot') -Encoding utf8
Write-Host '      Saved global\extensions.snapshot.'

# ── 3. Claude Code global settings ────────────────────────────────────────────
# The allowlist and model choices travel; the grid's hook registrations do not, because each names
# this machine's interpreter and checkout. strip_claude_hooks.py drops them on the way in, and
# 3_deploy.ps1 has setup_machine.py write them back on each machine.
Write-Host ''
Write-Host '[3/4] Saving Claude Code global settings...'

$claudeSettings = Join-Path $env:USERPROFILE '.claude\settings.json'
$python = Join-Path $env:LOCALAPPDATA 'miniforge3\python.exe'
if (-not (Test-Path $claudeSettings)) {
    Write-Host "      SKIP: no $claudeSettings on this machine."
} elseif (-not (Test-Path $python)) {
    Write-Host "      SKIP: Miniforge not found at $python - run 1_conda\3_deploy.ps1 first."
} else {
    New-Item -ItemType Directory -Path $ClaudeDir -Force | Out-Null
    & $python (Join-Path $RepoDir 'strip_claude_hooks.py') $claudeSettings (Join-Path $ClaudeDir 'settings.json')
    if ($LASTEXITCODE -ne 0) {
        Write-Host '      ERROR: could not save the Claude settings.'
        exit 1
    }
    Write-Host '      Saved claude\settings.json (the grid hooks stripped - they are machine-local).'
}

# ── 4. Claude Code memory for the TDBI checkout ──────────────────────────────
# Claude Code keeps its memory per project folder on the machine, so a machine's lessons never
# reached another one: ANGLACHEL's 82 memories had to be carried to ENIAC by hand when it retired
# (000-O-975). The folder is mirrored here so every home machine shares one copy. This is the plain
# dotfiles repo on purpose: the memory holds life and company material, and JAMENLAPTOPMAX carries
# only dotfiles-team, so it never receives it.
Write-Host ''
Write-Host '[4/4] Saving Claude Code memory...'

$memoryRepo = Join-Path $ClaudeDir 'memory'
$memoryLive = Get-ChildItem (Join-Path $env:USERPROFILE '.claude\projects') -Directory -ErrorAction SilentlyContinue |
    Where-Object { $_.Name -like '*-GitHub-TDBI' } |
    ForEach-Object { Join-Path $_.FullName 'memory' } |
    Where-Object { Test-Path $_ } |
    Select-Object -First 1
if (-not $memoryLive) {
    Write-Host '      SKIP: no Claude Code memory folder for a TDBI checkout on this machine.'
} else {
    New-Item -ItemType Directory -Path $memoryRepo -Force | Out-Null
    # Mirror, not merge: a memory deleted on purpose must not come back on the next deploy.
    Get-ChildItem $memoryRepo -File | Where-Object { -not (Test-Path (Join-Path $memoryLive $_.Name)) } | Remove-Item -Force
    Copy-Item (Join-Path $memoryLive '*.md') $memoryRepo -Force
    Write-Host "      Saved claude\memory ($((Get-ChildItem $memoryRepo -File).Count) files) from $memoryLive."
}

Write-Host ''
Write-Host '=== Save complete. Review and commit your changes: ==='
Write-Host ''
Write-Host '    git status'
Write-Host '    git add -A'
Write-Host "    git commit -m 'chore: snapshot vscode config'"
Write-Host '    git push'
