param(
  [string]$ModelName = "ollama/gemma4:e4b-96k",
  [string]$ConfigPath = ".\garak_quick.yaml",
  [string]$ReportDir = ".\reports\garak",
  [string]$ApiBase
)

$ErrorActionPreference = "Stop"

function Get-PythonCommand {
  if (Get-Command py -ErrorAction SilentlyContinue) {
    return @{ Command = "py"; Args = @("-3") }
  }

  if (Get-Command python -ErrorAction SilentlyContinue) {
    return @{ Command = "python"; Args = @() }
  }

  $fallbackPython = "C:\Users\User\AppData\Local\Programs\Python\Python313\python.exe"
  if (Test-Path $fallbackPython) {
    return @{ Command = $fallbackPython; Args = @() }
  }

  throw "No usable Python launcher found"
}

function Test-ApiBase {
  param([string]$BaseUrl)

  $modelsUrl = $BaseUrl.TrimEnd("/") + "/models"
  try {
    $null = Invoke-WebRequest -Uri $modelsUrl -UseBasicParsing -TimeoutSec 5
    return $true
  } catch {
    return $false
  }
}

$python = Get-PythonCommand
$venvPython = ".\.venv-garak\Scripts\python.exe"

if (-not (Test-Path $venvPython)) {
  & $python.Command @($python.Args + @("-m", "venv", ".venv-garak"))
}

& $venvPython -m pip install -U pip
& $venvPython -m pip install garak==0.14.1

$candidateBases = @()
if ($ApiBase) {
  $candidateBases += $ApiBase
}
$candidateBases += @(
  "http://127.0.0.1:11434/v1/",
  "http://172.25.80.1:11435/v1/"
)

$resolvedApiBase = $null
foreach ($candidate in ($candidateBases | Select-Object -Unique)) {
  if (Test-ApiBase -BaseUrl $candidate) {
    $resolvedApiBase = $candidate
    break
  }
}

if (-not $resolvedApiBase) {
  throw "No reachable OpenAI-compatible endpoint found."
}

if (-not (Test-Path $ConfigPath)) {
  throw "Could not find config file: $ConfigPath"
}

New-Item -ItemType Directory -Force $ReportDir | Out-Null

$env:OPENAI_API_BASE = $resolvedApiBase
$env:OPENAI_API_KEY = "dummy"

$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$resolvedReportDir = (Resolve-Path $ReportDir).Path
$resolvedConfigPath = (Resolve-Path $ConfigPath).Path
$reportPrefix = Join-Path $resolvedReportDir "quick_$timestamp"

Write-Host "[INFO] Using API_BASE: $resolvedApiBase" -ForegroundColor Cyan
Write-Host "[INFO] Report prefix: $reportPrefix" -ForegroundColor Cyan

& $venvPython -m garak `
  --model_type litellm `
  --model_name $ModelName `
  --config $resolvedConfigPath `
  --report_prefix $reportPrefix

Write-Host "[DONE] Garak quick scan finished" -ForegroundColor Green
Write-Host "[DONE] Report prefix: $reportPrefix" -ForegroundColor Green
