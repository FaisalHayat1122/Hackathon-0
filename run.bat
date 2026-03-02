@echo off
REM AI Employee - Quick Start Script
REM Gold Tier - All Features

echo ============================================
echo   AI Employee - Gold Tier Startup
echo ============================================
echo.

cd /d "%~dp0"

REM Check Python
python --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Python not found. Install Python 3.13+
    pause
    exit /b 1
)

echo.
echo Choose what to run:
echo.
echo 1. Gmail Watcher (Demo Mode)
echo 2. WhatsApp Watcher (Demo Mode)
echo 3. Bank Watcher (Demo Mode)
echo 4. Orchestrator (Process Actions)
echo 5. Weekly Audit (CEO Briefing)
echo 6. Run All Watchers
echo 7. Test All Components
echo 8. Exit
echo.
set /p choice="Enter choice (1-8): "

if "%choice%"=="1" goto gmail
if "%choice%"=="2" goto whatsapp
if "%choice%"=="3" goto bank
if "%choice%"=="4" goto orchestrator
if "%choice%"=="5" goto audit
if "%choice%"=="6" goto all_watchers
if "%choice%"=="7" goto test_all
if "%choice%"=="8" goto end

:gmail
echo.
echo === Running Gmail Watcher ===
python scripts/gmail_watcher.py --dev-mode --once
goto menu

:whatsapp
echo.
echo === Running WhatsApp Watcher ===
python scripts/whatsapp_watcher.py --dev-mode --once
goto menu

:bank
echo.
echo === Running Bank Watcher ===
python scripts/bank_watcher.py --dev-mode --once
goto menu

:orchestrator
echo.
echo === Running Orchestrator ===
python scripts/orchestrator.py --dev-mode --once
goto menu

:audit
echo.
echo === Generating CEO Briefing ===
python scripts/weekly_audit.py --dev-mode
echo.
echo Briefing saved to: AI_Employee_Vault/Briefings/
goto menu

:all_watchers
echo.
echo === Starting All Watchers ===
echo.
echo Starting Gmail Watcher...
start "Gmail Watcher" python scripts/gmail_watcher.py --dev-mode --interval 60
timeout /t 2 /nobreak >nul

echo Starting WhatsApp Watcher...
start "WhatsApp Watcher" python scripts/whatsapp_watcher.py --dev-mode --interval 60
timeout /t 2 /nobreak >nul

echo Starting Bank Watcher...
start "Bank Watcher" python scripts/bank_watcher.py --dev-mode --interval 3600
timeout /t 2 /nobreak >nul

echo Starting Orchestrator...
start "Orchestrator" python scripts/orchestrator.py --dev-mode --interval 30

echo.
echo All watchers started in separate windows!
echo Close the windows to stop each watcher.
goto menu

:test_all
echo.
echo === Testing All Components ===
echo.

echo [1/7] Testing Gmail Watcher...
python scripts/gmail_watcher.py --dev-mode --once
echo.

echo [2/7] Testing WhatsApp Watcher...
python scripts/whatsapp_watcher.py --dev-mode --once
echo.

echo [3/7] Testing Bank Watcher...
python scripts/bank_watcher.py --dev-mode --once
echo.

echo [4/7] Testing Orchestrator...
python scripts/orchestrator.py --dev-mode --once
echo.

echo [5/7] Testing Weekly Audit...
python scripts/weekly_audit.py --dev-mode
echo.

echo [6/7] Testing Audit Logger...
python scripts/audit_logger.py
echo.

echo [7/7] Testing Error Handler...
python scripts/error_handler.py
echo.

echo ============================================
echo   All Tests Complete!
echo ============================================
goto menu

:menu
echo.
pause
cls
goto start

:end
echo.
echo Goodbye!
exit /b 0

:start
cls
goto menu
