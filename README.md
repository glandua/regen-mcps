# Regen Network MCPs

Centralized configuration for Regen Network Model Context Protocol (MCP) servers used with Claude Code.

## MCP Servers (Git Submodules)

This project uses git submodules to track specific versions of each MCP server:

1. **regen** - Core Regen Ledger blockchain data access
   - Repo: https://github.com/regen-network/mcp.git
   - Path: `mcps/mcp/`

2. **regen-koi** - KOI knowledge graph & vector search
   - Repo: https://github.com/gaiaaiagent/regen-koi-mcp.git
   - Path: `mcps/regen-koi-mcp/`

3. **regen-network** - Regen Network blockchain queries (Python)
   - Repo: https://github.com/gaiaaiagent/regen-python-mcp.git
   - Path: `mcps/regen-python-mcp/`

## Setup

### Initial Clone
```bash
git clone <your-repo-url> regen-mcps
cd regen-mcps
git submodule update --init --recursive
```

### Update All MCPs
```bash
./update-mcps.sh
```

This script:
- Pulls latest code for all 3 MCP servers
- Rebuilds Node.js servers (mcp, regen-koi-mcp)
- Syncs Python dependencies (regen-python-mcp)

## Configuration

- `.mcp.json` - MCP server configuration for Claude Code
- `.claude/settings.json` - Claude Code settings

## Usage with Claude Code

After updating MCPs, restart Claude Code to load the new versions:

```bash
claude
```

All three MCP servers will be available with their latest features and bug fixes.

## File Structure

```
regen-mcps/
├── .claude/              # Claude Code configuration
├── .mcp.json            # MCP server configuration
├── .gitmodules          # Git submodule tracking
├── mcps/                # MCP server implementations (submodules)
│   ├── mcp/            # regen server
│   ├── regen-koi-mcp/  # regen-koi server
│   └── regen-python-mcp/ # regen-network server
├── update-mcps.sh       # Update script
└── README.md           # This file
```
