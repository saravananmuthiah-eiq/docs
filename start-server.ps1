# RPA Assistant Documentation Server
# PowerShell script to start a local HTTP server

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host " RPA Assistant Documentation Server" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Get script directory
$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptPath

Write-Host "Starting local web server..." -ForegroundColor Green
Write-Host ""
Write-Host "Documentation will be available at:" -ForegroundColor Yellow
Write-Host "  http://localhost:8000/index.html" -ForegroundColor White
Write-Host ""
Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Gray
Write-Host ""

# Check if Python is installed
$pythonCommand = $null

if (Get-Command python -ErrorAction SilentlyContinue) {
    $pythonCommand = "python"
} elseif (Get-Command python3 -ErrorAction SilentlyContinue) {
    $pythonCommand = "python3"
} elseif (Get-Command py -ErrorAction SilentlyContinue) {
    $pythonCommand = "py"
}

if ($pythonCommand) {
    Write-Host "Using $pythonCommand..." -ForegroundColor Green
    Write-Host ""
    
    # Try to open browser automatically
    Start-Sleep -Seconds 2
    try {
        Start-Process "http://localhost:8000/index.html"
    } catch {
        Write-Host "Could not open browser automatically. Please open manually." -ForegroundColor Yellow
    }
    
    # Start Python HTTP server
    & $pythonCommand -m http.server 8000
} else {
    Write-Host "ERROR: Python is not installed or not in PATH" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please install Python from: https://www.python.org/downloads/" -ForegroundColor Yellow
    Write-Host "Or open index.html directly in Firefox" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Press any key to exit..."
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}
