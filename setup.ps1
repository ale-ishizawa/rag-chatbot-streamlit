# Quick Setup Script for RAG Chatbot
# This script helps you set up the project quickly

Write-Host "🤖 RAG Chatbot - Setup Script" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

# Check if Python is installed
Write-Host "Checking Python installation..." -ForegroundColor Yellow
$pythonVersion = python --version 2>&1
if ($LASTEXITCODE -eq 0) {
  Write-Host "✓ Python found: $pythonVersion" -ForegroundColor Green
}
else {
  Write-Host "✗ Python not found. Please install Python 3.8 or higher." -ForegroundColor Red
  exit 1
}

Write-Host ""

# Create virtual environment
Write-Host "Creating virtual environment..." -ForegroundColor Yellow
if (Test-Path "venv") {
  Write-Host "✓ Virtual environment already exists" -ForegroundColor Green
}
else {
  python -m venv venv
  Write-Host "✓ Virtual environment created" -ForegroundColor Green
}

Write-Host ""

# Activate virtual environment
Write-Host "Activating virtual environment..." -ForegroundColor Yellow
& .\venv\Scripts\Activate.ps1

Write-Host ""

# Install dependencies
Write-Host "Installing dependencies..." -ForegroundColor Yellow
pip install -r requirements.txt
Write-Host "✓ Dependencies installed" -ForegroundColor Green

Write-Host ""

# Check for .env file
Write-Host "Checking environment configuration..." -ForegroundColor Yellow
if (Test-Path ".env") {
  Write-Host "✓ .env file found" -ForegroundColor Green
}
else {
  Write-Host "⚠ .env file not found" -ForegroundColor Yellow
  Write-Host "Creating .env from template..." -ForegroundColor Yellow
  Copy-Item ".env.example" ".env"
  Write-Host "✓ .env file created" -ForegroundColor Green
  Write-Host ""
  Write-Host "⚠ IMPORTANT: Edit the .env file and add your OpenAI API key!" -ForegroundColor Red
  Write-Host "  Open .env and replace 'your-openai-api-key-here' with your actual key" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "================================" -ForegroundColor Cyan
Write-Host "✓ Setup complete!" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "1. Make sure your OpenAI API key is in the .env file" -ForegroundColor White
Write-Host "2. Run: streamlit run app.py" -ForegroundColor White
Write-Host ""
Write-Host "Happy chatting! 🚀" -ForegroundColor Green
