@echo off
setlocal
title EasyLRC Launcher
cd /d "%~dp0"

echo ============================================
echo   EasyLRC One-Click Launcher
echo ============================================
echo.

rem Step 1: locate Python (bundled first, then system)
set "PY="
if exist "%~dp0runtime\python\python.exe" set "PY=%~dp0runtime\python\python.exe"
if not defined PY (
  where python >nul 2>&1 && set "PY=python"
)
if not defined PY (
  where py >nul 2>&1 && set "PY=py"
)
if not defined PY (
  echo [ERROR] Python not found. Check runtime\python\python.exe
  pause
  exit /b 1
)

rem Step 2: pick a free port from 8765 to 8775
set "PORT="
for %%P in (8765 8766 8767 8768 8769 8770 8771 8772 8773 8774 8775) do (
  if not defined PORT (
    netstat -ano | findstr ":%%P " >nul 2>&1 || set "PORT=%%P"
  )
)
if not defined PORT (
  echo [ERROR] Ports 8765-8775 are all in use.
  pause
  exit /b 1
)

echo Runtime : %PY%
echo Port    : %PORT%
echo Starting local server...

rem Step 3: start server in a new window, then open browser
start "EasyLRC Server - close this window to stop" cmd /c ""%PY%" -m http.server %PORT% --bind 127.0.0.1"
timeout /t 2 /nobreak >nul
start "" "http://localhost:%PORT%"

echo.
echo EasyLRC is open in your browser.
echo Close the "EasyLRC Server" window to stop the service.
echo.
timeout /t 8 >nul
exit /b
