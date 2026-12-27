@echo off
if not exist ".venv" (
    python -m venv .venv
    if errorlevel 1 exit /b %errorlevel%
)

.venv\Scripts\python.exe -m pip install -r requirements.txt
if errorlevel 1 exit /b %errorlevel%

.venv\Scripts\python.exe -m pytest -v
if errorlevel 1 exit /b %errorlevel%

if not exist "dist" mkdir dist
if errorlevel 1 exit /b %errorlevel%

copy /y src\hello.py dist\hello.py
if errorlevel 1 exit /b %errorlevel%

copy /y src\add.py dist\add.py
if errorlevel 1 exit /b %errorlevel%
