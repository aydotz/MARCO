@echo off
title GitHub Connection Setup
color 09

echo.
echo ==========================================
echo GitHub Connection Setup
echo ==========================================
echo.

:: Check if git is available
git --version >nul 2>&1
if %errorlevel% neq 0 (
    echo Git is not installed or not in PATH.
    echo Please install Git from https://git-scm.com
    echo.
    pause
    exit /b 1
)

echo Git found: %git%

:: Configure git user (optional, but recommended)
echo.
echo Setting up git configuration...
git config --global user.name "GitHub User"
git config --global user.email "user@example.com"

:: Configure credential helper to store PAT
echo.
echo Configuring credential helper for GitHub authentication...
git config --global credential.helper store

:: Test the connection
echo.
echo Testing connection to GitHub...
git ls-remote https://github.com/aydotz/MARCO.git >nul 2>&1
if %errorlevel% equ 0 (
    echo.
    echo ==========================================
    echo ✓ Successfully connected to GitHub!
    echo ==========================================
    echo.
    echo You can now run:
    echo   git push origin main
    echo.
    echo When prompted for password, use your PAT:
    echo   - [your personal access token]
    echo.
) else (
    echo.
    echo ==========================================
    echo ✗ Authentication failed!
    echo ==========================================
    echo.
    echo Please check:
    echo - Your PAT token is valid
    echo - The repository URL is correct
    echo - You have internet access
    echo.
)

pause