param(
    [string]$RepositoryRoot = (git -C $PSScriptRoot rev-parse --show-toplevel)
)

$ErrorActionPreference = 'Stop'
$readmePath = Join-Path $RepositoryRoot 'README.md'
$variablesPath = Join-Path $RepositoryRoot 'variables.tf'

if (-not (Test-Path $readmePath)) {
    throw "README.md not found at $readmePath"
}
if (-not (Test-Path $variablesPath)) {
    throw "variables.tf not found at $variablesPath"
}

$readme = (Get-Content -Raw -LiteralPath $readmePath) -replace "`r`n", "`n"
$variables = (Get-Content -Raw -LiteralPath $variablesPath) -replace "`r`n", "`n"

$failures = [System.Collections.Generic.List[string]]::new()

if ($readme -notmatch '(?m)^# Terraform Module') {
    $failures.Add('README must start with one H1 title.')
}

foreach ($heading in @('Required Resources', 'Inputs', 'Usage', 'Outputs')) {
    if ($readme -notmatch "(?m)^## $([regex]::Escape($heading))`$") {
        $failures.Add("README is missing the H2 section '$heading'.")
    }
}

if ($readme -match '(?m)^##\s*$') {
    $failures.Add('README contains an empty Markdown heading.')
}

$fenceCount = [regex]::Matches($readme, '(?m)^```').Count
if ($fenceCount -eq 0 -or $fenceCount % 2 -ne 0) {
    $failures.Add('README must contain balanced Markdown code fences.')
}

$moduleVariables = [regex]::Matches(
    $variables,
    '(?ms)variable\s+"([^"]+)"\s*\{'
) | ForEach-Object { $_.Groups[1].Value }

$usageMatch = [regex]::Match(
    $readme,
    '(?ms)module\s+"aks"\s*\{(?<body>.*?)^\}'
)
if (-not $usageMatch.Success) {
    $failures.Add('README must contain a complete module "aks" usage block.')
}
else {
    $argumentNames = [regex]::Matches(
        $usageMatch.Groups['body'].Value,
        '(?m)^\s{2}([a-z][a-z0-9_]*)\s*='
    ) | ForEach-Object { $_.Groups[1].Value }

    foreach ($argumentName in $argumentNames) {
        if (@('source', 'providers') -contains $argumentName) {
            continue
        }
        if ($moduleVariables -notcontains $argumentName) {
            $failures.Add("Usage block contains '$argumentName', which is not a module input.")
        }
    }

    $requiredVariables = [regex]::Matches(
        $variables,
        '(?ms)variable\s+"([^"]+)"\s*\{(?<body>.*?)^\}'
    ) | Where-Object {
        $_.Groups['body'].Value -notmatch '(?m)^\s*default\s*='
    } | ForEach-Object { $_.Groups[1].Value }

    foreach ($requiredVariable in $requiredVariables) {
        if ($argumentNames -notcontains $requiredVariable) {
            $failures.Add("Usage block omits required module input '$requiredVariable'.")
        }
    }
}

if ($failures.Count -gt 0) {
    $failures | ForEach-Object { Write-Error $_ -ErrorAction Continue }
    throw "$($failures.Count) README assertion(s) failed."
}

Write-Host 'README assertions passed.'
