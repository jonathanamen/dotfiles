# 3_deploy.ps1 - Install Miniforge into the user profile and install base packages
#
# Usage:
#   .\3_deploy.ps1
#
# What it does:
#   - Downloads the Miniforge Windows installer
#   - Installs it in "Just Me" mode into %LOCALAPPDATA%\miniforge3 (no elevation)
#   - Installs the shared base package list from ..\1_conda\base-packages.txt
#
# The package list lives beside this script in base-packages.txt, a pip requirements file. The
# Windows-only extras are windows-packages.txt.

$ErrorActionPreference = 'Stop'    # exit immediately if any command fails

$RepoDir = Split-Path -Parent $MyInvocation.MyCommand.Path            # 1_conda
$DotfilesRoot = Split-Path -Parent $RepoDir      # repo root
$PackagesFile = Join-Path $DotfilesRoot '1_conda\base-packages.txt'
$MiniforgeDir = Join-Path $env:LOCALAPPDATA 'miniforge3'
$CondaExe = Join-Path $MiniforgeDir 'Scripts\conda.exe'
$PythonExe = Join-Path $MiniforgeDir 'python.exe'    # the base env's python, which owns pip

Write-Host '=== Conda Deploy ==='

# ── Refuse to run elevated ────────────────────────────────────────────────────
$identity = [Security.Principal.WindowsIdentity]::GetCurrent()
$principal = New-Object Security.Principal.WindowsPrincipal($identity)
if ($principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host 'ERROR: Do not run this as Administrator.'
    exit 1
}

# ── 1. Install Miniforge ──────────────────────────────────────────────────────
Write-Host ''
Write-Host '[1/3] Installing Miniforge...'

if (Test-Path $CondaExe) {
    Write-Host "      Already installed at $MiniforgeDir - skipping download."
} else {
    $installer = Join-Path $env:TEMP 'Miniforge3-Windows-x86_64.exe'
    $url = 'https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-Windows-x86_64.exe'

    Write-Host '      Downloading installer...'
    # Progress rendering makes Invoke-WebRequest an order of magnitude slower on large files.
    $previousProgress = $ProgressPreference
    $ProgressPreference = 'SilentlyContinue'
    try {
        Invoke-WebRequest -Uri $url -OutFile $installer -UseBasicParsing
    } finally {
        $ProgressPreference = $previousProgress
    }

    # /InstallationType=JustMe and /RegisterPython=0 are what keep this out of Program Files and
    # out of the machine-wide registry - the two things that would demand elevation.
    Write-Host "      Installing to $MiniforgeDir (this takes a minute)..."
    $arguments = @(
        '/S',                              # silent
        '/InstallationType=JustMe',        # user profile, never Program Files
        '/RegisterPython=0',               # do not claim the machine-wide python registration
        '/AddToPath=0',                    # PATH is 3_shell's job, via the PowerShell profile
        "/D=$MiniforgeDir"                 # must be LAST and unquoted - NSIS requires it
    )
    Start-Process -FilePath $installer -ArgumentList $arguments -Wait -NoNewWindow

    Remove-Item $installer -Force -ErrorAction SilentlyContinue
    Write-Host '      Miniforge installed.'
}

if (-not (Test-Path $CondaExe)) {
    Write-Host "      ERROR: conda.exe not found at $CondaExe after install."
    exit 1
}

# ── 2. Base packages ──────────────────────────────────────────────────────────
# These are the grid's RETRIEVAL dependencies (fastembed, sqlite-vec) plus the harness's flask.
# The citizens themselves are stdlib-only, so a failure here costs search, never the session.
Write-Host ''
Write-Host '[2/3] Installing base packages...'

if (-not (Test-Path $PackagesFile)) {
    Write-Host "      ERROR: shared package list not found at $PackagesFile"
    exit 1
}

$packages = Get-Content $PackagesFile |
    ForEach-Object { $_.Trim() } |
    Where-Object { $_ -ne '' -and -not $_.StartsWith('#') }

