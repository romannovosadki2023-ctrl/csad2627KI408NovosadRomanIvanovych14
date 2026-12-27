@echo off
if not exist ".venv" (
    python -m venv .venv
    if errorlevel 1 exit /b %errorlevel%
)

.venv\Scripts\python.exe -m pip install -r requirements.txt
if errorlevel 1 exit /b %errorlevel%

.venv\Scripts\python.exe src\hello.py
if errorlevel 1 exit /b %errorlevel%
