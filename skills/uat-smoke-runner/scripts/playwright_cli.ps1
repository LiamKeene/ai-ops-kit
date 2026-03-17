#!/usr/bin/env pwsh
[CmdletBinding()]
param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$CliArgs
)

$ErrorActionPreference = 'Stop'

$skillRoot = Split-Path -Parent $PSScriptRoot
$artifactRoot = Join-Path $skillRoot '.playwright-cli'

if (-not (Test-Path $artifactRoot)) {
    New-Item -ItemType Directory -Path $artifactRoot | Out-Null
}

if (-not (Get-Command playwright-cli -ErrorAction SilentlyContinue)) {
    Write-Error 'playwright-cli is required but was not found on PATH.'
}

if ($env:PLAYWRIGHT_CLI_SESSION) {
    $hasSessionFlag = $false
    foreach ($arg in $CliArgs) {
        if ($arg -eq '--session' -or $arg.StartsWith('--session=')) {
            $hasSessionFlag = $true
            break
        }
    }

    if (-not $hasSessionFlag) {
        $CliArgs = @('--session', $env:PLAYWRIGHT_CLI_SESSION) + $CliArgs
    }
}

$runnerArgs = @($CliArgs)
& playwright-cli @runnerArgs
exit $LASTEXITCODE
