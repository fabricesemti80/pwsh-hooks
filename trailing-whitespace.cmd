@echo off
pwsh -NoProfile -ExecutionPolicy Bypass -File "%~dp0trailing-whitespace.ps1" %*
exit /b %ERRORLEVEL%
