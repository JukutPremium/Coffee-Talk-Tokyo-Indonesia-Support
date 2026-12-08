@echo off
title Coffee Talk Tokyo - Pulihkan File Asli
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0installer.ps1" -Mode restore
echo.
pause
