#!/bin/bash
# OpenClaw Setup Script
# This script helps complete OpenClaw configuration

set -e

echo "============================================"
echo "OpenClaw Configuration Script"
echo "============================================"
echo ""

# Check if OpenClaw is installed
if ! command -v openclaw &> /dev/null; then
    echo "Installing OpenClaw..."
    npm install -g openclaw@latest
fi

# Check current status
echo "Current OpenClaw Status:"
openclaw status 2>&1 | head -30

echo ""
echo "============================================"
echo "CONFIGURATION REQUIRED"
echo "============================================"
echo ""

# Check for Anthropic API key
if [ -z "$ANTHROPIC_API_KEY" ]; then
    echo "! ANTHROPIC_API_KEY not found in environment"
    echo ""
    echo "To set up Anthropic authentication, run ONE of:"
    echo "  1. Set environment variable:"
    echo "     export ANTHROPIC_API_KEY='sk-ant-api03-YOUR-KEY-HERE'"
    echo ""
    echo "  2. Use the interactive setup:"
    echo "     openclaw configure --section model"
    echo ""
    echo "  3. Use Claude Code token sync (if you have Claude Code installed):"
    echo "     openclaw models auth setup-token"
    echo ""
else
    echo "ANTHROPIC_API_KEY found in environment"
fi

echo ""
echo "============================================"
echo "SLACK CHANNEL SETUP"
echo "============================================"
echo ""
echo "To connect OpenClaw to Slack, you need:"
echo "  - Bot Token (xoxb-...)"
echo "  - App Token (xapp-...)"
echo ""
echo "Run: openclaw channels add --channel slack --bot-token 'xoxb-...' --app-token 'xapp-...'"
echo ""
echo "Or use the interactive setup:"
echo "  openclaw configure --section channels"
echo ""

echo "============================================"
echo "STARTING GATEWAY"
echo "============================================"
echo ""
echo "The gateway is the background service that handles messages."
echo ""
echo "To start the gateway in foreground (for testing):"
echo "  openclaw gateway --port 18789 --verbose"
echo ""
echo "To check gateway status:"
echo "  openclaw gateway probe"
echo ""
echo "For production, set up as a system service or use:"
echo "  openclaw onboard --install-daemon"
echo ""

echo "============================================"
echo "QUICK VERIFICATION"
echo "============================================"
openclaw doctor 2>&1 | tail -30
