param([switch]$RunChecks)
$ErrorActionPreference = "Stop"

$pythonCommand = $null
$pythonArgs = @()

if (Get-Command py -ErrorAction SilentlyContinue) {
  $pythonCommand = "py"
  $pythonArgs = @("-3")
} elseif (Get-Command python -ErrorAction SilentlyContinue) {
  $pythonCommand = "python"
} elseif (Test-Path "C:\Users\User\AppData\Local\Programs\Python\Python313\python.exe") {
  $pythonCommand = "C:\Users\User\AppData\Local\Programs\Python\Python313\python.exe"
} else {
  throw "No usable Python launcher found"
}

if (-not (Test-Path '.\.venv-dev\Scripts\python.exe')) {
  & $pythonCommand @pythonArgs -m venv .venv-dev
}

.\.venv-dev\Scripts\python -m pip install -U pip
.\.venv-dev\Scripts\python -m pip install pytest ruff mypy pre-commit pyyaml

if ($RunChecks) {
  if (Test-Path '.\scripts') {
    .\.venv-dev\Scripts\ruff check .\scripts
    .\.venv-dev\Scripts\mypy .\scripts
  }
  if (Test-Path '.\tests') {
    .\.venv-dev\Scripts\pytest -q
  } else {
    Write-Host "[INFO] No tests directory, skipping pytest"
  }
}

Write-Host "[DONE] setup_quality_windows.ps1 completed"
