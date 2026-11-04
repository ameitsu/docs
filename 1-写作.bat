@echo off
chcp 65001 >nul
title VitePress - Dev Server

cd /d "%~dp0"

echo.
echo   ============================================
echo      VitePress  -  WRITE MODE
echo   ============================================
echo.
echo      Browser : http://localhost:5173
echo      Hot reload is ON - just save your .md
echo.
echo      Quit    : Ctrl + C
echo.
echo   --------------------------------------------
echo.

if not exist "node_modules" (
  echo   [ERROR] node_modules not found.
  echo   Run this first:
  echo.
  echo       npm install
  echo.
  pause
  exit /b 1
)

REM Delay 4s then open the browser, in the background, silently.
REM   start /b   -> run without a new console window
REM   -WindowStyle Hidden -> the powershell itself shows nothing
start /b "" powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep -Seconds 4; Start-Process 'http://localhost:5173'"

call npm run docs:dev

echo.
echo   Dev server stopped.
pause
