# 0_setup.ps1 - Prerequisites for the node module (checks only, changes nothing)
#
# Usage:
#   .\0_setup.ps1
#
# What it checks:
#   - Not running elevated
#   - nodejs.org is reachable, since the deploy downloads from it

$ErrorActionPreference = 'Stop'    # exit immediately if any command fails

Write-Host '=== Node Setup (checks only) ==='
Write-Host ''

# ── 1. Not elevated ───────────────────────────────────────────────────────────
Write-Host '[1/2] Checking this is not an elevated shell...'
$identity = [Security.Principal.WindowsIdentity]::GetCurrent()
$principal = New-Object Security.Principal.WindowsPrincipal($identity)
if ($principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host '      ERROR: Do not run this as Administrator. Node installs per user.'
    exit 1
}
Write-Host '      Not elevated.'

# ── 2. nodejs.org reachable ───────────────────────────────────────────────────
Write-Host ''
Write-Host '[2/2] Checking nodejs.org is reachable...'
try {
    Invoke-WebRequest -Uri 'https://nodejs.org/dist/index.json' -UseBasicParsing -TimeoutSec 10 | Out-Null
    Write-Host '      Reachable.'
} catch {
    Write-Host '      ERROR: cannot reach nodejs.org. Check the network.'
    exit 1
}

Write-Host ''
Write-Host '=== Setup complete. ==='
