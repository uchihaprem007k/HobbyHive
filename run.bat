@echo off
REM HobbyHive Run Script for Windows Command Prompt
REM This script runs both the backend and frontend development servers

echo 🐝 Starting HobbyHive...
echo.

REM Change to the script directory
cd /d "%~dp0"

REM Check if node_modules exists
if not exist "node_modules" (
    echo ❌ node_modules not found. Please run 'npm install' first.
    exit /b 1
)

echo 🚀 Starting backend and frontend servers...
echo    Backend:  http://localhost:3001
echo    Frontend: http://localhost:3000
echo.
echo Press Ctrl+C to stop both servers
echo.

REM Run both servers using concurrently via npm script
call npm run dev:all

