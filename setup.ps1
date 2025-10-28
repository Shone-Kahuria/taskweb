# TaskNest Quick Setup Script for Windows PowerShell
# Run this script to set up TaskNest automatically

Write-Host "========================================" -ForegroundColor Yellow
Write-Host "   🐝 TaskNest Setup Script 🐝" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Yellow
Write-Host ""

# Check Python installation
Write-Host "Checking Python installation..." -ForegroundColor Cyan
try {
    $pythonVersion = python --version 2>&1
    Write-Host "✓ Found: $pythonVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Python not found! Please install Python 3.8+ from python.org" -ForegroundColor Red
    exit 1
}

# Create virtual environment
Write-Host "`nCreating virtual environment..." -ForegroundColor Cyan
if (Test-Path "venv") {
    Write-Host "✓ Virtual environment already exists" -ForegroundColor Yellow
} else {
    python -m venv venv
    Write-Host "✓ Virtual environment created" -ForegroundColor Green
}

# Activate virtual environment and install dependencies
Write-Host "`nActivating virtual environment and installing dependencies..." -ForegroundColor Cyan
& .\venv\Scripts\Activate.ps1

Write-Host "Installing required packages..." -ForegroundColor Cyan
pip install --upgrade pip
pip install -r requirements.txt
Write-Host "✓ Dependencies installed" -ForegroundColor Green

# Create .env file if it doesn't exist
Write-Host "`nSetting up environment variables..." -ForegroundColor Cyan
if (Test-Path ".env") {
    Write-Host "✓ .env file already exists" -ForegroundColor Yellow
} else {
    Copy-Item .env.example .env
    Write-Host "✓ Created .env file from template" -ForegroundColor Green
    Write-Host "⚠ IMPORTANT: Edit .env file with your database credentials!" -ForegroundColor Yellow
}

# Database setup instructions
Write-Host "`n========================================" -ForegroundColor Yellow
Write-Host "   Database Setup Required" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Yellow
Write-Host ""
Write-Host "Please ensure PostgreSQL is installed and running." -ForegroundColor Cyan
Write-Host ""
Write-Host "Option 1: Use existing PostgreSQL installation" -ForegroundColor White
Write-Host "  1. Open pgAdmin or psql" -ForegroundColor Gray
Write-Host "  2. Create database: CREATE DATABASE tasknest;" -ForegroundColor Gray
Write-Host "  3. Update .env file with your credentials" -ForegroundColor Gray
Write-Host ""
Write-Host "Option 2: Use Docker (if installed)" -ForegroundColor White
Write-Host "  Run: docker run --name tasknest-postgres -e POSTGRES_PASSWORD=postgres -e POSTGRES_DB=tasknest -p 5432:5432 -d postgres:13" -ForegroundColor Gray
Write-Host ""

$setupDb = Read-Host "Do you want to initialize the database now? (y/n)"
if ($setupDb -eq "y" -or $setupDb -eq "Y") {
    Write-Host "`nInitializing database..." -ForegroundColor Cyan
    python -c "from app import app, db; app.app_context().push(); db.create_all(); print('✓ Database tables created successfully!')"
}

# Final instructions
Write-Host "`n========================================" -ForegroundColor Yellow
Write-Host "   Setup Complete! 🎉" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Yellow
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "  1. Make sure .env file has correct database credentials" -ForegroundColor White
Write-Host "  2. Run the application with: python app.py" -ForegroundColor White
Write-Host "  3. Open your browser to: http://localhost:5000" -ForegroundColor White
Write-Host ""
Write-Host "For detailed instructions, see SETUP.md" -ForegroundColor Gray
Write-Host ""
Write-Host "Happy task managing! 🐝" -ForegroundColor Yellow
Write-Host ""

$runNow = Read-Host "Do you want to start the application now? (y/n)"
if ($runNow -eq "y" -or $runNow -eq "Y") {
    Write-Host "`nStarting TaskNest..." -ForegroundColor Cyan
    python app.py
}
