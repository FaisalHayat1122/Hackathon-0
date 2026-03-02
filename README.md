# 🤖 Personal AI Employee

> **Your life and business on autopilot. Local-first, agent-driven, human-in-the-loop.**

A comprehensive implementation of the **Personal AI Employee Hackathon 0** - Building Autonomous FTEs (Full-Time Equivalents) in 2026.

---

## 📋 Table of Contents

- [Overview](#overview)
- [Architecture](#architecture)
- [Quick Start](#quick-start)
- [Installation](#installation)
- [Usage](#usage)
- [Tier Progress](#tier-progress)
- [Project Structure](#project-structure)
- [Configuration](#configuration)
- [Security](#security)
- [Troubleshooting](#troubleshooting)

---

## 🎯 Overview

This project implements a **Digital FTE** (Full-Time Equivalent) - an AI agent that acts as a personal employee, managing your personal and business affairs 24/7 using:

- **Claude Code** as the reasoning engine
- **Obsidian** as the local dashboard/memory
- **Python Watchers** to monitor Gmail, WhatsApp, files
- **MCP Servers** to execute external actions
- **Human-in-the-Loop** approval workflow

### Key Features

✅ **Local-first architecture** - All data stays in your Obsidian vault  
✅ **Autonomous monitoring** - Watchers detect emails, messages, files needing action  
✅ **File-based workflow** - `/Needs_Action/` → `/Plans/` → `/Pending_Approval/` → `/Done/`  
✅ **Human-in-the-Loop** - Sensitive actions require approval  
✅ **Ralph Wiggum Loop** - Persistence pattern for multi-step tasks  
✅ **MCP Server Framework** - Extensible actions (email, payments, social media)  
✅ **Monday Morning CEO Briefing** - Weekly business audit with insights  

---

## 🏗️ Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                    PERSONAL AI EMPLOYEE                     │
└─────────────────────────────────────────────────────────────┘

┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐
│  Gmail Watcher  │  │ WhatsApp Watcher│  │  File Watcher   │
│    (Python)     │  │   (Playwright)  │  │    (Python)     │
└────────┬────────┘  └────────┬────────┘  └────────┬────────┘
         │                    │                    │
         ▼                    ▼                    ▼
┌─────────────────────────────────────────────────────────────┐
│                  OBSIDIAN VAULT (Local)                     │
│  /Needs_Action/  /Plans/  /Done/  /Pending_Approval/        │
│  Dashboard.md  Company_Handbook.md  Business_Goals.md       │
└────────────────────────┬────────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────────┐
│                     CLAUDE CODE                             │
│         Read → Think → Plan → Write → Approve               │
└────────────────────────┬────────────────────────────────────┘
                         │
              ┌──────────┴──────────┐
              ▼                     ▼
┌─────────────────────┐   ┌─────────────────────┐
│  Human-in-the-Loop  │   │    MCP Servers      │
│  Review & Approve   │   │  Email, Payment,    │
└─────────────────────┘   │     Social Media    │
                          └─────────────────────┘
```

---

## 🚀 Quick Start

### Prerequisites

- **Python 3.13+** - [Download](https://www.python.org/downloads/)
- **Node.js v24+** - [Download](https://nodejs.org/)
- **Claude Code** - `npm install -g @anthropic/claude-code`
- **Obsidian** - [Download](https://obsidian.md/download)

### 1. Install Dependencies

```bash
cd "D:\new python\Hackathone 0\G Personal AI"
pip install -r requirements.txt
```

### 2. Open Vault in Obsidian

Open the `AI_Employee_Vault` folder in Obsidian:
- File → Open Vault → Add folder → Select `AI_Employee_Vault`

### 3. Test the System (Dev Mode)

```bash
# Run Gmail Watcher (demo mode)
python scripts/gmail_watcher.py --dev-mode --once

# Run Orchestrator (dev mode)
python scripts/orchestrator.py --dev-mode --once
```

### 4. Configure Claude Code MCP

The `mcp.json` file is already configured. Claude Code will automatically load MCP servers.

---

## 📦 Installation

### Full Setup

#### 1. Python Environment

```bash
# Create virtual environment (optional but recommended)
python -m venv venv
venv\Scripts\activate  # Windows
# source venv/bin/activate  # Mac/Linux

# Install dependencies
pip install -r requirements.txt
```

#### 2. Gmail API Setup (Optional - for real Gmail integration)

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project
3. Enable Gmail API
4. Create OAuth 2.0 credentials
5. Download `credentials.json` to project root
6. Run watcher once to generate token:
   ```bash
   python scripts/gmail_watcher.py
   ```

#### 3. Environment Variables

Create a `.env` file:

```bash
# .env
VAULT_PATH=D:/new python/Hackathone 0/G Personal AI/AI_Employee_Vault
DRY_RUN=true
DEV_MODE=false

# Gmail (optional)
GMAIL_CLIENT_ID=your_client_id
GMAIL_CLIENT_SECRET=your_client_secret
GMAIL_TOKEN_PATH=./token.json
```

---

## 💻 Usage

### Running Watchers

```bash
# Gmail Watcher
python scripts/gmail_watcher.py --dev-mode          # Demo mode
python scripts/gmail_watcher.py --once              # Run once
python scripts/gmail_watcher.py --interval 60       # Continuous (60s)

# File System Watcher (coming soon)
python scripts/filesystem_watcher.py --dev-mode
```

### Running Orchestrator

```bash
# Orchestrator
python scripts/orchestrator.py --dev-mode --once    # Run once
python scripts/orchestrator.py --dev-mode           # Continuous
python scripts/orchestrator.py --interval 30        # Custom interval
```

### Running MCP Servers

```bash
# Email MCP
python mcp-servers/basic_mcp_server.py email stdio

# Payment MCP
python mcp-servers/basic_mcp_server.py payment stdio

# Social Media MCP
python mcp-servers/basic_mcp_server.py social_media stdio
```

### Using Ralph Wiggum Loop

```bash
# Run a persistent task
python .claude/plugins/ralph_wiggum.py "Process all files in Needs_Action" --max-iterations 5

# Or use with Claude Code directly
claude -p "Process action files" --plugin ralph_wiggum
```

### Daily Operations

1. **Morning**: Check `Dashboard.md` in Obsidian for overnight activity
2. **Throughout day**: Watchers automatically process incoming items
3. **Approvals**: Review files in `/Pending_Approval/` and move to `/Approved/` or `/Rejected/`
4. **Weekly**: Review Monday CEO Briefing in `/Briefings/`

---

## 🏆 Tier Progress

### ✅ Bronze Tier (Foundation)

- [x] Obsidian vault with Dashboard.md and Company_Handbook.md
- [x] Gmail Watcher script (dev mode working)
- [x] Claude Code integration ready
- [x] Basic folder structure
- [x] All AI functionality as Agent Skills ready

### 🔄 Silver Tier (Functional Assistant)

- [ ] Multiple Watcher scripts (WhatsApp, LinkedIn)
- [ ] LinkedIn auto-posting
- [ ] Plan.md creation by Claude
- [ ] One working MCP server with real integration
- [ ] Human-in-the-loop approval workflow
- [ ] Basic scheduling via Task Scheduler

### 🎯 Gold Tier (Autonomous Employee)

- [ ] Full cross-domain integration
- [ ] Odoo accounting integration
- [ ] Facebook/Instagram integration
- [ ] Twitter (X) integration
- [ ] Multiple MCP servers
- [ ] Weekly Business Audit with CEO Briefing
- [ ] Error recovery and graceful degradation
- [ ] Comprehensive audit logging
- [ ] Ralph Wiggum loop for autonomous tasks

---

## 📁 Project Structure

```
G Personal AI/
├── AI_Employee_Vault/          # Obsidian vault
│   ├── Dashboard.md            # Main control panel
│   ├── Company_Handbook.md     # Rules & guidelines
│   ├── Business_Goals.md       # Objectives & metrics
│   ├── Inbox/                  # Raw input
│   ├── Needs_Action/           # Items requiring processing
│   ├── In_Progress/            # Items being processed
│   ├── Plans/                  # AI-generated plans
│   ├── Pending_Approval/       # Awaiting human decision
│   ├── Approved/               # Ready for execution
│   ├── Rejected/               # Declined items
│   ├── Done/                   # Completed actions
│   ├── Logs/                   # Audit logs
│   └── Briefings/              # Daily/weekly briefings
│
├── scripts/                    # Python scripts
│   ├── gmail_watcher.py        # Gmail monitoring
│   └── orchestrator.py         # Master process
│
├── mcp-servers/                # MCP servers
│   └── basic_mcp_server.py     # Email, Payment, Social
│
├── .claude/
│   └── plugins/
│       └── ralph_wiggum.py     # Persistence loop
│
├── mcp.json                    # MCP configuration
├── requirements.txt            # Python dependencies
└── README.md                   # This file
```

---

## ⚙️ Configuration

### MCP Configuration (mcp.json)

Edit `mcp.json` to configure MCP servers:

```json
{
  "mcpServers": {
    "email": {
      "command": "python",
      "args": ["path/to/basic_mcp_server.py", "email", "stdio"],
      "env": {
        "DRY_RUN": "false"  // Set to false for real emails
      }
    }
  }
}
```

### Company Handbook

Edit `AI_Employee_Vault/Company_Handbook.md` to customize:
- Decision-making rules
- Approval thresholds
- Auto-approve conditions
- Security policies

### Business Goals

Edit `AI_Employee_Vault/Business_Goals.md` to set:
- Revenue targets
- Key metrics
- Active projects
- Subscription tracking

---

## 🔒 Security

### Credential Management

⚠️ **NEVER** commit credentials to version control!

```bash
# .env file (add to .gitignore)
GMAIL_CLIENT_ID=your_id
GMAIL_CLIENT_SECRET=your_secret
BANK_API_TOKEN=your_token
```

### Dry Run Mode

Always test in dry run mode first:

```bash
# Set in .env or command line
DRY_RUN=true
```

### Approval Workflow

Sensitive actions always require approval:
- Payments > $50 or to new recipients
- Emails to new contacts
- Social media posts (except scheduled)
- File deletions

---

## 🐛 Troubleshooting

### Claude Code not found

```bash
npm install -g @anthropic/claude-code
```

### Gmail API errors

1. Check credentials.json exists
2. Enable Gmail API in Google Cloud Console
3. Delete token.json and re-authenticate

### Watcher not creating files

1. Check `--dev-mode` flag for demo data
2. Verify VAULT_PATH environment variable
3. Check logs in `AI_Employee_Vault/Logs/`

### MCP servers not connecting

1. Verify Python path in mcp.json
2. Check server process is running
3. Review MCP server logs

---

## 📚 Resources

- [Hackathon Document](../S%20Personal%20AI/Personal%20AI%20Employee%20Hackathon%200_%20Building%20Autonomous%20FTEs%20in%202026.md)
- [Claude Code Docs](https://agentfactory.panaversity.org/docs/AI-Tool-Landscape/claude-code-features-and-workflows)
- [MCP Specification](https://modelcontextprotocol.io/)
- [Obsidian Help](https://help.obsidian.md/)

---

## 📅 Research Meetings

**Every Wednesday at 10:00 PM PKT**

- **Zoom:** [Join Meeting](https://us06web.zoom.us/j/87188707642?pwd=a9XloCsinvn1JzICbPc2YGUvWTbOTr.1)
- **Meeting ID:** 871 8870 7642
- **Passcode:** 744832
- **YouTube:** [@panaversity](https://www.youtube.com/@panaversity)

---

## 📝 License

This is a hackathon project for educational purposes.

---

*Built for the Personal AI Employee Hackathon 0 | v0.1.0 | 2026*
