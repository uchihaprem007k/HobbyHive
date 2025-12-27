#!/bin/bash
# HobbyHive Mobile - Android Run Script for Unix/Linux/Mac
# This script runs the React Native app on Android

echo "Starting HobbyHive Mobile (Android)..."
echo ""

# Change to the script directory
cd "$(dirname "$0")"

# Navigate to mobile app directory
MOBILE_DIR="apps/mobile"
if [ ! -d "$MOBILE_DIR" ]; then
    echo "ERROR: Mobile app directory not found at: $MOBILE_DIR"
    exit 1
fi

cd "$MOBILE_DIR"

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "ERROR: node_modules not found. Please run 'npm install' first."
    echo "You can run: cd apps/mobile && npm install"
    exit 1
fi

# Check if Android directory exists
if [ ! -d "android" ]; then
    echo "ERROR: Android directory not found. React Native Android setup may be incomplete."
    exit 1
fi

echo "Requirements:"
echo "  1. Android Studio installed and configured"
echo "  2. Android emulator running OR Android device connected via USB"
echo "  3. Backend server running (if using API)"
echo ""

# Check if adb is available
if ! command -v adb &> /dev/null; then
    echo "WARNING: 'adb' command not found. Android SDK may not be in PATH."
    echo "Please ensure Android SDK platform-tools are in your PATH."
    echo ""
fi

echo "Starting Metro bundler and Android app..."
echo "Press Ctrl+C to stop"
echo ""

# Start Metro bundler and run Android app
npm run android

