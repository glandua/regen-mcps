#!/bin/bash
set -e

GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

cd ~/regen-mcps

echo -e "${BLUE}=== Updating Regen Network MCPs ===${NC}\n"

# Update existing repos
echo -e "${BLUE}Updating repositories...${NC}"
for mcp in mcps/mcp mcps/regen-koi-mcp mcps/regen-python-mcp; do
    if [ -d "$mcp" ]; then
        echo -e "${GREEN}Updating $mcp...${NC}"
        (cd "$mcp" && git pull)
    fi
done

# Rebuild Node.js MCPs
echo -e "\n${BLUE}Rebuilding Node.js servers...${NC}"
for mcp in mcps/mcp mcps/regen-koi-mcp; do
    echo -e "${GREEN}Building $mcp...${NC}"
    (cd "$mcp" && npm install && npm run build)
done

# Sync Python MCP
echo -e "\n${BLUE}Syncing Python dependencies...${NC}"
(cd mcps/regen-python-mcp && uv sync)

echo -e "\n${GREEN}✓ All MCPs updated and rebuilt${NC}"
echo -e "${BLUE}Test with: claude${NC}"
