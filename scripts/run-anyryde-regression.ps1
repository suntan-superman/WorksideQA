[CmdletBinding()]
param(
  [ValidateSet('all','core','bidding','payments','reservations','reliability','communications','administration')]
  [string] $Category = 'all',
  [string] $AnyRydeRoot = ''
)
$ErrorActionPreference = 'Stop'
if (-not $AnyRydeRoot) { $AnyRydeRoot = Join-Path (Split-Path -Parent (Split-Path -Parent $PSScriptRoot)) 'RydeIQ' }
$applicationRunner = Join-Path $AnyRydeRoot 'rydeIQWeb\scripts\run-anyryde-regression.ps1'
if (-not (Test-Path -LiteralPath $applicationRunner -PathType Leaf)) { throw "AnyRyde application runner not found: $applicationRunner" }
$runId = 'qa02-' + [DateTime]::UtcNow.ToString('yyyyMMdd-HHmmss')
$output = Join-Path (Split-Path -Parent $PSScriptRoot) "reports\anyryde\$runId"
& $applicationRunner -Category $Category -FunctionsRoot (Join-Path $AnyRydeRoot 'RydeIQFunctions\functions') -OutputDirectory $output
$result = $LASTEXITCODE
Write-Output "Consolidated AnyRyde results: $output"
exit $result
