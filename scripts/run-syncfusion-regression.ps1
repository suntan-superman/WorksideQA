[CmdletBinding()]
param(
    [string[]] $Repository = @(),
    [switch] $ProductionReadOnly
)

$ErrorActionPreference = 'Stop'
$sourceRoot = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$runId = Get-Date -Format 'yyyyMMdd-HHmmss'
$reportRoot = Join-Path $PSScriptRoot '..\reports\syncfusion'
New-Item -ItemType Directory -Path $reportRoot -Force | Out-Null

$targets = @(
    [pscustomobject]@{ Name = 'Merxus Web'; Key = 'merxus-web'; Path = 'Merxus/web'; LocalCommand = 'npm.cmd'; LocalArguments = @('run','test:syncfusion'); ProductionCommand = 'npm.cmd'; ProductionArguments = @('run','test:syncfusion:production'); NodeVersion = $null; LocalJUnit = 'test-results/syncfusion-junit.xml'; ProductionJUnit = 'test-results/syncfusion-production-junit.xml' },
    [pscustomobject]@{ Name = 'Legends Venue Web'; Key = 'legends-venue-web'; Path = 'Merxus/legends-venue-web'; LocalCommand = 'npm.cmd'; LocalArguments = @('run','test:syncfusion'); ProductionCommand = 'npm.cmd'; ProductionArguments = @('run','test:syncfusion:production'); NodeVersion = $null; LocalJUnit = 'test-results/syncfusion-junit.xml'; ProductionJUnit = 'test-results/syncfusion-production-junit.xml' },
    [pscustomobject]@{ Name = 'Agave Oak Web'; Key = 'agave-oak-web'; Path = 'Merxus/agave-oak-web'; LocalCommand = 'npm.cmd'; LocalArguments = @('run','test:syncfusion'); ProductionCommand = 'npm.cmd'; ProductionArguments = @('run','test:syncfusion:production'); NodeVersion = $null; LocalJUnit = 'test-results/syncfusion-junit.xml'; ProductionJUnit = 'test-results/syncfusion-production-junit.xml' },
    [pscustomobject]@{ Name = 'RadiusIQ'; Key = 'radiusiq'; Path = 'RadiusIQ/apps/web/tests/syncfusion'; LocalCommand = 'npm.cmd'; LocalArguments = @('test'); ProductionCommand = 'npm.cmd'; ProductionArguments = @('run','test:production'); NodeVersion = '22.22.3'; LocalJUnit = 'test-results/syncfusion-junit.xml'; ProductionJUnit = 'test-results/syncfusion-production-junit.xml' },
    [pscustomobject]@{ Name = 'SageSet Web'; Key = 'sageset-web'; Path = 'SageSet/web'; LocalCommand = 'npm.cmd'; LocalArguments = @('run','test:syncfusion'); ProductionCommand = 'npm.cmd'; ProductionArguments = @('run','test:syncfusion:production'); NodeVersion = $null; LocalJUnit = 'test-results/syncfusion-junit.xml'; ProductionJUnit = 'test-results/syncfusion-production-junit.xml' },
    [pscustomobject]@{ Name = 'Route Logistics'; Key = 'route-logistics'; Path = 'routeLogistics'; LocalCommand = 'npm.cmd'; LocalArguments = @('run','test:syncfusion'); ProductionCommand = 'npm.cmd'; ProductionArguments = @('run','test:syncfusion:production'); NodeVersion = $null; LocalJUnit = 'test-results/syncfusion-junit.xml'; ProductionJUnit = 'test-results/syncfusion-production-junit.xml' },
    [pscustomobject]@{ Name = 'Workside Logistics'; Key = 'workside-logistics'; Path = 'WorksideLogistics/worksideHost'; LocalCommand = 'npm.cmd'; LocalArguments = @('run','test:syncfusion'); ProductionCommand = $null; ProductionArguments = @(); NodeVersion = $null; LocalJUnit = 'test-results/syncfusion-junit.xml'; ProductionJUnit = $null },
    [pscustomobject]@{ Name = 'Workside Signals'; Key = 'workside-signals'; Path = 'WorksideSignals/web'; LocalCommand = 'npm.cmd'; LocalArguments = @('run','test:syncfusion'); ProductionCommand = $null; ProductionArguments = @(); NodeVersion = $null; LocalJUnit = 'test-results/syncfusion-junit.xml'; ProductionJUnit = $null },
    [pscustomobject]@{ Name = 'RydeIQ Web'; Key = 'rydeiq-web'; Path = 'RydeIQ/rydeIQWeb/tests/syncfusion'; LocalCommand = 'npm.cmd'; LocalArguments = @('test'); ProductionCommand = $null; ProductionArguments = @(); NodeVersion = $null; LocalJUnit = '../../test-results/syncfusion-junit.xml'; ProductionJUnit = $null }
)

