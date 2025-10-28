# TaskNest - Run Application
# Simple script to run the TaskNest application

Write-Host "========================================" -ForegroundColor Yellow
Write-Host "   🐝 Starting TaskNest 🐝" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Yellow
Write-Host ""

# Activate virtual environment
Write-Host "Activating virtual environment..." -ForegroundColor Cyan
& .\venv\Scripts\Activate.ps1

# Check if .env exists
if (-not (Test-Path ".env")) {
    Write-Host "⚠ Warning: .env file not found!" -ForegroundColor Yellow
    Write-Host "Please create .env file from .env.example" -ForegroundColor Yellow
    Write-Host ""
}

# Run the application
Write-Host "Starting Flask application..." -ForegroundColor Cyan
Write-Host "Access the application at: http://localhost:5000" -ForegroundColor Green
Write-Host "Press Ctrl+C to stop the server" -ForegroundColor Gray
Write-Host ""

python app.py
