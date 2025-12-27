# HobbyHive Mobile - Android Run Script for Windows PowerShell
# This script runs the React Native app on Android

Write-Host "Starting HobbyHive Mobile (Android)..." -ForegroundColor Yellow
Write-Host ""

# Change to the script directory
Set-Location $PSScriptRoot

# Navigate to mobile app directory
$mobileDir = Join-Path $PSScriptRoot "apps\mobile"
if (-not (Test-Path $mobileDir)) {
    Write-Host "ERROR: Mobile app directory not found at: $mobileDir" -ForegroundColor Red
    exit 1
}

Set-Location $mobileDir

# Check if node_modules exists
if (-not (Test-Path "node_modules")) {
    Write-Host "ERROR: node_modules not found. Please run 'npm install' first." -ForegroundColor Red
    Write-Host "You can run: cd apps\mobile && npm install" -ForegroundColor Yellow
    exit 1
}

# Check if Android environment is set up
$androidDir = Join-Path $mobileDir "android"
if (-not (Test-Path $androidDir)) {
    Write-Host "ERROR: Android directory not found. React Native Android setup may be incomplete." -ForegroundColor Red
    exit 1
}

Write-Host "Requirements:" -ForegroundColor Cyan
Write-Host "  1. Android Studio installed and configured" -ForegroundColor White
Write-Host "  2. Android emulator running OR Android device connected via USB" -ForegroundColor White
Write-Host "  3. Backend server running (if using API)" -ForegroundColor White
Write-Host ""

# Check if adb is available (Android Debug Bridge)
$adbCheck = Get-Command adb -ErrorAction SilentlyContinue
if (-not $adbCheck) {
    Write-Host "WARNING: 'adb' command not found. Android SDK may not be in PATH." -ForegroundColor Yellow
    Write-Host "Please ensure Android SDK platform-tools are in your PATH." -ForegroundColor Yellow
    Write-Host ""
}

Write-Host "Starting Metro bundler and Android app..." -ForegroundColor Green
Write-Host "Press Ctrl+C to stop" -ForegroundColor Yellow
Write-Host ""

# Start Metro bundler and run Android app
# React Native run-android will automatically start Metro if not running
npm run android

