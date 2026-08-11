@echo off
title Personalized Networking Assistant
echo ============================================
echo  Personalized Networking Assistant
echo ============================================
echo.

set PYTHON=C:\Users\Admin\pna_env\Scripts\python.exe

echo [1/2] Starting FastAPI Backend on http://127.0.0.1:8000 ...
start "FastAPI Backend" cmd /k "%PYTHON% -m uvicorn app.main:app --host 127.0.0.1 --port 8000 --reload"

timeout /t 3 /nobreak >nul

echo [2/2] Starting Streamlit Frontend on http://localhost:8501 ...
start "Streamlit Frontend" cmd /k "%PYTHON% -m streamlit run frontend/streamlit_app.py"

echo.
echo ============================================
echo  Both servers are starting!
echo  Backend API:  http://127.0.0.1:8000
echo  Frontend UI:  http://localhost:8501
echo  API Docs:     http://127.0.0.1:8000/docs
echo ============================================
echo.
echo Close this window or press any key to exit.
pause >nul
