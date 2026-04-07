# llm-security-pipeline

A small Windows-first prototype for LLM safety checks and lightweight prompt
injection evaluation.

## What is included

- A minimal prompt guard example in [scripts/demo_guard.py](scripts/demo_guard.py)
- Tests for the guard logic in [tests/test_demo_guard.py](tests/test_demo_guard.py)
- Local quality tooling with `ruff`, `mypy`, `pytest`, and `pre-commit`
- A reusable Garak quick-scan script in [scripts/run_garak_quick.ps1](scripts/run_garak_quick.ps1)

## Local setup

This repo is designed to work from Windows PowerShell without WSL.

### 1. Create the dev environment

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\setup_quality_windows.ps1 -RunChecks
```

### 2. Run checks

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\run_checks.ps1
```

### 3. Run the Garak quick scan

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\run_garak_quick.ps1
```

By default the Garak script tries these OpenAI-compatible endpoints:

1. `http://127.0.0.1:11434/v1/`
2. `http://172.25.80.1:11435/v1/`

It uses:

- model: `ollama/gemma4:e4b-96k`
- config: [garak_quick.yaml](garak_quick.yaml)
- report directory: `.\reports\garak`

## Repo structure

```text
.
|-- .pre-commit-config.yaml
|-- garak_quick.yaml
|-- pyproject.toml
|-- scripts
|   |-- demo_guard.py
|   |-- run_checks.ps1
|   |-- run_garak_quick.ps1
|   `-- setup_quality_windows.ps1
`-- tests
    `-- test_demo_guard.py
```

## Continuous integration

GitHub Actions runs:

- `ruff check`
- `mypy`
- `pytest`

on pushes and pull requests.

## License

This project is released under the MIT License. See [LICENSE](LICENSE).
