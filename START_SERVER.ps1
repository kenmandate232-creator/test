# Emergency Alert System - PowerShell Startup Script
# This script starts the server on port 3000

Write-Host "Starting Emergency Alert System..." -ForegroundColor Green
Write-Host ""

cd "c:\Users\PC\Downloads\projectkenneme-main"

# Check if server is already running
$checkPort = netstat -ano | Select-String ":3000"

if ($checkPort) {
    Write-Host "ERROR: Server is already running on port 3000!" -ForegroundColor Red
    Write-Host "Please close the existing server first." -ForegroundColor Red
    Write-Host ""
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "Starting Node.js server..." -ForegroundColor Yellow
Write-Host ""

& "C:\Users\PC\nodejs\node-v20.12.2-win-x64\node.exe" dist/src/server.js

if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Server failed to start!" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}
