# 4_test.ps1 - Validate the conda install. Non-destructive.
#
# Usage:
#   .\4_test.ps1
#
# What it checks:
#   - conda and python exist at the user-scope install path
#   - every package in the shared base-packages.txt actually IMPORTS
#
# It imports rather than reading `conda list`, for the reason already in the root CONTRIBUTING
# decision log: an installed-but-broken package passes a list check and fails at the first search.
# The import is the only test that means anything.

$ErrorActionPreference = 'Continue'    # a test reports every failure, it does not stop at the first

$RepoDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$DotfilesRoot = Split-Path -Parent $RepoDir
$PackagesFile = Join-Path $DotfilesRoot '1_conda\base-packages.txt'
$MiniforgeDir = Join-Path $env:LOCALAPPDATA 'miniforge3'
$CondaExe = Join-Path $MiniforgeDir 'Scripts\conda.exe'
$PythonExe = Join-Path $MiniforgeDir 'python.exe'

# The import name is not always the package name. Only the exceptions are listed; anything absent
# is assumed to import under its own name.
$ImportNames = @{
    'sqlite-vec'  = 'sqlite_vec'
    'pyinstaller' = 'PyInstaller'   # installs lowercase, imports capitalised
    'pyyaml'      = 'yaml'          # installs as pyyaml, imports as yaml
    'python-pptx' = 'pptx'          # installs with a distribution name that differs from its import
}

$failures = @()

Write-Host '=== Conda Test ==='
Write-Host ''

# ── 1. Binaries exist ─────────────────────────────────────────────────────────
Write-Host '[1/2] Checking conda and python...'
if (Test-Path $CondaExe) {
    Write-Host "      conda found: $(& $CondaExe --version)"
} else {
    Write-Host "      FAIL: conda not found at $CondaExe"
    $failures += 'conda missing'
}
if (Test-Path $PythonExe) {
    Write-Host "      python found: $(& $PythonExe --version)"
} else {
    Write-Host "      FAIL: python not found at $PythonExe"
    $failures += 'python missing'
}

# ── 2. Every base package imports ─────────────────────────────────────────────
Write-Host ''
Write-Host '[2/2] Importing base packages...'

if (-not (Test-Path $PythonExe)) {
    Write-Host '      SKIP: no python to import with.'
} elseif (-not (Test-Path $PackagesFile)) {
    Write-Host "      FAIL: shared package list not found at $PackagesFile"
    $failures += 'package list missing'
} else {
    $packages = Get-Content $PackagesFile |
        ForEach-Object { $_.Trim() } |
        Where-Object { $_ -ne '' -and -not $_.StartsWith('#') }

    foreach ($package in $packages) {
        # Strip any version pin - "fastembed>=0.8.0" imports as "fastembed".
        $name = ($package -split '[><=!]')[0].Trim()
        $module = if ($ImportNames.ContainsKey($name)) { $ImportNames[$name] } else { $name }

        # stderr goes to $null via the CHILD process, not a PowerShell redirect (O-1248). A PS 5.1
        # redirect on a native command wraps each stderr line in a NativeCommandError; harmless
        # under 'Continue' here, but it prints a wall of red for what is simply a failed import.
        # The exit code is the answer either way.
        & $PythonExe -c "import sys, io; sys.stderr = io.StringIO(); import $module"
        if ($LASTEXITCODE -eq 0) {
            Write-Host "      OK   import $module"
        } else {
            Write-Host "      FAIL import $module"
            $failures += "import $module"
        }
    }
}

# ── UTF-8 stdio ───────────────────────────────────────────────────────────────
# Read from the USER environment, not this process: the point is what a process that loads no
# profile inherits, and this shell may have been started before the deploy set it.
Write-Host ''
Write-Host 'Checking PYTHONIOENCODING on the user environment...'
if ([Environment]::GetEnvironmentVariable('PYTHONIOENCODING', 'User') -eq 'utf-8') {
    Write-Host '      OK   PYTHONIOENCODING=utf-8'
} else {
    Write-Host '      FAIL PYTHONIOENCODING is not utf-8 - citizens will crash printing a glyph'
    $failures += 'PYTHONIOENCODING not set'
}

# ── Windows-only packages ─────────────────────────────────────────────────────
# Reported SEPARATELY and never counted as a failure. These are the EDOM build toolchain, and a
# machine that cannot build an exe still runs every session normally -- folding them into the
# failures above would turn "this box does not build artifacts" into a broken conda module.
Write-Host ''
Write-Host 'Windows-only packages (build toolchain, not required for a session):'
$WindowsPackagesFile = Join-Path $PSScriptRoot 'windows-packages.txt'
if (-not (Test-Path $WindowsPackagesFile)) {
    Write-Host '      none declared'
} else {
    $winPackages = Get-Content $WindowsPackagesFile |
        ForEach-Object { $_.Trim() } |
        Where-Object { $_ -ne '' -and -not $_.StartsWith('#') }
    $buildable = $true
    foreach ($package in $winPackages) {
        $name = ($package -split '[><=!]')[0].Trim()
        # PyInstaller imports under a different case than it installs, which is exactly the kind of
        # thing that makes a green test lie about a missing package.
        $module = if ($ImportNames.ContainsKey($name)) { $ImportNames[$name] } else { $name }
        & $PythonExe -c "import sys, io; sys.stderr = io.StringIO(); import $module"
        if ($LASTEXITCODE -eq 0) {
            Write-Host "      OK   import $module"
        } else {
            Write-Host "      MISS import $module"
            $buildable = $false
        }
    }
    if ($buildable) {
        Write-Host '      This machine can build the EDOM executable.'
    } else {
        Write-Host '      This machine cannot build the EDOM executable. Run 3_deploy.ps1 to fix.'
    }
}

# ── Report ────────────────────────────────────────────────────────────────────
Write-Host ''
if ($failures.Count -gt 0) {
    Write-Host "=== Conda test FAILED: $($failures.Count) problem(s) ==="
    foreach ($f in $failures) { Write-Host "    - $f" }
    exit 1
}
Write-Host '=== Conda test passed. ==='
exit 0
