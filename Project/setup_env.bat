@echo off
:: Setup script for Windows CMD: create venv, install requirements, copy .env
if not exist "venv" (
  python -m venv venv
)
venv\Scripts\pip.exe install --upgrade pip
venv\Scripts\pip.exe install -r requirements.txt
if not exist .env (
  copy .env.example .env
)
echo Setup complete. To activate venv: venv\Scripts\activate.bat