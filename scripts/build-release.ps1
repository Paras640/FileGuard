[CmdletBinding()]
param(
    [string]$Configuration = 'Release',
    [string]$RuntimeIdentifier = 'win-x64'
)

$ErrorActionPreference = 'Stop'
$repositoryRoot = Split-Path -Parent $PSScriptRoot
$solutionPath = Join-Path $repositoryRoot 'FileGuard.slnx'
$testProjectPath = Join-Path $repositoryRoot 'FileGuard.Tests\FileGuard.Tests.csproj'
$desktopProjectPath = Join-Path $repositoryRoot 'FileGuard.Desktop\FileGuard.Desktop.csproj'
$publishPath = Join-Path $repositoryRoot 'artifacts\publish'

Push-Location $repositoryRoot
try {
    dotnet restore $solutionPath
    if ($LASTEXITCODE -ne 0) { throw 'Solution restore failed.' }

    dotnet test $testProjectPath --configuration $Configuration --no-restore
    if ($LASTEXITCODE -ne 0) { throw 'Tests failed.' }

    dotnet publish $desktopProjectPath --configuration $Configuration --runtime $RuntimeIdentifier --self-contained true --output $publishPath
    if ($LASTEXITCODE -ne 0) { throw 'Desktop publish failed.' }
}
finally {
    Pop-Location
}
