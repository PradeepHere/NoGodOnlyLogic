#!/bin/bash

# Sydney Health Dashboard - Quick Setup Script
# This script helps you quickly set up and deploy your dashboard

echo "🏥 Sydney Health Dashboard - Quick Setup"
echo "========================================"
echo ""

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo "❌ Git is not installed. Please install Git first."
    echo "   Visit: https://git-scm.com/downloads"
    exit 1
fi

echo "✅ Git is installed"
echo ""

# Get user information
read -p "Enter your GitHub username: " github_username
read -p "Enter repository name (default: sydney-health-dashboard): " repo_name
repo_name=${repo_name:-sydney-health-dashboard}

echo ""
echo "📝 Configuration:"
echo "   GitHub Username: $github_username"
echo "   Repository Name: $repo_name"
echo ""

# Initialize git if not already initialized
if [ ! -d .git ]; then
    echo "🔧 Initializing Git repository..."
    git init
    echo "✅ Git initialized"
else
    echo "✅ Git already initialized"
fi

# Add files
echo ""
echo "📦 Adding files to Git..."
git add sydney-health-dashboard.html README.md SETUP_GUIDE.md .gitignore

# Commit
echo "💾 Creating initial commit..."
git commit -m "Initial commit - Sydney Health Dashboard

- Added health monitoring dashboard
- Added comprehensive README
- Added setup guide
- Configured .gitignore"

echo "✅ Files committed"
echo ""

# Set main branch
git branch -M main

echo "🌐 Next Steps:"
echo ""
echo "1. Create a new repository on GitHub:"
echo "   → Go to: https://github.com/new"
echo "   → Repository name: $repo_name"
echo "   → Make it Public"
echo "   → Don't initialize with README (we already have one)"
echo "   → Click 'Create repository'"
echo ""
echo "2. Run these commands to push your code:"
echo ""
echo "   git remote add origin https://github.com/$github_username/$repo_name.git"
echo "   git push -u origin main"
echo ""
echo "3. Enable GitHub Pages:"
echo "   → Go to: https://github.com/$github_username/$repo_name/settings/pages"
echo "   → Source: Deploy from branch 'main'"
echo "   → Click 'Save'"
echo ""
echo "4. Your dashboard will be live at:"
echo "   🔗 https://$github_username.github.io/$repo_name/sydney-health-dashboard.html"
echo ""
echo "⏱️  Note: GitHub Pages may take 1-2 minutes to deploy"
echo ""

# Ask if user wants to open GitHub
read -p "Would you like to open GitHub in your browser now? (y/n): " open_browser

if [ "$open_browser" = "y" ] || [ "$open_browser" = "Y" ]; then
    echo "🌐 Opening GitHub..."
    open "https://github.com/new" 2>/dev/null || xdg-open "https://github.com/new" 2>/dev/null || start "https://github.com/new" 2>/dev/null
fi

echo ""
echo "✨ Setup complete! Follow the steps above to deploy your dashboard."
echo ""
