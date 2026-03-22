@echo off
REM ══════════════════════════════════════════════════════════════════════════
REM  PR Review Assistant — Build Script
REM
REM  USAGE:  Double-click this file  (or run from Command Prompt)
REM
REM  WHAT IT DOES:
REM    1. Reads  prompt-template.txt   ← edit this to change the review prompt
REM    2. Generates  pr-review.html    ← the app (open in any browser)
REM    3. Opens pr-review.html in your default browser automatically
REM ══════════════════════════════════════════════════════════════════════════

echo.
echo  ┌─────────────────────────────────────┐
echo  │   PR Review Assistant — Build       │
echo  └─────────────────────────────────────┘
echo.

REM ── Find Python ──────────────────────────────────────────────────────────
where python >nul 2>&1
if %errorlevel%==0 (
    set PY=python
    goto :run
)
where python3 >nul 2>&1
if %errorlevel%==0 (
    set PY=python3
    goto :run
)
echo  ERROR: Python not found on your PATH.
echo.
echo  Install Python from https://python.org
echo  (make sure to tick "Add Python to PATH" during install)
echo.
pause
exit /b 1

:run
REM ── Run build.py ─────────────────────────────────────────────────────────
%PY% "%~dp0build.py"
if %errorlevel% neq 0 (
    echo.
    echo  Build failed — see error above.
    pause
    exit /b 1
)

REM ── Open in browser ───────────────────────────────────────────────────────
echo.
echo  Opening pr-review.html ...
start "" "%~dp0pr-review.html"

echo.
pause
