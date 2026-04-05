#!/bin/bash

# ============================================
# AI Resume Builder — One-Click Local Setup
# ============================================

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo ""
echo "============================================"
echo "  AI Resume Builder — Local Setup"
echo "  n8n + Anthropic AI + LaTeX"
echo "============================================"
echo ""

# --- Step 1: Check Docker ---
echo -e "${YELLOW}[1/4] Checking Docker...${NC}"
if ! command -v docker &> /dev/null; then
    echo -e "${RED}Docker is not installed.${NC}"
    echo "Install Docker: https://docs.docker.com/get-docker/"
    exit 1
fi

if ! docker info &> /dev/null 2>&1; then
    echo -e "${RED}Docker is not running. Please start Docker.${NC}"
    exit 1
fi

echo -e "${GREEN}  Docker is ready.${NC}"

# --- Step 2: Check Docker Compose ---
echo -e "${YELLOW}[2/4] Checking Docker Compose...${NC}"
if docker compose version &> /dev/null 2>&1; then
    COMPOSE_CMD="docker compose"
elif command -v docker-compose &> /dev/null; then
    COMPOSE_CMD="docker-compose"
else
    echo -e "${RED}Docker Compose is not installed.${NC}"
    echo "Install it: https://docs.docker.com/compose/install/"
    exit 1
fi
echo -e "${GREEN}  Docker Compose is ready.${NC}"

# --- Step 3: Get Anthropic API Key ---
echo -e "${YELLOW}[3/4] Anthropic API Key setup...${NC}"
echo ""
echo "  You need an Anthropic API key for the AI features."
echo "  Get one free at: https://console.anthropic.com/"
echo ""
read -p "  Enter your Anthropic API key (or press Enter to skip): " API_KEY

if [ -n "$API_KEY" ]; then
    echo -e "${GREEN}  API key saved. You'll add it in n8n's credential settings.${NC}"
else
    echo -e "${YELLOW}  Skipped. You can add it later in n8n > Credentials > Anthropic.${NC}"
fi

# --- Step 4: Start n8n ---
echo ""
echo -e "${YELLOW}[4/4] Starting n8n with Docker Compose...${NC}"
$COMPOSE_CMD up -d

echo ""
echo -e "${GREEN}============================================${NC}"
echo -e "${GREEN}  n8n is running!${NC}"
echo -e "${GREEN}============================================${NC}"
echo ""
echo "  Open n8n:  http://localhost:5678"
echo ""
echo "  Next steps:"
echo "  1. Open http://localhost:5678 in your browser"
echo "  2. Create an account (first time only)"
echo "  3. Go to Workflows > Import from File"
echo "  4. Upload: n8n-workflow.json"
echo "  5. Go to Credentials > New > Anthropic"
if [ -n "$API_KEY" ]; then
    echo "  6. Paste your API key: ${API_KEY:0:10}..."
else
    echo "  6. Paste your Anthropic API key"
fi
echo "  7. Open both AI nodes and select the credential"
echo "  8. Click 'Activate' on the workflow"
echo "  9. Use the form URL to generate resumes!"
echo ""
echo "  To stop:   $COMPOSE_CMD down"
echo "  To restart: $COMPOSE_CMD up -d"
echo ""
