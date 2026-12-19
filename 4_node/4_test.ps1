# 4_test.ps1 - Validate the node install. Non-destructive.
#
# Usage:
#   .\4_test.ps1
#
# What it checks:
#   - node.exe and npm.cmd exist in %LOCALAPPDATA%\nodejs
#   - node is at least 18, the floor the tcg engine declares in its package.json
#   - the folder is on the user PATH, so a process that loads no profile finds a bare `npm`

$ErrorActionPreference = 'Continue'    # a test reports every failure, it does not stop at the first

$NodeDir = Join-Path $env:LOCALAPPDATA 'nodejs'
$failures = @()

Write-Host '=== Node Test ==='
Write-Host ''

Write-Host '[1/3] Checking node and npm...'
$node = Join-Path $NodeDir 'node.exe'
$npm = Join-Path $NodeDir 'npm.cmd'
if (Test-Path $node) { Write-Host "      node found: $(& $node --version)" } else { Write-Host "      FAIL: node not found at $node"; $failures += 'node missing' }
if (Test-Path $npm) { Write-Host "      npm found: $(& $npm --version)" } else { Write-Host "      FAIL: npm not found at $npm"; $failures += 'npm missing' }

Write-Host ''
Write-Host '[2/3] Checking the version floor...'
if (Test-Path $node) {
    $major = [int]((& $node --version).TrimStart('v').Split('.')[0])
    if ($major -ge 18) { Write-Host "      node $major meets the tcg engine's >=18." } else { Write-Host "      FAIL: node $major is below 18."; $failures += 'node too old' }
}

Write-Host ''
Write-Host '[3/3] Checking the user PATH...'
$userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
if (($userPath -split ';') -contains $NodeDir) {
    Write-Host '      On the user PATH.'
} else {
    Write-Host '      FAIL: not on the user PATH - a process with no profile will not find npm.'
    $failures += 'not on PATH'
}

Write-Host ''
if ($failures.Count -eq 0) {
    Write-Host '=== Node test passed. ==='
} else {
    Write-Host "=== Node test FAILED: $($failures.Count) problem(s) ==="
    $failures | ForEach-Object { Write-Host "    - $_" }
    exit 1
}
