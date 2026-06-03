@echo off
REM Sydney Health Dashboard - Quick Setup Script (Windows)
REM This script helps you quickly set up and deploy your dashboard

echo.
echo 🏥 Sydney Health Dashboard - Quick Setup
echo ========================================
echo.

REM Check if git is installed
where git >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Git is not installed. Please install Git first.
    echo    Visit: https://git-scm.com/downloads
    pause
    exit /b 1
)

echo ✅ Git is installed
echo.

REM Get user information
set /p github_username="Enter your GitHub username: "
set /p repo_name="Enter repository name (default: sydney-health-dashboard): "
if "%repo_name%"=="" set repo_name=sydney-health-dashboard

echo.
echo 📝 Configuration:
echo    GitHub Username: %github_username%
echo    Repository Name: %repo_name%
echo.

REM Initialize git if not already initialized
if not exist .git (
    echo 🔧 Initializing Git repository...
    git init
    echo ✅ Git initialized
) else (
    echo ✅ Git already initialized
)

REM Add files
echo.
echo 📦 Adding files to Git...
git add sydney-health-dashboard.html README.md SETUP_GUIDE.md .gitignore

REM Commit
echo 💾 Creating initial commit...
git commit -m "Initial commit - Sydney Health Dashboard" -m "- Added health monitoring dashboard" -m "- Added comprehensive README" -m "- Added setup guide" -m "- Configured .gitignore"

echo ✅ Files committed
echo.

REM Set main branch
git branch -M main

echo 🌐 Next Steps:
echo.
echo 1. Create a new repository on GitHub:
echo    → Go to: https://github.com/new
echo    → Repository name: %repo_name%
echo    → Make it Public
echo    → Don't initialize with README (we already have one)
echo    → Click 'Create repository'
echo.
echo 2. Run these commands to push your code:
echo.
echo    git remote add origin https://github.com/%github_username%/%repo_name%.git
echo    git push -u origin main
echo.
echo 3. Enable GitHub Pages:
echo    → Go to: https://github.com/%github_username%/%repo_name%/settings/pages
echo    → Source: Deploy from branch 'main'
echo    → Click 'Save'
echo.
echo 4. Your dashboard will be live at:
echo    🔗 https://%github_username%.github.io/%repo_name%/sydney-health-dashboard.html
echo.
echo ⏱️  Note: GitHub Pages may take 1-2 minutes to deploy
echo.

REM Ask if user wants to open GitHub
set /p open_browser="Would you like to open GitHub in your browser now? (y/n): "

if /i "%open_browser%"=="y" (
    echo 🌐 Opening GitHub...
    start https://github.com/new
)

echo.
echo ✨ Setup complete! Follow the steps above to deploy your dashboard.
echo.
pause
