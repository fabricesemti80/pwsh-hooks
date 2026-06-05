@echo off
pwsh -NoProfile -ExecutionPolicy Bypass -File "%~dp0end-of-file-fixer.ps1" %*
exit /b %ERRORLEVEL%
