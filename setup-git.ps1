# GitHub Connection Setup Script

Write-Host "=== GitHub Connection Setup ===" -ForegroundColor Cyan

# Check if git is available
$gitPath = git -C . --version 2>$null
if ($LASTEXITCODE -ne 0) {
    Write-Host "Git not found in PATH. Please install Git from https://git-scm.com" -ForegroundColor Red
    return
}

# Set git credential helper to use PAT
Write-Host "Configuring git to use Personal Access Token..." -ForegroundColor Yellow

# Configure git to use credential helper
git config --global credential.helper store

# Test authentication by trying to access GitHub
Write-Host "Testing GitHub authentication..." -ForegroundColor Yellow
try {
    $result = git ls-remote https://github.com/aydotz/MARCO.git 2>$null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ Successfully connected to GitHub!" -ForegroundColor Green
    } else {
        Write-Host "Authentication failed. Please check your PAT." -ForegroundColor Red
    }
} catch {
    Write-Host "Error testing connection: $_" -ForegroundColor Red
}

Write-Host "`nSetup complete!" -ForegroundColor Cyan
Write-Host "You can now run: git push origin main" -ForegroundColor Yellow