#!/bin/bash
# HobbyHive Run Script for Unix/Linux/Mac
# This script runs both the backend and frontend development servers

echo "🐝 Starting HobbyHive..."
echo ""

# Change to the script directory
cd "$(dirname "$0")"

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "❌ node_modules not found. Please run 'npm install' first."
    exit 1
fi

# Check if concurrently is installed
if ! npm list concurrently >/dev/null 2>&1; then
    echo "📦 Installing concurrently..."
    npm install --save-dev concurrently
fi

echo "🚀 Starting backend and frontend servers..."
echo "   Backend:  http://localhost:3001"
echo "   Frontend: http://localhost:3000"
echo ""
echo "Press Ctrl+C to stop both servers"
echo ""

# Run both servers using concurrently via npm script
npm run dev:all

