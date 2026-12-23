@echo off
REM Starts the Streamlit frontend on http://localhost:8501 . Keep this window open.
cd /d "%~dp0"
call venv\Scripts\activate.bat
streamlit run frontend/streamlit_app.py
pause
