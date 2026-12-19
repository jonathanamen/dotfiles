# 3_deploy.ps1 - Install Node.js LTS into the user profile, with no elevation
#
# Usage:
#   .\3_deploy.ps1
#
# What it does:
#   - Downloads the current LTS zip for win-x64 from nodejs.org and checks it against the release's
#     SHASUMS256.txt before extracting anything
#   - Extracts it to %LOCALAPPDATA%\nodejs
#   - Puts that folder on the USER PATH
#
# The portable zip, not the MSI: the MSI installs machine-wide and asks for elevation, which this
# tree never does. The zip is the same node, and it lives entirely in the user profile.
#
# WHY THE USER PATH AND NOT THE PROFILE. Everything else here puts PATH in the PowerShell profile,
# which 3_shell owns. Node is the exception on purpose: the tcg tests call a bare `npm`, and they run
# from processes that never load a profile -- an assistant's shell tool and the close that runs a
# workspace's gate tests. A PATH only the profile knows is a PATH those processes never see
# (O-1605). A process started BEFORE this deploy keeps its old PATH, so restart VS Code after it.
#
# Already installed? Nothing is downloaded. Run 2_wipe.ps1 first to move to a newer LTS.

$ErrorActionPreference = 'Stop'    # exit immediately if any command fails

$NodeDir = Join-Path $env:LOCALAPPDATA 'nodejs'

Write-Host '=== Node Deploy ==='

$identity = [Security.Principal.WindowsIdentity]::GetCurrent()
$principal = New-Object Security.Principal.WindowsPrincipal($identity)
if ($principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host 'ERROR: Do not run this as Administrator.'
    exit 1
}

# ── 1. Install ────────────────────────────────────────────────────────────────
Write-Host ''
Write-Host '[1/2] Installing Node.js LTS...'

if (Test-Path (Join-Path $NodeDir 'node.exe')) {
    Write-Host "      Already installed at $NodeDir - skipping download."
} else {
    $previousProgress = $ProgressPreference
    $ProgressPreference = 'SilentlyContinue'    # progress rendering slows Invoke-WebRequest badly
    try {
        # Assigned first, then piped. PowerShell 5.1 hands Invoke-RestMethod's JSON array down a
        # pipeline as ONE object, so piping it straight into Where-Object "found" every release at
        # once and asked for a zip named after all of them. Assignment enumerates it.
        $releases = Invoke-RestMethod 'https://nodejs.org/dist/index.json'
        $lts = $releases | Where-Object { $_.lts } | Select-Object -First 1
        $version = $lts.version
        $name = "node-$version-win-x64"
        Write-Host "      Current LTS: $version ($($lts.lts))"

        $work = Join-Path $env:TEMP "dotfiles-node-$version"
        New-Item -ItemType Directory -Path $work -Force | Out-Null
        $zip = Join-Path $work "$name.zip"
        Invoke-WebRequest "https://nodejs.org/dist/$version/$name.zip" -OutFile $zip -UseBasicParsing

        # Checked before it is unpacked, so a truncated or tampered download never becomes the
        # interpreter every node script on this machine runs.
        $sums = (Invoke-WebRequest "https://nodejs.org/dist/$version/SHASUMS256.txt" -UseBasicParsing).Content
        $want = (($sums -split "`n") | Where-Object { $_ -match " $([regex]::Escape($name)).zip$" }) -replace '\s+.*', ''
        $got = (Get-FileHash $zip -Algorithm SHA256).Hash.ToLower()
        if (-not $want -or $want.Trim() -ne $got) {
            Write-Host "      ERROR: checksum mismatch for $name.zip - nothing installed."
            exit 1
        }
        Write-Host '      Checksum verified.'

        Expand-Archive $zip -DestinationPath $work -Force
        Move-Item (Join-Path $work $name) $NodeDir
        Remove-Item $work -Recurse -Force -ErrorAction SilentlyContinue
        Write-Host "      Installed to $NodeDir."
    } finally {
        $ProgressPreference = $previousProgress
    }
}

# ── 2. User PATH ──────────────────────────────────────────────────────────────
Write-Host ''
Write-Host '[2/2] Putting node on the user PATH...'

$userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
$entries = @(if ($userPath) { $userPath -split ';' | Where-Object { $_ -ne '' } })
if ($entries -contains $NodeDir) {
    Write-Host '      Already on the user PATH.'
} else {
    [Environment]::SetEnvironmentVariable('Path', (($entries + $NodeDir) -join ';'), 'User')
    Write-Host "      Added $NodeDir. Restart VS Code so its processes see it."
}

Write-Host ''
& (Join-Path $NodeDir 'node.exe') --version
Write-Host '=== Node deploy complete. ==='
