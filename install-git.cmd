@echo off
title Git Installer
setlocal

echo.
echo ==========================================
echo Git for Windows Installer
echo ==========================================
echo.

:: Download URL if needed - but we already have the installer
set INSTALLER="C:\Users\HP\Downloads\Git-2.56.1-64-bit.exe"

if not exist "%INSTALLER%" (
    echo ERROR: Installer not found at %INSTALLER%
    echo Please download from: https://git-scm.com
    pause
    exit /b 1
)

echo Installer found. Starting silent installation...
echo.

:: Use /s for silent mode with Inno Setup (Git uses Inno)
:: /norestart prevents automatic restart
start /wait "" "%INSTALLER%" /s /norestart
set EXIT_CODE=%ERRORLEVEL%

if %EXIT_CODE% equ 0 (
    echo.
    echo ==========================================
    echo Git installed successfully!
    echo ==========================================
    echo.
    
    :: Verify installation
    git --version
    if %ERRORLEVEL% equ 0 (
        echo Git is now available in your PATH.
    ) else (
        echo WARNING: Git installed but not in PATH.
        echo You may need to restart your terminal.
    )
) else (
    echo.
    echo Installation failed with exit code: %EXIT_CODE%
    echo.
    echo Possible solutions:
    echo 1. Run the installer manually (double-click)
    echo 2. Restart this script as Administrator
    echo 3. Check: https://git-scm.com/download/win
)

pause