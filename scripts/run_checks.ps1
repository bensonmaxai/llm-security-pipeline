param([switch]$Fix)

$ErrorActionPreference = "Stop"

$venvPython = ".\.venv-dev\Scripts\python.exe"

if (-not (Test-Path $venvPython)) {
  Write-Host "[ERR] Could not find .venv-dev. Run setup_quality_windows.ps1 first." -ForegroundColor Red
  exit 1
}

Write-Host "[1/4] ruff" -ForegroundColor Cyan
if ($Fix) {
  & $venvPython -m ruff check .\scripts .\tests --fix
} else {
  & $venvPython -m ruff check .\scripts .\tests
}

Write-Host "[2/4] mypy" -ForegroundColor Cyan
& $venvPython -m mypy .\scripts .\tests

Write-Host "[3/4] pytest" -ForegroundColor Cyan
if (Test-Path ".\tests") {
  & $venvPython -m pytest -q
} else {
  Write-Host "[INFO] No tests directory, skipping pytest"
}

Write-Host "[4/4] pre-commit" -ForegroundColor Cyan
& $venvPython -m pre_commit run --all-files

Write-Host "[DONE] All checks completed" -ForegroundColor Green
