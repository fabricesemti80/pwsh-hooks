@echo off
pwsh -NoProfile -ExecutionPolicy Bypass -File "%~dp0check-merge-conflict.ps1" %*
exit /b %ERRORLEVEL%
