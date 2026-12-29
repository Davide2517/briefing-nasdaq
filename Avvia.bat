@echo off
cd /d "%~dp0"
title Briefing Nasdaq
where py >nul 2>nul
if %errorlevel%==0 (
  py -3 app.py
  goto fine
)
where python >nul 2>nul
if %errorlevel%==0 (
  python app.py
  goto fine
)
echo Python non trovato. Installalo da python.org e riprova.
pause
exit /b 1
:fine
if not %errorlevel%==0 pause
