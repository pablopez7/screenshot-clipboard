#!/bin/bash

# Screenshot Clipboard - Uninstallation Script

set -e

echo "🗑️  Screenshot Clipboard Uninstaller"
echo "===================================="
echo ""

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Unload the LaunchAgent
echo "⏹️  Stopping service..."
launchctl unload "$HOME/Library/LaunchAgents/com.user.screenshot-clipboard.plist" 2>/dev/null || true
echo -e "${GREEN}✅ Service stopped${NC}"

# Remove files
echo ""
echo "🗑️  Removing files..."

if [ -f "$HOME/Library/LaunchAgents/com.user.screenshot-clipboard.plist" ]; then
    rm "$HOME/Library/LaunchAgents/com.user.screenshot-clipboard.plist"
    echo -e "${GREEN}✅ Removed LaunchAgent${NC}"
fi

if [ -f "$HOME/.local/bin/screenshot-to-clipboard.sh" ]; then
    rm "$HOME/.local/bin/screenshot-to-clipboard.sh"
    echo -e "${GREEN}✅ Removed monitoring script${NC}"
fi

# Clean up logs
if [ -f "/tmp/screenshot-clipboard.log" ]; then
    rm "/tmp/screenshot-clipboard.log"
fi

if [ -f "/tmp/screenshot-clipboard.error.log" ]; then
    rm "/tmp/screenshot-clipboard.error.log"
fi

echo ""
echo -e "${YELLOW}ℹ️  Note: Screenshots folder ~/Pictures/Capturas/ was NOT removed${NC}"
echo "   You can manually delete it if you want"
echo ""
echo -e "${YELLOW}ℹ️  Note: Screenshot location is still set to ~/Pictures/Capturas/${NC}"
echo "   To reset to Desktop, run:"
echo "   defaults write com.apple.screencapture location ~/Desktop"
echo "   killall SystemUIServer"
echo ""
echo -e "${GREEN}✅ Uninstallation complete!${NC}"
echo ""