if ($Repository.Count -gt 0) {
    $requested = @($Repository | ForEach-Object { $_.ToLowerInvariant() })
    $targets = @($targets | Where-Object { $requested -contains $_.Key -or $requested -contains $_.Name.ToLowerInvariant() })
    if ($targets.Count -eq 0) {
        throw "No discovered Syncfusion repository matched: $($Repository -join ', '). Use one of: merxus-web, legends-venue-web, agave-oak-web, radiusiq, sageset-web, route-logistics, workside-logistics, workside-signals, rydeiq-web."
    }
}

$results = [System.Collections.Generic.List[object]]::new()
foreach ($target in $targets) {
    $workingDirectory = Join-Path $sourceRoot $target.Path
    if (-not (Test-Path -LiteralPath $workingDirectory -PathType Container)) {
        $results.Add([pscustomobject]@{ repository = $target.Name; status = 'BLOCKED'; reason = 'Repository directory not found'; exitCode = $null; command = $null; tests = $null; passed = $null; failed = $null; skipped = $null })
        continue
    }

    $command = if ($ProductionReadOnly) { $target.ProductionCommand } else { $target.LocalCommand }
    $arguments = if ($ProductionReadOnly) { @($target.ProductionArguments) } else { @($target.LocalArguments) }
    $junitPath = if ($ProductionReadOnly) { $target.ProductionJUnit } else { $target.LocalJUnit }
    if (-not $command) {
        $reason = if ($target.BlockedReason) { $target.BlockedReason } else { 'Application-local regression command is not yet configured' }
        $unconfiguredStatus = if ($target.BlockedReason) { 'BLOCKED' } else { 'NOT CONFIGURED' }
        $results.Add([pscustomobject]@{ repository = $target.Name; status = $unconfiguredStatus; reason = $reason; exitCode = $null; command = $null; tests = $null; passed = $null; failed = $null; skipped = $null })
        Write-Output "[$unconfiguredStatus] $($target.Name): $reason"
        continue
    }

    Push-Location -LiteralPath $workingDirectory
    try {
        $processInfo = [System.Diagnostics.ProcessStartInfo]::new()
        $effectiveArguments = @($arguments)
        if ($target.NodeVersion) {
            $volta = Get-Command volta.exe -ErrorAction SilentlyContinue
            if ($volta) {
                $processInfo.FileName = $volta.Source
                $effectiveArguments = @('run', '--node', $target.NodeVersion, $command) + $effectiveArguments
            } else {
                $nvmRoot = if ($env:NVM_HOME) { $env:NVM_HOME } else { Join-Path $env:LOCALAPPDATA 'nvm' }
                $nodeDirectory = Join-Path $nvmRoot "v$($target.NodeVersion)"
                $nodeExe = Join-Path $nodeDirectory 'node.exe'
                if (-not (Test-Path -LiteralPath $nodeExe -PathType Leaf)) {
                    throw "Required Node $($target.NodeVersion) is unavailable; expected Volta or $nodeExe"
                }
                $processInfo.FileName = $nodeExe
                if ($command -eq 'npm.cmd') {
                    $npmCli = Join-Path $nodeDirectory 'node_modules\npm\bin\npm-cli.js'
                    if (-not (Test-Path -LiteralPath $npmCli -PathType Leaf)) { throw "Required Node $($target.NodeVersion) npm CLI not found" }
                    $effectiveArguments = @($npmCli) + $effectiveArguments
                }
            }
        } elseif ($command -eq 'npm.cmd') {
            $nodeExe = (Get-Command node.exe -ErrorAction Stop).Source
            $nodeDirectory = Split-Path -Parent $nodeExe
            $npmCli = Join-Path $nodeDirectory 'node_modules\npm\bin\npm-cli.js'
            if (-not (Test-Path -LiteralPath $npmCli -PathType Leaf)) { throw "npm CLI not found alongside $nodeExe" }
            $processInfo.FileName = $nodeExe
            $effectiveArguments = @($npmCli) + $effectiveArguments
        } else {
            $resolvedCommand = Get-Command $command -ErrorAction Stop
            $processInfo.FileName = $resolvedCommand.Source
        }

        $processInfo.Arguments = ($effectiveArguments | ForEach-Object { '"' + ($_ -replace '"', '\"') + '"' }) -join ' '
        $processInfo.WorkingDirectory = $workingDirectory
        $processInfo.UseShellExecute = $false
        $processInfo.CreateNoWindow = $true
        $processInfo.RedirectStandardOutput = $true
        $processInfo.RedirectStandardError = $true
        $process = [System.Diagnostics.Process]::new()
        $process.StartInfo = $processInfo
        if (-not $process.Start()) { throw 'Unable to start repository test process' }
        $stdoutTask = $process.StandardOutput.ReadToEndAsync()
        $stderrTask = $process.StandardError.ReadToEndAsync()
        $process.WaitForExit()
        $stdout = $stdoutTask.Result
        $stderr = $stderrTask.Result
        $exitCode = $process.ExitCode
        $status = if ($exitCode -eq 0) { 'PASS' } else { 'FAIL' }
        $testCount = $null; $failedCount = $null; $skippedCount = $null
        if ($junitPath -and (Test-Path -LiteralPath $junitPath -PathType Leaf)) {
            [xml]$junit = Get-Content -LiteralPath $junitPath -Raw
            $suite = $junit.DocumentElement
            if ($suite.HasAttribute('tests')) { $testCount = [int]$suite.GetAttribute('tests'); $failedCount = [int]$suite.GetAttribute('failures') + [int]$suite.GetAttribute('errors'); $skippedCount = [int]$suite.GetAttribute('skipped') }
        }
        $passedCount = if ($null -ne $testCount) { $testCount - $failedCount - $skippedCount } else { $null }
        $reason = "Command completed with exit code $exitCode."
        $results.Add([pscustomobject]@{ repository = $target.Name; status = $status; reason = $reason; exitCode = $exitCode; command = "$command $($arguments -join ' ')"; tests = $testCount; passed = $passedCount; failed = $failedCount; skipped = $skippedCount })
        $countText = if ($null -ne $testCount) { " ($passedCount/$testCount passed, $failedCount failed, $skippedCount skipped)" } else { '' }
        Write-Output "[$status] $($target.Name)$countText"
        if ($exitCode -ne 0) {
            $combinedOutput = (($stderr + "`n" + $stdout).Trim() -split "`r?`n")
            Write-Output (($combinedOutput | Select-Object -Last 10) -join [Environment]::NewLine)
        }
    }
    catch {
        $results.Add([pscustomobject]@{ repository = $target.Name; status = 'FAIL'; reason = $_.Exception.Message; exitCode = $null; command = "$command $($arguments -join ' ')"; tests = $null; passed = $null; failed = $null; skipped = $null })
        Write-Output "[FAIL] $($target.Name): $($_.Exception.Message); later repositories will continue"
    }
    finally {
        Pop-Location
    }
}

$summary = [pscustomobject]@{
    runId = $runId
    completedAt = (Get-Date).ToString('o')
    productionReadOnly = [bool]$ProductionReadOnly
    results = @($results)
}
$jsonPath = Join-Path $reportRoot "run-$runId.json"
$summary | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath $jsonPath -Encoding utf8
Write-Output "Run record: $jsonPath"
if (@($results | Where-Object { $_.status -in @('FAIL', 'BLOCKED') }).Count -gt 0) { exit 1 }

