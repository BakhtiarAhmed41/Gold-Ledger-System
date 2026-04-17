@echo off
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0apply-app-asar-update.ps1"
if errorlevel 1 pause
