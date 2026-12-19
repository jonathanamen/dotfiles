# 2_wipe.ps1 - Remove the user-scope Node.js install
#
# Usage:
#   .\2_wipe.ps1
#
# What it does:
#   - Deletes %LOCALAPPDATA%\nodejs
#   - Takes that folder off the user PATH, which 3_deploy.ps1 put it on
#
# A project's node_modules is the project's, and is never touched here.
#
# -Force is accepted and ignored: this wipe never prompts. Every 2_wipe.ps1 takes the same switch so
# bootstrap.ps1 can call all of them identically.

param([switch]$Force)

$ErrorActionPreference = 'Stop'    # exit immediately if any command fails

$NodeDir = Join-Path $env:LOCALAPPDATA 'nodejs'

Write-Host '=== Node Wipe ==='
Write-Host ''
Write-Host '[1/2] Removing Node.js...'

if (Test-Path $NodeDir) {
    try {
        Remove-Item -Path $NodeDir -Recurse -Force
        Write-Host "      Removed $NodeDir."
    } catch {
        Write-Host "      ERROR: could not fully remove $NodeDir"
        Write-Host '      Close anything running node (the tcg bench, a test run) and run this again.'
        exit 1
    }
} else {
    Write-Host '      Not installed - nothing to remove.'
}

Write-Host ''
Write-Host '[2/2] Taking it off the user PATH...'
$userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
$entries = @(if ($userPath) { $userPath -split ';' | Where-Object { $_ -ne '' } })
if ($entries -contains $NodeDir) {
    [Environment]::SetEnvironmentVariable('Path', (($entries | Where-Object { $_ -ne $NodeDir }) -join ';'), 'User')
    Write-Host '      Removed from the user PATH.'
} else {
    Write-Host '      Not on the user PATH.'
}

Write-Host ''
Write-Host '=== Node wipe complete. ==='
