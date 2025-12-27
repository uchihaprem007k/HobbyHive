@echo off
REM HobbyHive Mobile - Android Run Script for Windows Command Prompt
REM This script runs the React Native app on Android

echo Starting HobbyHive Mobile (Android)...
echo.

REM Change to the script directory
cd /d "%~dp0"

REM Navigate to mobile app directory
cd apps\mobile
if errorlevel 1 (
    echo ERROR: Mobile app directory not found.
    exit /b 1
)

REM Check if node_modules exists
if not exist "node_modules" (
    echo ERROR: node_modules not found. Please run 'npm install' first.
    echo You can run: cd apps\mobile ^&^& npm install
    exit /b 1
)

REM Check if Android directory exists
if not exist "android" (
    echo ERROR: Android directory not found. React Native Android setup may be incomplete.
    exit /b 1
)

echo Requirements:
echo   1. Android Studio installed and configured
echo   2. Android emulator running OR Android device connected via USB
echo   3. Backend server running (if using API)
echo.

echo Starting Metro bundler and Android app...
echo Press Ctrl+C to stop
echo.

REM Start Metro bundler and run Android app
call npm run android

