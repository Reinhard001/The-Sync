# Production Server Test Script
# Run this to test your production server setup locally

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Testing The Sync Production Server" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Set-Location "C:\Users\Aureli\Desktop\The Sync"

Write-Host "Activating virtual environment..." -ForegroundColor Yellow
& ".venv\Scripts\Activate.ps1"

Write-Host ""
Write-Host "Collecting static files..." -ForegroundColor Yellow
python manage.py collectstatic --noinput

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "Starting Gunicorn Server..." -ForegroundColor Green
Write-Host "Server will run at: http://localhost:8000" -ForegroundColor Green
Write-Host "Press CTRL+C to stop" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

gunicorn thesync_project.wsgi:application --bind 0.0.0.0:8000 --workers 2 --timeout 60
