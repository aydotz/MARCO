@echo off
title GitHub MARCO Repository Setup
cls
echo.
echo ==========================================
echo GitHub MARCO Repository Setup
echo ==========================================
echo.

:: ==========================================
:: Define Git path (handles spaces in path)
:: ==========================================
set GIT_PATH="C:\Program Files\Git\bin\git.exe"

:: ==========================================
:: STEP 1: Verify Git is installed
:: ==========================================
echo.
echo [STEP 1] Verifying Git installation...
%GIT_PATH% --version >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo ERROR: Git is not installed or not working properly.
    echo Please install Git from: https://git-scm.com
    echo.
    pause
    exit /b 1
)
echo.
echo ✓ Git found and working.
echo.

:: ==========================================
:: STEP 2: Configure Git settings
:: ==========================================
echo.
echo [STEP 2] Configuring Git settings...
%GIT_PATH% config --global user.name "MARCO User"
%GIT_PATH% config --global user.email "marco@example.com"
%GIT_PATH% config --global core.editor "notepad.exe"
%GIT_PATH% config --global credential.helper store
echo.
echo ✓ Git configuration set.
echo.

:: ==========================================
:: STEP 3: Set up GitHub remote connection
:: ==========================================
echo.
echo [STEP 3] Setting up GitHub remote connection...
echo.

:: Change to the MARCO directory
cd /d C:\Users\HP\Documents\MARCO 2>nul
if %errorlevel% neq 0 (
    echo.
    echo Creating MARCO directory...
    mkdir C:\Users\HP\Documents\MARCO
    cd /d C:\Users\HP\Documents\MARCO
)

:: Initialize git repo if not already
if not exist .git (
    echo Initializing new Git repository...
    %GIT_PATH% init
    echo.
    echo ✓ Git repository initialized.
) else (
    echo Git repository already exists.
)

:: Add the GitHub remote (configure PAT later)
echo Adding GitHub remote origin...
%GIT_PATH% remote add origin https://github.com/aydotz/MARCO.git 2>nul
if %errorlevel% equ 0 (
    echo.
    echo ✓ Remote origin added.
    echo Remote URL: https://github.com/aydotz/MARCO.git
) else (
    echo.
    echo ✗ Failed to add remote. Check your internet connection.
    pause
    exit /b 1
)

:: Set main branch
%GIT_PATH% branch -M main 2>nul
echo.

:: ==========================================
:: STEP 4: Test connection to GitHub
:: ==========================================
echo.
echo [STEP 4] Testing GitHub connection...
echo.
%GIT_PATH% ls-remote origin >nul 2>&1
if %errorlevel% equ 0 (
    echo.
    echo ✓ Successfully connected to GitHub!
    echo Your PAT is working correctly.
) else (
    echo.
    echo ✗ Could not connect to GitHub.
    echo Possible issues:
    echo   - PAT may have expired or be invalid
    echo   - No internet access
    echo   - Repository URL may be incorrect
    echo.
    echo Would you like to continue anyway? (y/n)
    set /p response=
    if /i "%response%" NEQ "Y" (
        pause
        exit /b 1
    )
)

:: ==========================================
:: STEP 5: Pull existing content (if any)
:: ==========================================
echo.
echo [STEP 5] Pulling existing content from GitHub...
%GIT_PATH% pull origin main 2>nul
set pull_result=%errorlevel%
if %pull_result% equ 0 (
    echo.
    echo ✓ Pulled existing content.
    echo.
) else if %pull_result% equ 128 (
    echo.
    echo ! No content to pull (empty repo or first time). This is OK.
    echo.
) else (
    echo.
    echo ! Pull had issues (exit code: %pull_result%), but continuing...
    echo.
)

:: ==========================================
:: STEP 6: Final summary and next steps
:: ==========================================
echo.
echo ==========================================
echo Setup Complete! ✓
echo ==========================================
echo.
echo Repository: https://github.com/aydotz/MARCO.git
echo Local folder: C:\Users\HP\Documents\MARCO
echo.
echo Next steps:
echo   1. Add your code files to the MARCO folder
echo   2. Run: %GIT_PATH% add .
echo   3. Run: %GIT_PATH% commit -m "your message"
echo   4. Run: %GIT_PATH% push -u origin main
echo.
echo When prompted for password during git push:
echo   - Paste your PAT: [your personal access token]
echo.
echo To avoid typing PAT every time:
echo   The credential helper is already configured (step 2)
echo.
echo.
pause