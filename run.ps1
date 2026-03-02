# AI Employee - PowerShell Quick Start
# Gold Tier - All Features

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  AI Employee - Gold Tier Startup" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

$ScriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $ScriptPath

# Check Python
try {
    $pythonVersion = python --version 2>&1
    Write-Host "Python found: $pythonVersion" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Python not found. Install Python 3.13+" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

function Show-Menu {
    Write-Host ""
    Write-Host "Choose what to run:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "1. Gmail Watcher (Demo Mode)"
    Write-Host "2. WhatsApp Watcher (Demo Mode)"
    Write-Host "3. Bank Watcher (Demo Mode)"
    Write-Host "4. Orchestrator (Process Actions)"
    Write-Host "5. Weekly Audit (CEO Briefing)"
    Write-Host "6. Test All Components"
    Write-Host "7. Exit"
    Write-Host ""
}

do {
    Show-Menu
    $choice = Read-Host "Enter choice (1-7)"
    
    switch ($choice) {
        '1' {
            Write-Host "`n=== Running Gmail Watcher ===" -ForegroundColor Green
            python scripts/gmail_watcher.py --dev-mode --once
        }
        '2' {
            Write-Host "`n=== Running WhatsApp Watcher ===" -ForegroundColor Green
            python scripts/whatsapp_watcher.py --dev-mode --once
        }
        '3' {
            Write-Host "`n=== Running Bank Watcher ===" -ForegroundColor Green
            python scripts/bank_watcher.py --dev-mode --once
        }
        '4' {
            Write-Host "`n=== Running Orchestrator ===" -ForegroundColor Green
            python scripts/orchestrator.py --dev-mode --once
        }
        '5' {
            Write-Host "`n=== Generating CEO Briefing ===" -ForegroundColor Green
            python scripts/weekly_audit.py --dev-mode
            Write-Host "`nBriefing saved to: AI_Employee_Vault/Briefings/" -ForegroundColor Cyan
        }
        '6' {
            Write-Host "`n=== Testing All Components ===" -ForegroundColor Green
            Write-Host ""
            
            Write-Host "[1/7] Testing Gmail Watcher..." -ForegroundColor Cyan
            python scripts/gmail_watcher.py --dev-mode --once
            Write-Host ""
            
            Write-Host "[2/7] Testing WhatsApp Watcher..." -ForegroundColor Cyan
            python scripts/whatsapp_watcher.py --dev-mode --once
            Write-Host ""
            
            Write-Host "[3/7] Testing Bank Watcher..." -ForegroundColor Cyan
            python scripts/bank_watcher.py --dev-mode --once
            Write-Host ""
            
            Write-Host "[4/7] Testing Orchestrator..." -ForegroundColor Cyan
            python scripts/orchestrator.py --dev-mode --once
            Write-Host ""
            
            Write-Host "[5/7] Testing Weekly Audit..." -ForegroundColor Cyan
            python scripts/weekly_audit.py --dev-mode
            Write-Host ""
            
            Write-Host "[6/7] Testing Audit Logger..." -ForegroundColor Cyan
            python scripts/audit_logger.py
            Write-Host ""
            
            Write-Host "[7/7] Testing Error Handler..." -ForegroundColor Cyan
            python scripts/error_handler.py
            Write-Host ""
            
            Write-Host "============================================" -ForegroundColor Green
            Write-Host "  All Tests Complete!" -ForegroundColor Green
            Write-Host "============================================" -ForegroundColor Green
        }
        '7' {
            Write-Host "`nGoodbye!" -ForegroundColor Cyan
        }
        default {
            Write-Host "Invalid choice. Please enter 1-7." -ForegroundColor Red
        }
    }
} while ($choice -ne '7')
