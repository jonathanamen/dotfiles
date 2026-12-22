# 3_deploy.ps1 - Deploy VS Code settings, keybindings and extensions
#
# Usage:
#   .\3_deploy.ps1                       # global config only
#   .\3_deploy.ps1 p008-arcane-predictive  # global + project config
#
# What it does:
#   - Copies the SHARED global settings and keybindings into %APPDATA%\Code\User
#   - Installs the shared curated extension list
#   - Installs the AI extension this machine chose in config.env, if any
#   - Copies claude\settings.json to %USERPROFILE%\.claude\settings.json
#   - Copies claude\memory into Claude Code's memory folder for the TDBI checkout
#   - Runs TDBI's setup_machine.py, which registers the grid hooks the saved settings left out

$ErrorActionPreference = 'Stop'    # exit immediately if any command fails

# ── Calling `code` without letting a warning kill the deploy (O-1248) ─────────
# `code.cmd` is a node wrapper, and node writes deprecation warnings to STDERR. In PowerShell 5.1
# any stderr line from a NATIVE command is wrapped in a NativeCommandError, which under
# ErrorActionPreference 'Stop' is terminating -- so a DeprecationWarning about `url.parse()` aborted
# the whole bootstrap on the FIRST extension, after installing it successfully with exit code 0.
#
# Found on first contact with a real machine (JAMENLAPTOP), which is the entire reason T7 exists.
#
# The exit CODE is the truth about whether a native command worked; its stderr is not. So: drop the
# preference for the duration of the call, let the warning print where it can be read, and judge the
# result on $LASTEXITCODE.
function Invoke-Code {
    param([Parameter(Mandatory)][string[]]$Arguments, [string]$What)

    $previous = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try {
        & code @Arguments
        $code = $LASTEXITCODE
    } finally {
        $ErrorActionPreference = $previous
    }

    if ($code -ne 0) {
        # A failed extension install must not abort the rest of the deploy. It is reported and the
        # loop continues -- one unavailable extension is not a reason to leave the machine half
        # configured, and 4_test.ps1 is what decides whether the result is acceptable.
        Write-Host "      WARNING: $What failed (exit $code)"
        return $false
    }
    return $true
}

$RepoDir = Split-Path -Parent $MyInvocation.MyCommand.Path            # 2_vscode
$DotfilesRoot = Split-Path -Parent $RepoDir      # repo root
$GlobalDir = Join-Path $RepoDir 'global'
$ProjectsDir = Join-Path $RepoDir 'projects'
$ClaudeSource = Join-Path $RepoDir 'claude\settings.json'
$UserDir = Join-Path $env:APPDATA 'Code\User'                         # where the Windows UI reads
$Project = $args[0]

# ── Load config.env for the AI extension choice ───────────────────────────────
# config.env keeps the `KEY="value"` shape it had when a bash tree read it too. Parsed here rather
# than sourced; the shape is kept so an existing machine's config.env still reads.
$Config = @{}
$ConfigFile = Join-Path $DotfilesRoot 'config.env'
if (Test-Path $ConfigFile) {
    foreach ($line in Get-Content $ConfigFile) {
        $trimmed = $line.Trim()
        if ($trimmed -eq '' -or $trimmed.StartsWith('#')) { continue }
        $parts = $trimmed -split '=', 2
        if ($parts.Count -eq 2) {
            $Config[$parts[0].Trim()] = $parts[1].Trim().Trim('"').Trim("'")
        }
    }
}

Write-Host '=== VS Code Deploy ==='

# ── 1. Global settings ────────────────────────────────────────────────────────
Write-Host ''
Write-Host '[1/6] Copying global VS Code settings...'

if (-not (Test-Path $UserDir)) {
    New-Item -ItemType Directory -Path $UserDir -Force | Out-Null
}
Copy-Item (Join-Path $GlobalDir 'settings.json')    (Join-Path $UserDir 'settings.json')    -Force
Copy-Item (Join-Path $GlobalDir 'keybindings.json') (Join-Path $UserDir 'keybindings.json') -Force
Write-Host "      settings.json and keybindings.json copied to $UserDir."

