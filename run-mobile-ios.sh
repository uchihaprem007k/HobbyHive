#!/bin/bash
# HobbyHive Mobile - iOS Run Script for macOS
# This script runs the React Native app on iOS

echo "Starting HobbyHive Mobile (iOS)..."
echo ""

# Check if running on macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
    echo "ERROR: iOS development requires macOS and Xcode."
    exit 1
fi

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

# Check if iOS directory exists
if [ ! -d "ios" ]; then
    echo "ERROR: iOS directory not found. React Native iOS setup may be incomplete."
    exit 1
fi

# Check if CocoaPods dependencies are installed
if [ ! -d "ios/Pods" ]; then
    echo "Installing CocoaPods dependencies..."
    cd ios
    pod install
    if [ $? -ne 0 ]; then
        echo "ERROR: Failed to install CocoaPods dependencies."
        exit 1
    fi
    cd ..
fi

# Check if Xcode is installed
if ! command -v xcodebuild &> /dev/null; then
    echo "ERROR: Xcode command line tools not found."
    echo "Please install Xcode from the App Store."
    exit 1
fi

echo "Requirements:"
echo "  1. Xcode installed and configured"
echo "  2. iOS Simulator available OR iOS device connected"
echo "  3. Backend server running (if using API)"
echo ""

echo "Starting Metro bundler and iOS app..."
echo "Press Ctrl+C to stop"
echo ""

# Start Metro bundler and run iOS app
npm run ios

