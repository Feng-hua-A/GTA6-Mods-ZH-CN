@echo off
chcp 65001 >nul
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0patch_wardrobe_zh.ps1" "%~1"
echo.
pause
