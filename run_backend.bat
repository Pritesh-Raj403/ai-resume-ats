@echo off
REM Starts the FastAPI backend on http://localhost:8000 . Keep this window open.
cd /d "%~dp0"
call venv\Scripts\activate.bat
uvicorn backend.main:app --host 0.0.0.0 --port 8000
pause
