@echo off
chcp 65001 >nul
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0..\apply_luau_patch.ps1" -MapPath "%~dp0leonida_films_zh.json" -TargetPath "%~1"
echo.
pause
