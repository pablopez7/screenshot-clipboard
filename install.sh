#!/bin/bash

# Screenshot Clipboard - Installation Script
# Automatically saves screenshots to ~/Pictures/Capturas AND copies them to clipboard

set -e

echo "📸 Screenshot Clipboard Installer"
echo "=================================="
echo ""

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check if Homebrew is installed
if ! command -v brew &> /dev/null; then
    echo -e "${RED}❌ Error: Homebrew is not installed${NC}"
    echo "Please install Homebrew first: https://brew.sh"
    exit 1
fi

# Check and install fswatch if needed
echo "🔍 Checking for fswatch..."
if ! command -v fswatch &> /dev/null; then
    echo -e "${YELLOW}⚙️  Installing fswatch...${NC}"
    brew install fswatch
    echo -e "${GREEN}✅ fswatch installed${NC}"
else
    echo -e "${GREEN}✅ fswatch already installed${NC}"
fi

# Create directories
echo ""
echo "📁 Creating directories..."
mkdir -p "$HOME/.local/bin"
mkdir -p "$HOME/Pictures/Capturas"
mkdir -p "$HOME/Library/LaunchAgents"

# Copy the monitoring script
echo "📋 Installing monitoring script..."
cp screenshot-monitor.sh "$HOME/.local/bin/screenshot-to-clipboard.sh"
chmod +x "$HOME/.local/bin/screenshot-to-clipboard.sh"

# Create LaunchAgent plist
echo "⚙️  Creating LaunchAgent..."
cat > "$HOME/Library/LaunchAgents/com.user.screenshot-clipboard.plist" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.user.screenshot-clipboard</string>
    <key>ProgramArguments</key>
    <array>
        <string>$HOME/.local/bin/screenshot-to-clipboard.sh</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
    <key>KeepAlive</key>
    <true/>
    <key>StandardOutPath</key>
    <string>/tmp/screenshot-clipboard.log</string>
    <key>StandardErrorPath</key>
    <string>/tmp/screenshot-clipboard.error.log</string>
</dict>
</plist>
EOF

# Configure macOS to save screenshots to the Capturas folder
echo "🖼️  Configuring screenshot location..."
defaults write com.apple.screencapture location "$HOME/Pictures/Capturas"
killall SystemUIServer 2>/dev/null || true

# Load the LaunchAgent
echo "🚀 Starting service..."
launchctl unload "$HOME/Library/LaunchAgents/com.user.screenshot-clipboard.plist" 2>/dev/null || true
launchctl load "$HOME/Library/LaunchAgents/com.user.screenshot-clipboard.plist"

echo ""
echo -e "${GREEN}✅ Installation complete!${NC}"
echo ""
echo "📸 How to use:"
echo "  • Press Cmd+Shift+4 to take a screenshot"
echo "  • Screenshot will be saved to ~/Pictures/Capturas/"
echo "  • Screenshot will automatically be copied to clipboard"
echo "  • Paste with Cmd+V anywhere you need it"
echo ""
echo "📂 Screenshots location: ~/Pictures/Capturas/"
echo ""
echo "ℹ️  To uninstall, run: ./uninstall.sh"
echo ""
