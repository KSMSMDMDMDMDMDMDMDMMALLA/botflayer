@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"
title BotFlayer
set "RUST_LOG=info"

where node >nul 2>nul
if errorlevel 1 (
  echo [BotFlayer] Node.js not found.
  echo Install Node.js 22 LTS from https://nodejs.org/
  pause
  exit /b 1
)

where npm >nul 2>nul
if errorlevel 1 (
  echo [BotFlayer] npm not found. Reinstall Node.js 22 LTS from https://nodejs.org/
  pause
  exit /b 1
)

if not exist "node_modules\prisma\build\index.js" (
  echo [BotFlayer] Installing dependencies. This can take several minutes...
  call npm install --ignore-scripts --no-audit --no-fund
  if errorlevel 1 (
    echo.
    echo [BotFlayer] npm install failed. The complete error is shown above.
    pause
    exit /b 1
  )
)

node scripts\bootstrap.js
set "BOTFLAYER_EXIT=%ERRORLEVEL%"

echo.
if not "%BOTFLAYER_EXIT%"=="0" (
  echo [BotFlayer] Startup failed. The complete error is shown above.
) else (
  echo [BotFlayer] Panel stopped.
)
pause
exit /b %BOTFLAYER_EXIT%
