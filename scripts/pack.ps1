[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = Resolve-Path (Join-Path $PSScriptRoot '..')
$solution = Join-Path $repoRoot 'Khaos.Time.sln'
$artifactsDir = Join-Path $repoRoot 'artifacts'

Push-Location $repoRoot
try {
    if (Test-Path $artifactsDir) {
        Write-Host "Clearing existing artifacts at $artifactsDir"
        Remove-Item -Recurse -Force $artifactsDir
    }
    New-Item -ItemType Directory -Path $artifactsDir -Force | Out-Null

    Write-Host "Packing solution $solution"
    dotnet pack $solution -c Release -o $artifactsDir

    Write-Host "Artifacts available in $artifactsDir"
}
finally {
    Pop-Location
}
