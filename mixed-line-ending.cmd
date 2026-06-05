@echo off
pwsh -NoProfile -ExecutionPolicy Bypass -File "%~dp0mixed-line-ending.ps1" %*
exit /b %ERRORLEVEL%
