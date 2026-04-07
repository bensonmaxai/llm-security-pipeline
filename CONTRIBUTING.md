# Contributing

感謝貢獻本專案！請遵守以下最小流程，確保品質與可維護性。

## 開發流程

1. 從 `main` 開新分支
2. 完成修改後先跑本地檢查
3. 開 PR，等待 `quality` 綠燈
4. 至少 1 個 approval 後合併

## 本地檢查（Windows PowerShell）

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\run_checks.ps1
```

## 必須通過的檢查

- ruff
- mypy
- pytest
- GitHub Actions `quality` workflow（required check）

## Commit 建議

- 使用清楚訊息，例如：`feat: ...`、`fix: ...`、`chore: ...`
- 一個 commit 聚焦一件事，方便 review / rollback

## Pull Request 準則

- 說明「做了什麼」與「為什麼」
- 若有行為變更，補測試
- 不要把 `.venv*`、`reports/`、暫存檔提交進 repo（請遵守 `.gitignore`）

## 安全與模型測試

如有涉及 guardrail / Garak 調整，請附上：

- 重新執行結果摘要
- 相關報告路徑（或截圖）
