@echo off
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0enable-unpacked-app.ps1"
if errorlevel 1 pause
