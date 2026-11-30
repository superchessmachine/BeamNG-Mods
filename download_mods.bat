@echo off
if not exist "%~dp0download_mods.ps1" (
  echo Unzip the whole folder first, then run download_mods.bat from the unzipped folder.
  pause
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0download_mods.ps1"
if errorlevel 1 pause
