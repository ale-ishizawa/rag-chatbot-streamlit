#!/bin/bash

# Quick Setup Script for RAG Chatbot
# This script helps you set up the project quickly

echo "🤖 RAG Chatbot - Setup Script"
echo "================================"
echo ""

# Check if Python is installed
echo "Checking Python installation..."
if command -v python3 &> /dev/null; then
    PYTHON_VERSION=$(python3 --version)
    echo "✓ Python found: $PYTHON_VERSION"
else
    echo "✗ Python not found. Please install Python 3.8 or higher."
    exit 1
fi

echo ""

# Create virtual environment
echo "Creating virtual environment..."
if [ -d "venv" ]; then
    echo "✓ Virtual environment already exists"
else
    python3 -m venv venv
    echo "✓ Virtual environment created"
fi

echo ""

# Activate virtual environment
echo "Activating virtual environment..."
source venv/bin/activate

echo ""

# Install dependencies
echo "Installing dependencies..."
pip install -r requirements.txt
echo "✓ Dependencies installed"

echo ""

# Check for .env file
echo "Checking environment configuration..."
if [ -f ".env" ]; then
    echo "✓ .env file found"
else
    echo "⚠ .env file not found"
    echo "Creating .env from template..."
    cp .env.example .env
    echo "✓ .env file created"
    echo ""
    echo "⚠ IMPORTANT: Edit the .env file and add your OpenAI API key!"
    echo "  Open .env and replace 'your-openai-api-key-here' with your actual key"
fi

echo ""
echo "================================"
echo "✓ Setup complete!"
echo ""
echo "Next steps:"
echo "1. Make sure your OpenAI API key is in the .env file"
echo "2. Run: streamlit run app.py"
echo ""
echo "Happy chatting! 🚀"
