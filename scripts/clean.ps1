[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = Resolve-Path (Join-Path $PSScriptRoot '..')
$solution = Join-Path $repoRoot 'Khaos.Time.sln'
$artifactsPath = Join-Path $repoRoot 'artifacts'
$testResultsPath = Join-Path $repoRoot 'TestResults'
$pathsToClean = @($artifactsPath, $testResultsPath)

Push-Location $repoRoot
try {
    Write-Host "Cleaning solution at $solution"
    dotnet clean $solution -c Release

    foreach ($path in $pathsToClean) {
        if (Test-Path $path) {
            Write-Host "Removing directory: $path"
            Remove-Item -Recurse -Force $path
        }
    }
}
finally {
    Pop-Location
}
