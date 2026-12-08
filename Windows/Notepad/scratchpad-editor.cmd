@echo off
setlocal
set "APP_DIR=%~dp0"
set "APP=%APP_DIR%ephemeral_pad.py"
set "VENV_PYW=%APP_DIR%.venv\Scripts\pythonw.exe"
set "VENV_PY=%APP_DIR%.venv\Scripts\python.exe"

if "%~1"=="-V" goto :show_ver
if "%~1"=="--version" goto :show_ver

if exist "%VENV_PY%" (
    "%VENV_PY%" "%APP%" --editor %*
    exit /b %errorlevel%
)

if exist "%VENV_PYW%" (
    "%VENV_PYW%" "%APP%" --editor %*
    exit /b %errorlevel%
)

where python.exe >nul 2>nul
if %errorlevel%==0 (
    python.exe "%APP%" --editor %*
    exit /b %errorlevel%
)

pythonw.exe "%APP%" --editor %*
exit /b %errorlevel%

:show_ver
echo Scratchpad Editor 1.0 (Windows 11 GUI)
exit /b 0
