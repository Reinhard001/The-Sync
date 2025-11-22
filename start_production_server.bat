@echo off
REM Test Gunicorn Server Configuration

echo ========================================
echo Testing The Sync Production Server
echo ========================================
echo.

cd "C:\Users\Aureli\Desktop\The Sync"

echo Activating virtual environment...
call .venv\Scripts\activate.bat

echo.
echo Collecting static files...
python manage.py collectstatic --noinput

echo.
echo ========================================
echo Starting Gunicorn Server...
echo Server will run at: http://localhost:8000
echo Press CTRL+C to stop
echo ========================================
echo.

gunicorn thesync_project.wsgi:application --bind 0.0.0.0:8000 --workers 2 --timeout 60

pause
