# VS Code Web 本機啟動工具（`code serve-web`）

這組腳本會在本機 `127.0.0.1:8000` 啟動 VS Code 網頁版，讓你直接在 Chrome 開啟實體機終端機並執行 `codex`。

## 使用方式

1. 雙擊 `start-code-web.bat`（或在 PowerShell 執行 `.\start-code-web.ps1`）。
2. 複製視窗中顯示的 `Chrome URL`（格式為 `http://127.0.0.1:8000/?tkn=...`），貼到 Chrome 開啟。
3. 在網頁版 VS Code 中按 `` Ctrl+` ``（或左上角選單 **Terminal → New Terminal**）開啟實體機 PowerShell 終端機。
4. 在終端機輸入 `codex` 即可開始操作實體機的 Codex。
5. 不用時，回到啟動視窗按 `Ctrl+C` 或關閉視窗即可停止服務。

## 進階參數

```powershell
# 指定其他 port 與預設開啟資料夾
.\start-code-web.ps1 -Port 8080 -Folder "C:\your\project"
```

## 安全說明

- 服務只綁定 `127.0.0.1`（僅限本機瀏覽器連線，不對區網或外網開放）。
- 首次啟動會自動在同資料夾產生隨機 `connection-token.txt` 作為連線密碼，請勿將網址或 token 分享給他人。
- 刪除 `connection-token.txt` 並重新啟動即可重新產生一組新 token。
