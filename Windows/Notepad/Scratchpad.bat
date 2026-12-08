@echo off
setlocal
set "APP_DIR=%~dp0"
set "VENV_PYW=%APP_DIR%.venv\Scripts\pythonw.exe"
set "VENV_PY=%APP_DIR%.venv\Scripts\python.exe"

if exist "%VENV_PYW%" (
    start "" "%VENV_PYW%" "%APP_DIR%ephemeral_pad.py" %*
    exit /b 0
)

if exist "%VENV_PY%" (
    start "" "%VENV_PY%" "%APP_DIR%ephemeral_pad.py" %*
    exit /b 0
)

where pythonw.exe >nul 2>nul
if %errorlevel%==0 (
    start "" pythonw.exe "%APP_DIR%ephemeral_pad.py" %*
    exit /b 0
)

start "" python.exe "%APP_DIR%ephemeral_pad.py" %*
