# HobbyHive Run Script for Windows PowerShell
# This script runs both the backend and frontend development servers

Write-Host "Starting HobbyHive..." -ForegroundColor Yellow
Write-Host ""

# Change to the script directory
Set-Location $PSScriptRoot

# Check if node_modules exists
if (-not (Test-Path "node_modules")) {
    Write-Host "ERROR: node_modules not found. Please run 'npm install' first." -ForegroundColor Red
    exit 1
}

# Check if concurrently is installed
$concurrentlyPath = Join-Path $PSScriptRoot "node_modules\.bin\concurrently.cmd"
if (-not (Test-Path $concurrentlyPath)) {
    Write-Host "Installing concurrently..." -ForegroundColor Cyan
    npm install --save-dev concurrently
}

Write-Host "Starting backend and frontend servers..." -ForegroundColor Green
Write-Host "   Backend:  http://localhost:3001" -ForegroundColor Blue
Write-Host "   Frontend: http://localhost:3000" -ForegroundColor Green
Write-Host ""
Write-Host "Press Ctrl+C to stop both servers" -ForegroundColor Yellow
Write-Host ""

# Run both servers using concurrently via npm script
npm run dev:all
