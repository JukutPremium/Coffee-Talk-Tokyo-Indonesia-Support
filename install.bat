@echo off
title Coffee Talk Tokyo - Installer Bahasa Indonesia
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0installer.ps1" -Mode install
if errorlevel 1 echo.
echo.
pause
