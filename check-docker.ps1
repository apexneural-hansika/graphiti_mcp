# Quick Docker Status Check Script

Write-Host "Checking Docker Desktop status..." -ForegroundColor Cyan
Write-Host ""

# Check if Docker command is available
try {
    $dockerVersion = docker --version 2>&1
    Write-Host "✓ Docker is installed: $dockerVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Docker is NOT installed" -ForegroundColor Red
    Write-Host "  Download from: https://www.docker.com/products/docker-desktop/" -ForegroundColor Yellow
    exit 1
}

# Check if Docker daemon is running
Write-Host ""
Write-Host "Checking if Docker Desktop is running..." -ForegroundColor Cyan
try {
    $containers = docker ps 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ Docker Desktop is RUNNING" -ForegroundColor Green
        Write-Host ""
        Write-Host "You can now run: docker compose up" -ForegroundColor Green
    } else {
        Write-Host "✗ Docker Desktop is NOT running" -ForegroundColor Red
        Write-Host ""
        Write-Host "To start Docker Desktop:" -ForegroundColor Yellow
        Write-Host "  1. Press Windows key and type 'Docker Desktop'" -ForegroundColor Yellow
        Write-Host "  2. Click on Docker Desktop to start it" -ForegroundColor Yellow
        Write-Host "  3. Wait 30-60 seconds for it to start" -ForegroundColor Yellow
        Write-Host "  4. Look for the Docker icon (whale) in your system tray" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "Then run this script again to verify." -ForegroundColor Yellow
    }
} catch {
    Write-Host "✗ Cannot connect to Docker daemon" -ForegroundColor Red
    Write-Host "  Error: $_" -ForegroundColor Red
    Write-Host ""
    Write-Host "Make sure Docker Desktop is running!" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "For more help, see: START_DOCKER.md" -ForegroundColor Cyan

