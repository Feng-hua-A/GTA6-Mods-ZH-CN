@echo off
chcp 65001 >nul
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0patch_motels_zh.ps1" "%~1"
echo.
pause
