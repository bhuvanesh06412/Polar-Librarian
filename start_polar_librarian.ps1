# The Polar Librarian — Offline Startup Script (Windows PowerShell)
# Starts both the local FastAPI backend (127.0.0.1:8000) and Vite frontend preview (127.0.0.1:5173).

$ErrorActionPreference = "Stop"
$RootDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$BackendPython = Join-Path $RootDir "backend\.venv\Scripts\python.exe"

if (-not (Test-Path $BackendPython)) {
    Write-Error "Backend virtual environment not found at $BackendPython"
}

Write-Host "Starting The Polar Librarian (Offline-First Mode)..." -ForegroundColor Cyan
Write-Host "1. Backend API: http://127.0.0.1:8000 (Docs: http://127.0.0.1:8000/docs)" -ForegroundColor Gray
Write-Host "2. Frontend UI: http://127.0.0.1:5173" -ForegroundColor Gray
Write-Host "Press Ctrl+C to stop both services.`n" -ForegroundColor Yellow

$env:ANONYMIZED_TELEMETRY = "False"
$env:LANGCHAIN_TRACING_V2 = "false"
$env:HF_HUB_OFFLINE = "1"

$backendProc = Start-Process -FilePath $BackendPython `
    -ArgumentList "-m", "uvicorn", "app.main:app", "--host", "127.0.0.1", "--port", "8000" `
    -WorkingDirectory (Join-Path $RootDir "backend") `
    -NoNewWindow -PassThru

$frontendProc = Start-Process -FilePath "node" `
    -ArgumentList "node_modules\vite\bin\vite.js", "preview", "--host", "127.0.0.1", "--port", "5173" `
    -WorkingDirectory (Join-Path $RootDir "frontend") `
    -NoNewWindow -PassThru

try {
    Wait-Process -Id $backendProc.Id, $frontendProc.Id
} finally {
    Stop-Process -Id $backendProc.Id -Force -ErrorAction SilentlyContinue
    Stop-Process -Id $frontendProc.Id -Force -ErrorAction SilentlyContinue
}
