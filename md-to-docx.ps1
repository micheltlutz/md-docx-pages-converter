Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$InputFile,

    [Parameter(Mandatory = $false, Position = 1)]
    [string]$OutputDir
)

function Write-Usage {
    Write-Host "Usage: .\md-to-docx.ps1 <input.md> [output-dir]" -ForegroundColor Yellow
    Write-Host "Example: .\md-to-docx.ps1 .\examples\sample.md" -ForegroundColor Yellow
    Write-Host "Example: .\md-to-docx.ps1 .\examples\sample.md .\examples\output" -ForegroundColor Yellow
}

function Resolve-InputPath {
    param([string]$Candidate)

    if (Test-Path -LiteralPath $Candidate -PathType Leaf) {
        return (Resolve-Path -LiteralPath $Candidate).Path
    }

    $scriptRelative = Join-Path $PSScriptRoot $Candidate
    if (Test-Path -LiteralPath $scriptRelative -PathType Leaf) {
        return (Resolve-Path -LiteralPath $scriptRelative).Path
    }

    throw "Input file not found: $Candidate"
}

function Resolve-OutputDir {
    param([string]$Candidate)

    if ([string]::IsNullOrWhiteSpace($Candidate)) {
        return $null
    }

    if ([System.IO.Path]::IsPathRooted($Candidate)) {
        return $Candidate
    }

    return (Join-Path (Get-Location).Path $Candidate)
}

if (-not (Get-Command pandoc -ErrorAction SilentlyContinue)) {
    throw "Pandoc is not installed or not available in PATH."
}

$templatePath = Join-Path $PSScriptRoot "template.docx"
if (-not (Test-Path -LiteralPath $templatePath -PathType Leaf)) {
    throw "template.docx was not found next to the script: $templatePath"
}

$resolvedInput = Resolve-InputPath -Candidate $InputFile
$inputItem = Get-Item -LiteralPath $resolvedInput
$inputDir = $inputItem.Directory.FullName
$inputName = $inputItem.Name
$inputStem = [System.IO.Path]::GetFileNameWithoutExtension($inputName)

$resolvedOutputDir = Resolve-OutputDir -Candidate $OutputDir
if ([string]::IsNullOrWhiteSpace($resolvedOutputDir)) {
    $resolvedOutputDir = $inputDir
}

New-Item -ItemType Directory -Force -Path $resolvedOutputDir | Out-Null
$outputFile = Join-Path $resolvedOutputDir "$inputStem.docx"

Write-Host "Converting: $inputName" -ForegroundColor Green
Write-Host "Template:  $(Split-Path -Leaf $templatePath)" -ForegroundColor Green
Write-Host "Output:    $outputFile" -ForegroundColor Green

Push-Location $inputDir
try {
    & pandoc -f markdown -t docx --reference-doc="$templatePath" -o "$outputFile" "$inputName"
    if ($LASTEXITCODE -ne 0) {
        throw "Pandoc failed while generating the DOCX file."
    }
}
finally {
    Pop-Location
}

Write-Host "Success: DOCX created successfully." -ForegroundColor Green
Write-Host "File:    $outputFile" -ForegroundColor Green