# ── 2. Global extensions ──────────────────────────────────────────────────────
Write-Host ''
Write-Host '[2/6] Installing global extensions...'

$failedExtensions = @()
Get-Content (Join-Path $GlobalDir 'extensions.txt') |
    ForEach-Object { $_.Trim() } |
    Where-Object { $_ -ne '' -and -not $_.StartsWith('#') } |
    ForEach-Object {
        Write-Host "      Installing $_"
        if (-not (Invoke-Code @('--install-extension', $_, '--force') "install $_")) {
            $script:failedExtensions += $_
        }
    }
if ($failedExtensions.Count -gt 0) {
    Write-Host "      Global extensions done, $($failedExtensions.Count) failed: $($failedExtensions -join ', ')"
} else {
    Write-Host '      Global extensions done.'
}

# ── 3. The AI extension this machine chose ────────────────────────────────────
# A machine with no admin rights may not be permitted Claude Code at all, so which assistant gets
# installed is a per-machine decision, recorded in config.env by 0_personalize. 'none' is a valid
# and complete answer, not a missing value.
Write-Host ''
Write-Host '[3/6] Installing the AI extension for this machine...'

$aiExtension = $Config['DOTFILES_AI_EXTENSION']
if ([string]::IsNullOrWhiteSpace($aiExtension) -or $aiExtension -eq 'none') {
    Write-Host '      None chosen - skipping.'
} else {
    # Already listed? Then there is nothing to do, and forcing a reinstall only risks disturbing a
    # working one.
    $installed = @(& code --list-extensions)
    if ($installed | Where-Object { $_ -ieq $aiExtension }) {
        Write-Host "      $aiExtension already installed - skipping."
    } elseif (-not (Invoke-Code @('--install-extension', $aiExtension, '--force') "install $aiExtension")) {
        # A failure here is NOT necessarily a missing extension (O-1248). VS Code now SHIPS
        # Copilot: installing GitHub.copilot pulls GitHub.copilot-chat, and the bundled built-in is
        # newer than the marketplace version that dependency resolves to, so the CLI refuses to
        # downgrade and exits 1. Found on a real machine, where the extension was present the whole
        # time. Built-ins never appear in --list-extensions, so neither the install nor the listing
        # can prove the thing is absent.
        Write-Host ''
        Write-Host "      $aiExtension did not install. On a current VS Code this usually means it"
        Write-Host '      is BUILT IN and therefore already available -- built-in extensions are'
        Write-Host '      invisible to --list-extensions, so this cannot be confirmed from the CLI.'
        Write-Host '      Check the Extensions panel. If it is there, set DOTFILES_AI_EXTENSION=none'
        Write-Host '      so this step stops trying to install what VS Code already gives you.'
    }
}

# ── 4. Project config (optional) ──────────────────────────────────────────────
Write-Host ''
if ([string]::IsNullOrWhiteSpace($Project)) {
    Write-Host '[4/6] No project specified - skipping project config.'
    if (Test-Path $ProjectsDir) {
        Write-Host '      Available projects:'
        Get-ChildItem $ProjectsDir -Directory | ForEach-Object { Write-Host "        - $($_.Name)" }
    }
} else {
    $projectDir = Join-Path $ProjectsDir $Project
    if (-not (Test-Path $projectDir)) {
        Write-Host "[4/6] ERROR: project not found: $projectDir"
        exit 1
    }
    Write-Host "[4/6] Applying project config: $Project"
    $projectExtensions = Join-Path $projectDir 'extensions.txt'
    if (Test-Path $projectExtensions) {
        Get-Content $projectExtensions |
            ForEach-Object { $_.Trim() } |
            Where-Object { $_ -ne '' -and -not $_.StartsWith('#') } |
            ForEach-Object {
                Write-Host "      Installing $_"
                Invoke-Code @('--install-extension', $_, '--force') "install $_" | Out-Null
            }
    }
    Write-Host '      Project extensions done.'
    Write-Host "      Project settings.json stays in the repo - open $projectDir as a workspace."
}

# ── 5. Claude Code global settings ────────────────────────────────────────────
# Copied BEFORE setup_machine runs below, because the saved file carries no grid hooks and
# setup_machine is what writes them back for this machine's interpreter and checkout.
Write-Host ''
Write-Host '[5/6] Deploying Claude Code global settings...'

