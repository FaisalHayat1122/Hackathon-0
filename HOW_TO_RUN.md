# 🚀 How to Run AI Employee - Gold Tier

Quick start guide for running your Personal AI Employee.

---

## ⚡ Quick Start (Easiest)

### Windows - Double Click to Run

Simply double-click **`run.bat`** in the project folder.

This opens a menu where you can:
1. Run individual components
2. Test all features
3. Start all watchers at once

---

## 📋 Prerequisites Check

```bash
# Check Python version (need 3.13+)
python --version

# Check if in correct directory
dir AI_Employee_Vault
```

---

## 🔧 Installation (First Time Only)

### Step 1: Install Python Dependencies

```bash
cd "D:\new python\Hackathone 0\G Personal AI"
pip install -r requirements.txt
```

### Step 2: Install Playwright (for WhatsApp)

```bash
playwright install
```

### Step 3: Create Environment File

```bash
# Copy the example
copy .env.example .env

# Edit .env with your credentials (optional for demo mode)
notepad .env
```

---

## 📁 What Each File Does

| File | Purpose |
|------|---------|
| `gmail_watcher.py` | Monitors Gmail for new messages |
| `whatsapp_watcher.py` | Monitors WhatsApp Web |
| `bank_watcher.py` | Fetches bank transactions |
| `orchestrator.py` | Processes action files with Claude |
| `weekly_audit.py` | Generates CEO Briefing reports |
| `audit_logger.py` | Logs all actions for compliance |
| `error_handler.py` | Handles errors and retries |

---

## 🎯 Running Individual Components

### 1. Gmail Watcher

```bash
# Demo mode (no real Gmail)
python scripts/gmail_watcher.py --dev-mode --once

# Continuous monitoring (every 60 seconds)
python scripts/gmail_watcher.py --dev-mode --interval 60
```

### 2. WhatsApp Watcher

```bash
# Demo mode
python scripts/whatsapp_watcher.py --dev-mode --once

# Real WhatsApp (requires browser)
python scripts/whatsapp_watcher.py --interval 60
```

### 3. Bank Watcher

```bash
# Demo mode
python scripts/bank_watcher.py --dev-mode --once

# Continuous (every hour)
python scripts/bank_watcher.py --dev-mode --interval 3600
```

### 4. Orchestrator (Brain of the System)

```bash
# Process all pending actions once
python scripts/orchestrator.py --dev-mode --once

# Run continuously (checks every 30 seconds)
python scripts/orchestrator.py --dev-mode --interval 30
```

### 5. Weekly Audit / CEO Briefing

```bash
# Generate CEO Briefing
python scripts/weekly_audit.py --dev-mode

# View the briefing
type AI_Employee_Vault\Briefings\*_Monday_Briefing.md
```

### 6. Test All Components

```bash
# Run all tests
python scripts/gmail_watcher.py --dev-mode --once
python scripts/whatsapp_watcher.py --dev-mode --once
python scripts/bank_watcher.py --dev-mode --once
python scripts/orchestrator.py --dev-mode --once
python scripts/weekly_audit.py --dev-mode
python scripts/audit_logger.py
python scripts/error_handler.py
```

---

## 🖥️ Running MCP Servers

MCP servers enable Claude Code to interact with external services.

### Test Email MCP

```bash
echo {"method":"initialize","jsonrpc":"2.0","id":1} | python mcp-servers/basic_mcp_server.py email stdio
```

### Test Social Media MCP

```bash
echo {"method":"initialize","jsonrpc":"2.0","id":1} | python mcp-servers/social_media_mcp.py stdio
```

### Test Odoo MCP

```bash
echo {"method":"initialize","jsonrpc":"2.0","id":1} | python mcp-servers/odoo_mcp.py stdio
```

---

## 📊 Complete Workflow Example

### Scenario: Process New Emails Automatically

```bash
# Terminal 1: Start Gmail Watcher (runs continuously)
python scripts/gmail_watcher.py --dev-mode --interval 60

# Terminal 2: Start Orchestrator (runs continuously)
python scripts/orchestrator.py --dev-mode --interval 30
```

**What happens:**
1. Gmail Watcher detects new email
2. Creates action file in `Needs_Action/`
3. Orchestrator picks up the file
4. Claude Code processes it (simulated in dev mode)
5. File moved to `Done/`

---

## 📱 View Results in Obsidian

1. Open **Obsidian**
2. Click "Open Vault"
3. Select folder: `AI_Employee_Vault`
4. View:
   - `Dashboard.md` - Real-time status
   - `Briefings/` - CEO reports
   - `Needs_Action/` - Pending items
   - `Done/` - Completed actions

---

## 🔧 Troubleshooting

### "Python not found"
```bash
# Install Python 3.13+ from python.org
# Make sure to check "Add to PATH" during installation
```

### "Module not found"
```bash
# Reinstall dependencies
pip install -r requirements.txt
```

### "Playwright not installed"
```bash
pip install playwright
playwright install
```

### "Unicode decode error"
All scripts now use `encoding='utf-8'` for file operations.

---

## 🎯 Production Mode (Real APIs)

When ready to use real services:

### 1. Configure `.env`

```bash
# Gmail
GMAIL_CLIENT_ID=your_id
GMAIL_CLIENT_SECRET=your_secret

# Bank
BANK_API_URL=https://your-bank-api.com
BANK_API_TOKEN=your_token

# Social Media
TWITTER_API_KEY=your_key
FACEBOOK_ACCESS_TOKEN=your_token
LINKEDIN_ACCESS_TOKEN=your_token

# Odoo
ODOO_URL=http://localhost:8069
ODOO_DB=your_database
ODOO_API_KEY=your_api_key
```

### 2. Set DRY_RUN=false

```bash
# In .env file
DRY_RUN=false
```

### 3. Run Without --dev-mode

```bash
python scripts/gmail_watcher.py --interval 60
```

---

## 📈 Daily Operations

### Morning (9 AM)
1. Open Obsidian vault
2. Check `Dashboard.md` for overnight activity
3. Review `Pending_Approval/` folder
4. Approve/reject pending actions

### Throughout Day
- Watchers run automatically
- Actions logged to `Audit/` folder

### Weekly (Monday 7 AM)
```bash
# Generate CEO Briefing
python scripts/weekly_audit.py
```

---

## 🛑 Stopping Everything

### If running in separate terminals:
- Press `Ctrl+C` in each terminal

### If started via run.bat:
- Close the command windows

---

## 📞 Need Help?

1. Check logs in `AI_Employee_Vault/Logs/`
2. Review error files in `AI_Employee_Vault/Errors/`
3. Read `GOLD_TIER_README.md` for full documentation

---

*AI Employee Gold Tier v1.0 | Ready to Run!*
