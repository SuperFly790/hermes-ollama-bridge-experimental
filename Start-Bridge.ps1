# Experimental isolated launcher. No installation or agent configuration changes.
$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot
if (-not (Get-Command py -ErrorAction SilentlyContinue)) { throw 'Install Python 3.12 or 3.13 and the Windows Python launcher first.' }
$version = $null
foreach ($candidate in @('-3.12', '-3.13')) {
    & py $candidate -c "import sys" 2>$null
    if ($LASTEXITCODE -eq 0) { $version = $candidate; break }
}
if (-not $version) { throw 'Python 3.12 or 3.13 is required.' }
$env:BRIDGE_HOST = '127.0.0.1'
$env:BRIDGE_PORT = '11599'
$env:BRIDGE_UPSTREAM = 'http://127.0.0.1:11434'
$env:BRIDGE_NUM_CTX = '16384'
$env:BRIDGE_ALLOWED_TOOLS = ''
$env:BRIDGE_ALLOW_NETWORK = '0'
$env:BRIDGE_TOOL_POLICY = 'enforce'
$env:BRIDGE_SPILL_MODE = 'off'
$env:BRIDGE_MAX_BODY_BYTES = '8388608'
& py $version -m unittest discover -s tests -v
if ($LASTEXITCODE -ne 0) { throw 'Offline tests failed. Bridge not started.' }
Write-Host 'Starting experimental bridge at http://127.0.0.1:11599. Do not configure automatic fallback.'
& py $version src\bridge.py
exit $LASTEXITCODE
