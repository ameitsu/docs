@echo off
chcp 65001 >nul
title VitePress - Deploy to GitHub Pages

cd /d "%~dp0"

echo.
echo   ============================================
echo      DEPLOY TO GITHUB PAGES
echo   ============================================
echo.

REM ---------- 检查依赖 ----------
if not exist "node_modules" (
  echo   [ERROR] node_modules not found.
  echo   Run first:  npm install
  echo.
  pause
  exit /b 1
)

REM ---------- 检查 git 仓库 ----------
if not exist ".git" (
  echo   [INFO] git repo not found, initializing...
  git init
  if errorlevel 1 (
    echo   [ERROR] git init failed.
    pause
    exit /b 1
  )
  git branch -M main
  echo   [OK] git initialized
  echo.
)

REM ---------- 检查远程 ----------
git remote get-url origin >nul 2>&1
if errorlevel 1 (
  echo   [ERROR] No remote 'origin' configured.
  echo.
  echo   Run this once first:
  echo       git remote add origin https://github.com/ameitsu/docs.git
  echo.
  pause
  exit /b 1
)

for /f "delims=" %%r in ('git remote get-url origin') do set REMOTE_URL=%%r
echo   Remote: %REMOTE_URL%
echo.

REM ---------- 1. 构建 ----------
echo   [1/4] Building site...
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
echo   [OK] Build complete
echo.

REM ---------- 2. 提交源码 ----------
echo   [2/4] Committing source code...
echo.
git add -A
git diff --cached --quiet
if errorlevel 1 (
  git commit -m "deploy: %DATE% %TIME%"
  echo   [OK] Committed
) else (
  echo   [SKIP] No source changes
)

REM ---------- 3. 推送源码到 main ----------
echo.
echo   [3/4] Pushing source to main...
echo.
git push origin main
if errorlevel 1 (
  echo.
  echo   [WARN] Push to main failed. If this is the first push, try:
  echo          git push -u origin main
  echo.
)

REM ---------- 4. 发布产物到 gh-pages ----------
echo.
echo   [4/4] Publishing build output to gh-pages...
echo.

if not exist "docs\.vitepress\dist\index.html" (
  echo   [ERROR] Build output not found: docs\.vitepress\dist\index.html
  echo.
  pause
  exit /b 1
)

REM 用 git subtree 把 dist 推到 gh-pages 分支
REM   1) 在 dist 里临时建一个 git 仓库
REM   2) 提交
REM   3) 强制推到远程 gh-pages 分支
pushd "docs\.vitepress\dist"

if not exist ".git" (
  git init >nul 2>&1
  git checkout -b gh-pages >nul 2>&1
) else (
  git checkout gh-pages >nul 2>&1
)

git add -A
git commit -m "deploy: %DATE% %TIME%" >nul 2>&1

REM 确保有远程
git remote get-url origin >nul 2>&1
if errorlevel 1 (
  git remote add origin %REMOTE_URL%
)

echo   Pushing to gh-pages branch...
git push -f origin gh-pages
set PUSH_RESULT=%errorlevel%

popd

echo.
if %PUSH_RESULT% equ 0 (
  echo   ============================================
  echo    DEPLOY SUCCESS
  echo   ============================================
  echo.
  echo   Site URL (may take 1-2 minutes to update):
  echo.
  echo       https://ameitsu.github.io/docs/
  echo.
  echo   If this is the first deploy, make sure:
  echo       Repo - Settings - Pages - Source = gh-pages branch (root)
  echo.
) else (
  echo   ============================================
  echo    PUSH FAILED
  echo   ============================================
  echo.
  echo   Check that:
  echo     1. The repo exists on GitHub
  echo     2. You have push permission
  echo     3. Your credentials are valid
  echo.
)

pause
