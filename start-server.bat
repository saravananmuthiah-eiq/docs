@echo off
REM Simple HTTP Server Launcher for RPA Assistant Documentation
REM This script starts a local web server to view the documentation

echo.
echo ========================================
echo  RPA Assistant Documentation Server
echo ========================================
echo.

cd /d "%~dp0"

echo Starting local web server...
echo.
echo Documentation will be available at:
echo   http://localhost:8000/index.html
echo.
echo Press Ctrl+C to stop the server
echo.

REM Try Python 3 first
where python >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo Using Python...
    python -m http.server 8000
    goto :end
)

REM Try Python 3 explicitly
where python3 >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo Using Python 3...
  python3 -m http.server 8000
    goto :end
)

REM Try py launcher
where py >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo Using py launcher...
    py -m http.server 8000
    goto :end
)

echo.
echo ERROR: Python is not installed or not in PATH
echo.
echo Please install Python from https://www.python.org/downloads/
echo Or open index.html directly in Firefox (works best with file:// protocol)
echo.
pause

:end
