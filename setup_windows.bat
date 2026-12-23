@echo off
REM One-time setup for Windows. Double-click this file, or run it from the project folder.
cd /d "%~dp0"

python --version >nul 2>&1
if errorlevel 1 (
    echo Python is not installed or not in PATH. Install Python 3.11 from python.org and tick "Add Python to PATH".
    pause
    exit /b 1
)

echo [1/4] Creating virtual environment...
python -m venv venv
if errorlevel 1 (
    echo Could not create the virtual environment.
    pause
    exit /b 1
)

echo [2/4] Upgrading pip...
call venv\Scripts\activate.bat
python -m pip install --upgrade pip

echo [3/4] Installing packages (this takes 5-15 minutes the first time)...
pip install -r requirements.txt
if errorlevel 1 (
    echo Package install failed. Read the error above, fix it and run this file again.
    pause
    exit /b 1
)

echo [4/4] Downloading the spaCy English model...
python -m spacy download en_core_web_md
if errorlevel 1 (
    echo spaCy model download failed. Check your internet and run this file again.
    pause
    exit /b 1
)

if not exist .env (
    copy .env.example .env >nul
    echo.
    echo Created .env file. OPEN IT and paste your Supabase and Groq keys before running the app.
)

echo.
echo Setup finished. Next: fill the .env file, then double-click run_backend.bat and run_frontend.bat
pause
