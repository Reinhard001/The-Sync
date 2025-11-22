@echo off
echo ========================================
echo Push The Sync to GitHub
echo ========================================
echo.

cd "C:\Users\Aureli\Desktop\The Sync"

echo Current Status:
echo ===============
git status
echo.

echo ========================================
echo INSTRUCTIONS:
echo ========================================
echo 1. Go to: https://github.com/new
echo 2. Create a new repository named: the-sync
echo 3. DO NOT initialize with README or .gitignore
echo 4. Click "Create repository"
echo.

set /p username="Enter your GitHub username: "
echo.

echo Your repository URL will be:
echo https://github.com/%username%/the-sync.git
echo.

set /p confirm="Is this correct? (y/n): "
if /i "%confirm%" NEQ "y" (
    echo.
    echo Cancelled. Please run again with correct username.
    pause
    exit
)

echo.
echo ========================================
echo Adding remote and pushing...
echo ========================================
echo.

git remote add origin https://github.com/%username%/the-sync.git
git branch -M main
git push -u origin main

echo.
echo ========================================
if %ERRORLEVEL% EQU 0 (
    echo SUCCESS! Your code is now on GitHub!
    echo.
    echo View at: https://github.com/%username%/the-sync
    echo.
    echo Next steps:
    echo - Deploy to Render.com (see QUICK_START_LIVE_SERVER.md^)
    echo - Share your repository
    echo - Start collaborating!
) else (
    echo.
    echo Push failed. Common issues:
    echo - Repository doesn't exist on GitHub
    echo - Authentication failed (use Personal Access Token^)
    echo - Remote already exists (run: git remote remove origin^)
    echo.
    echo See PUSH_TO_GITHUB.md for help
)
echo ========================================
echo.

pause