if ($packages.Count -eq 0) {
    Write-Host '      No packages listed - skipping.'
} else {
    foreach ($package in $packages) {
        Write-Host "      Installing $package"
    }
    # PIP, not conda (O-1248). base-packages.txt is a pip requirements file -- pip syntax, pip
    # version pins -- so it is installed with `pip install -r`. Installing it with conda was an
    # inconsistency, and it fails outright: sqlite-vec is PyPI-only and is
    # not on conda-forge, so conda rejects the batch and NOTHING gets installed. One file, one
    # installer, both platforms.
    $previous = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try {
        # --no-warn-script-location: Scripts\ is on PATH through 3_shell's profile block, and
        # PowerShell 5.1 prints each of pip's warnings about it as a red NativeCommandError.
        & $PythonExe -m pip install --quiet --upgrade --no-warn-script-location -r $PackagesFile
        $pipCode = $LASTEXITCODE
    } finally {
        $ErrorActionPreference = $previous
    }
    if ($pipCode -ne 0) {
        Write-Host "      WARNING: pip exited $pipCode - 4_test.ps1 will say which imports are missing."
    } else {
        Write-Host '      Base packages installed.'
    }
}

# ── 2b. Windows-only packages ─────────────────────────────────────────────────
# Things only a build machine needs, kept out of the base list so a machine that cannot install
# them still runs the grid. Today: the EDOM build toolchain, because PyInstaller
# does not cross-compile and a Windows artifact must be built by a Windows interpreter.
#
# A failure here costs the BUILD, never the grid. The citizens are stdlib-only and the retrieval
# dependencies came from the shared list above, so a machine that cannot install these still runs
# every session normally -- it just cannot produce an exe.
Write-Host ''
Write-Host '[2b/3] Installing Windows-only packages...'

$WindowsPackagesFile = Join-Path $RepoDir 'windows-packages.txt'
if (-not (Test-Path $WindowsPackagesFile)) {
    Write-Host "      No windows-packages.txt beside this script - skipping."
} else {
    $previous = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try {
        & $PythonExe -m pip install --quiet --upgrade --no-warn-script-location -r $WindowsPackagesFile
        $winCode = $LASTEXITCODE
    } finally {
        $ErrorActionPreference = $previous
    }
    if ($winCode -ne 0) {
        Write-Host "      WARNING: pip exited $winCode - the exe build will not be available."
    } else {
        Write-Host '      Windows-only packages installed.'
    }
}

# ── 2c. UTF-8 stdio for every python on this machine ──────────────────────────
# Windows python writes stdout in cp1252, so any citizen that prints a status glyph or an emoji
# dies with UnicodeEncodeError and a traceback over half its own output. Set on the USER
# environment, not the profile and not one assistant's settings: the grid task, the shims, the
# hooks and every driver (Claude, Copilot) run processes that never load a profile, and each would
# otherwise need its own copy. It sets Python's own stdio only; a subprocess pipe still needs an
# explicit encoding in the code that opens it (TDBI O-1263).
Write-Host ''
Write-Host '[2c/3] Setting PYTHONIOENCODING=utf-8 for this user...'
if ([Environment]::GetEnvironmentVariable('PYTHONIOENCODING', 'User') -eq 'utf-8') {
    Write-Host '      Already set.'
} else {
    [Environment]::SetEnvironmentVariable('PYTHONIOENCODING', 'utf-8', 'User')
    Write-Host '      Set. Restart VS Code so its processes see it.'
}
$env:PYTHONIOENCODING = 'utf-8'    # and for the rest of this run

# ── 3. Report ─────────────────────────────────────────────────────────────────
Write-Host ''
Write-Host '[3/3] Verifying...'
& $CondaExe --version
& (Join-Path $MiniforgeDir 'python.exe') --version

Write-Host ''
Write-Host '=== Conda deploy complete. ==='
Write-Host "    Python: $(Join-Path $MiniforgeDir 'python.exe')"
Write-Host '    Run 3_shell\3_deploy.ps1 to put it on your PATH.'
