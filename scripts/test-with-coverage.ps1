[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = Resolve-Path (Join-Path $PSScriptRoot '..')
$solution = Join-Path $repoRoot 'Khaos.Time.sln'
$testProject = Join-Path $repoRoot 'tests\Khaos.Time.Tests\Khaos.Time.Tests.csproj'
$testDll = Join-Path $repoRoot 'tests\Khaos.Time.Tests\bin\Release\net8.0\Khaos.Time.Tests.dll'
$resultsRoot = Join-Path $repoRoot 'TestResults'
$coverageDataDir = Join-Path $resultsRoot 'coverage'
$coverageReportDir = Join-Path $resultsRoot 'coverage-html'
$coverageBase = Join-Path $coverageDataDir 'coverage'

Push-Location $repoRoot
try {
    Write-Host "Restoring local dotnet tools"
    dotnet tool restore

    Write-Host "Building $solution"
    dotnet build $solution -c Release

    if (Test-Path $coverageDataDir) { Remove-Item -Recurse -Force $coverageDataDir }
    if (Test-Path $coverageReportDir) { Remove-Item -Recurse -Force $coverageReportDir }
    New-Item -ItemType Directory -Path $coverageDataDir -Force | Out-Null
    New-Item -ItemType Directory -Path $coverageReportDir -Force | Out-Null

    Write-Host "Collecting coverage data"
    $coverletArgs = @(
        $testDll,
        '--target', 'dotnet',
        '--targetargs', "test `"$testProject`" -c Release --no-build",
        '--format', 'cobertura',
        '--output', $coverageBase
    )

    dotnet tool run coverlet @coverletArgs

    $coberturaFile = "$coverageBase.cobertura.xml"
    Write-Host "Generating HTML report at $coverageReportDir"
    dotnet tool run reportgenerator -reports:$coberturaFile -targetdir:$coverageReportDir -reporttypes:Html

    Write-Host "Coverage data available in $coverageReportDir"
}
finally {
    Pop-Location
}
