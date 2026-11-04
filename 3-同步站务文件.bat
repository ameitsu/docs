@echo off
chcp 65001 >nul
title VitePress - Sync Stdfiles

cd /d "%~dp0"

if not exist "tools\sync-stdfiles.ps1" (
  echo   [ERROR] tools\sync-stdfiles.ps1 not found.
  echo.
  pause
  exit /b 1
)

powershell -NoProfile -ExecutionPolicy Bypass -File "tools\sync-stdfiles.ps1"
