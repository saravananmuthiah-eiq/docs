#!/bin/bash

# Simple HTTP Server Launcher for RPA Assistant Documentation
# This script starts a local web server to view the documentation

echo ""
echo "========================================"
echo " RPA Assistant Documentation Server"
echo "========================================"
echo ""

cd "$(dirname "$0")"

echo "Starting local web server..."
echo ""
echo "Documentation will be available at:"
echo "  http://localhost:8000/index.html"
echo ""
echo "Press Ctrl+C to stop the server"
echo ""

# Try Python 3 first
if command -v python3 &> /dev/null; then
    echo "Using Python 3..."
    python3 -m http.server 8000
elif command -v python &> /dev/null; then
    echo "Using Python..."
    python -m http.server 8000
else
    echo ""
    echo "ERROR: Python is not installed"
    echo ""
    echo "Please install Python 3 from your package manager:"
    echo "  - Ubuntu/Debian: sudo apt install python3"
    echo "  - macOS: brew install python3"
    echo "  - Or download from: https://www.python.org/downloads/"
    echo ""
    echo "Alternatively, open index.html directly in your browser"
    echo ""
    exit 1
fi
