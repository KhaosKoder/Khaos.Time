[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = Resolve-Path (Join-Path $PSScriptRoot '..')
$solution = Join-Path $repoRoot 'Khaos.Time.sln'

Push-Location $repoRoot
try {
    Write-Host "Building solution at $solution"
    dotnet build $solution -c Release
}
finally {
    Pop-Location
}
