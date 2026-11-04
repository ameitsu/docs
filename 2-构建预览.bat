@echo off
chcp 65001 >nul
title VitePress - Build ^& Preview

cd /d "%~dp0"

echo.
echo   ============================================
echo      VitePress  -  BUILD + PREVIEW
echo   ============================================
echo.

if not exist "node_modules" (
  echo   [ERROR] node_modules not found.
  echo   Run this first:  npm install
  echo.
  pause
  exit /b 1
)

echo   [1/2] Building...
echo.
call npm run docs:build
if errorlevel 1 (
  echo.
  echo   ============================================
  echo    BUILD FAILED - read the errors above.
  echo   ============================================
  echo.
  pause
  exit /b 1
)

echo.
echo   [2/2] Build OK. Starting preview...
echo.
echo      Preview : http://localhost:4173
echo      Quit    : Ctrl + C
echo.
echo   --------------------------------------------
echo.

REM Delay 4s then open the browser, in the background, silently.
REM   start /b   -> run without a new console window
REM   -WindowStyle Hidden -> the powershell itself shows nothing
start /b "" powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep -Seconds 4; Start-Process 'http://localhost:4173'"

call npm run docs:preview

echo.
echo   Preview stopped.
pause
