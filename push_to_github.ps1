# Push The Sync to GitHub - Interactive Script

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Push The Sync to GitHub" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Set-Location "C:\Users\Aureli\Desktop\The Sync"

Write-Host "Current Status:" -ForegroundColor Yellow
Write-Host "===============" -ForegroundColor Yellow
git status
Write-Host ""

Write-Host "========================================" -ForegroundColor Green
Write-Host "INSTRUCTIONS:" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host "1. Go to: https://github.com/new"
Write-Host "2. Create a new repository named: the-sync"
Write-Host "3. DO NOT initialize with README or .gitignore"
Write-Host "4. Click 'Create repository'"
Write-Host ""

$username = Read-Host "Enter your GitHub username"
Write-Host ""

Write-Host "Your repository URL will be:" -ForegroundColor Yellow
Write-Host "https://github.com/$username/the-sync.git" -ForegroundColor Cyan
Write-Host ""

$confirm = Read-Host "Is this correct? (y/n)"
if ($confirm -ne "y") {
    Write-Host ""
    Write-Host "Cancelled. Please run again with correct username." -ForegroundColor Red
    pause
    exit
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "Adding remote and pushing..." -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

git remote add origin "https://github.com/$username/the-sync.git"
git branch -M main
git push -u origin main

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
if ($LASTEXITCODE -eq 0) {
    Write-Host "SUCCESS! Your code is now on GitHub!" -ForegroundColor Green
    Write-Host ""
    Write-Host "View at: https://github.com/$username/the-sync" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Yellow
    Write-Host "- Deploy to Render.com (see QUICK_START_LIVE_SERVER.md)"
    Write-Host "- Share your repository"
    Write-Host "- Start collaborating!"
} else {
    Write-Host ""
    Write-Host "Push failed. Common issues:" -ForegroundColor Red
    Write-Host "- Repository doesn't exist on GitHub"
    Write-Host "- Authentication failed (use Personal Access Token)"
    Write-Host "- Remote already exists (run: git remote remove origin)"
    Write-Host ""
    Write-Host "See PUSH_TO_GITHUB.md for help" -ForegroundColor Yellow
}
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

pause
