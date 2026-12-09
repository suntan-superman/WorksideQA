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

# Only repositories with a verified, existing Syncfusion functional runner are
# invoked. Unconfigured repositories are recorded as gaps, never as passes.
$targets = @(
    [pscustomobject]@{ Name = 'Merxus Web'; Key = 'merxus-web'; Path = 'Merxus/web'; Command = $null; Arguments = @() },
    [pscustomobject]@{ Name = 'Legends Venue Web'; Key = 'legends-venue-web'; Path = 'Merxus/legends-venue-web'; Command = $null; Arguments = @() },
    [pscustomobject]@{ Name = 'Agave Oak Web'; Key = 'agave-oak-web'; Path = 'Merxus/agave-oak-web'; Command = $null; Arguments = @() },
    [pscustomobject]@{ Name = 'RadiusIQ'; Key = 'radiusiq'; Path = 'RadiusIQ'; Command = 'node'; Arguments = @('apps/web/tests/certify-syncfusion.mjs') },
    [pscustomobject]@{ Name = 'SageSet Web'; Key = 'sageset-web'; Path = 'SageSet/web'; Command = $null; Arguments = @() },
    [pscustomobject]@{ Name = 'Route Logistics'; Key = 'route-logistics'; Path = 'routeLogistics'; Command = $null; Arguments = @(); BlockedReason = 'The existing browser wrapper starts local Firebase emulators, which this assignment prohibits' },
    [pscustomobject]@{ Name = 'Workside Logistics'; Key = 'workside-logistics'; Path = 'WorksideLogistics/worksideHost'; Command = $null; Arguments = @() },
    [pscustomobject]@{ Name = 'Workside Signals'; Key = 'workside-signals'; Path = 'WorksideSignals/web'; Command = $null; Arguments = @() },
    [pscustomobject]@{ Name = 'RydeIQ Web'; Key = 'rydeiq-web'; Path = 'RydeIQ/rydeIQWeb'; Command = $null; Arguments = @() }
)

if ($Repository.Count -gt 0) {
    $requested = @($Repository | ForEach-Object { $_.ToLowerInvariant() })
    $targets = @($targets | Where-Object { $requested -contains $_.Key -or $requested -contains $_.Name.ToLowerInvariant() })
    if ($targets.Count -eq 0) {
        throw "No discovered Syncfusion repository matched: $($Repository -join ', '). Use one of: $($targets.Key -join ', ')."
    }
}

$results = [System.Collections.Generic.List[object]]::new()
foreach ($target in $targets) {
    $workingDirectory = Join-Path $sourceRoot $target.Path
    if (-not (Test-Path -LiteralPath $workingDirectory -PathType Container)) {
        $results.Add([pscustomobject]@{ repository = $target.Name; status = 'BLOCKED'; reason = 'Repository directory not found'; exitCode = $null; command = $null })
        continue
    }

    if ($ProductionReadOnly) {
        $results.Add([pscustomobject]@{ repository = $target.Name; status = 'NOT CONFIGURED'; reason = 'No production read-only Syncfusion runner is registered'; exitCode = $null; command = $null })
        Write-Output "[NOT CONFIGURED] $($target.Name): no production read-only Syncfusion runner"
        continue
    }

    if (-not $target.Command) {
        $status = if ($target.BlockedReason) { 'BLOCKED' } else { 'NOT CONFIGURED' }
        $reason = if ($target.BlockedReason) { $target.BlockedReason } else { 'No Syncfusion regression command exists in this repository yet' }
        $results.Add([pscustomobject]@{ repository = $target.Name; status = $status; reason = $reason; exitCode = $null; command = $null })
        Write-Output "[$status] $($target.Name): $reason"
        continue
    }

    Push-Location -LiteralPath $workingDirectory
    try {
        $processInfo = [System.Diagnostics.ProcessStartInfo]::new()
        $processInfo.FileName = (Get-Command $target.Command -ErrorAction Stop).Source
        $processInfo.Arguments = ($target.Arguments | ForEach-Object { '"' + ($_ -replace '"', '\"') + '"' }) -join ' '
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
        $null = $stdoutTask.Result
        $null = $stderrTask.Result
        $exitCode = $process.ExitCode
        $status = if ($exitCode -eq 0) { 'PASS' } else { 'FAIL' }
        $reason = "Command completed with exit code $exitCode; detailed output remains in the repository's local test artifacts."
        $results.Add([pscustomobject]@{
            repository = $target.Name
            status = $status
            reason = $reason
            exitCode = $exitCode
            command = "$($target.Command) $($target.Arguments -join ' ')"
        })
        Write-Output "[$status] $($target.Name)"
        Write-Output $reason
    }
    catch {
        $results.Add([pscustomobject]@{ repository = $target.Name; status = 'BLOCKED'; reason = 'Command could not complete; inspect the repository-local test output'; exitCode = $null; command = "$($target.Command) $($target.Arguments -join ' ')" })
        Write-Output "[BLOCKED] $($target.Name): command could not complete; later repositories will continue"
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
