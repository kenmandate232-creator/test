@echo off
REM Emergency Alert System - Startup Script
REM This script starts the server on port 3000

echo Starting Emergency Alert System...
echo.

cd /d "c:\Users\PC\Downloads\projectkenneme-main"

echo Checking if server is running...
netstat -ano | findstr :3000 >nul
if %errorlevel% equ 0 (
    echo.
    echo ERROR: Server is already running on port 3000!
    echo Please close the existing server first.
    echo.
    pause
    exit /b 1
)

echo.
echo Starting Node.js server...
"C:\Users\PC\nodejs\node-v20.12.2-win-x64\node.exe" dist/src/server.js

if errorlevel 1 (
    echo.
    echo ERROR: Server failed to start!
    pause
    exit /b 1
)

pause