$claudeDest = Join-Path $env:USERPROFILE '.claude\settings.json'
if (Test-Path $ClaudeSource) {
    New-Item -ItemType Directory -Path (Split-Path -Parent $claudeDest) -Force | Out-Null
    Copy-Item $ClaudeSource $claudeDest -Force
    Write-Host "      claude\settings.json copied to $claudeDest."
} else {
    Write-Host '      claude\settings.json not in the repo - skipping.'
}

# Claude Code's memory for the TDBI checkout, saved by 1_save.ps1 (000-O-975). Claude Code keys the
# folder by the checkout's path with every character that is not a letter or digit turned into a
# dash, so it is derived from where TDBI lives on this machine. Copied over, never mirrored: a
# memory written here since the last save is kept, and the next save carries it to the repo.
$memorySource = Join-Path $RepoDir 'claude\memory'
$tdbiCheckout = $Config['DOTFILES_GITHUB_PATH_WIN']
if ([string]::IsNullOrWhiteSpace($tdbiCheckout)) {
    $tdbiCheckout = Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'GitHub'
}
$tdbiCheckout = Join-Path $tdbiCheckout 'TDBI'
if ((Test-Path $memorySource) -and (Test-Path $tdbiCheckout)) {
    $slug = ($tdbiCheckout.Substring(0, 1).ToLower() + $tdbiCheckout.Substring(1)) -replace '[^A-Za-z0-9]', '-'
    $memoryDest = Join-Path $env:USERPROFILE ".claude\projects\$slug\memory"
    New-Item -ItemType Directory -Path $memoryDest -Force | Out-Null
    Copy-Item (Join-Path $memorySource '*.md') $memoryDest -Force
    Write-Host "      claude\memory copied to $memoryDest."
} else {
    Write-Host '      No claude\memory in the repo or no TDBI checkout here - skipping memory.'
}

# ── 6. The grid hooks (l0-sync, terminate-queue notice; raw-sync retired O-1385) ─────────────────────────────────────────────────
# The transcript capture, registered on the machine rather than committed (O-1255). The command
# names this machine's interpreter and checkout; a committed one from another machine -
# once `wsl.exe bash -c "~/miniforge3/..."` - cannot run here at all. TDBI owns the command shape via
# machine.invocation(); this module owns knowing it is deploy time.
#
# It registers for BOTH assistants. Which one drives is a property of the machine, and on a
# no-admin machine it may well be Copilot, which fires the same VS Code-compatible Stop event.
#
# Now the whole machine setup, not the hooks alone (O-1578): TDBI's setup_machine.py pulls TDBI and
# every corpus, then writes the shims, the assistant and git hooks and the grid's scheduled task,
# and reports any index on a stale recipe. Every step is safe to repeat.
Write-Host ''
Write-Host '[6/6] Setting up this machine for the grid (pull, shims, hooks, grid task, indexes)...'

$githubPath = $Config['DOTFILES_GITHUB_PATH_WIN']
if ([string]::IsNullOrWhiteSpace($githubPath)) {
    $documents = [Environment]::GetFolderPath('MyDocuments')
    if ([string]::IsNullOrWhiteSpace($documents)) {
        $documents = Join-Path $env:USERPROFILE 'Documents'
    }
    $githubPath = Join-Path $documents 'GitHub'
}
$registrar = Join-Path $githubPath 'TDBI\tools\setup_machine.py'
$python = Join-Path $env:LOCALAPPDATA 'miniforge3\python.exe'

if (-not (Test-Path $registrar)) {
    Write-Host "      No TDBI checkout at $githubPath\TDBI - skipping."
    Write-Host '      Without this the session transcript is never captured.'
} elseif (-not (Test-Path $python)) {
    Write-Host "      Miniforge not found at $python - run 1_conda\3_deploy.ps1 first. Skipping."
} else {
    & $python $registrar
    if ($LASTEXITCODE -ne 0) {
        Write-Host '      WARNING: some setup steps need attention: see the BAD lines above.'
    }
}

Write-Host ''
Write-Host '=== VS Code deploy complete. ==='
