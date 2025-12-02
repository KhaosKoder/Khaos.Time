[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = Resolve-Path (Join-Path $PSScriptRoot '..')
$solution = Join-Path $repoRoot 'Khaos.Time.sln'

Push-Location $repoRoot
try {
    Write-Host "Running unit tests for $solution"
    dotnet test $solution -c Release
}
finally {
    Pop-Location
}
