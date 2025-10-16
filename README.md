# Screenshot Clipboard for macOS

Automatically save screenshots to a custom folder **AND** copy them to your clipboard simultaneously.

## Features

- **Dual Action**: Screenshots are both saved to disk and copied to clipboard with a single keystroke
- **Custom Location**: All screenshots saved to `~/Pictures/Capturas/` (customizable)
- **Lightweight**: Uses minimal system resources (~3MB RAM, 0% CPU when idle)
- **Automatic**: Runs in the background, starts on login
- **Native macOS**: Uses system frameworks (fswatch, osascript, Python 3)

## How It Works

When you press `Cmd+Shift+4` to take a screenshot:
1. Screenshot is saved to `~/Pictures/Capturas/`
2. Screenshot is **automatically** copied to clipboard
3. Paste anywhere with `Cmd+V`

## Requirements

- macOS 10.14 or later
- Homebrew
- Python 3 (pre-installed on macOS)

## Installation

```bash
git clone https://github.com/YOUR_USERNAME/screenshot-clipboard.git
cd screenshot-clipboard
./install.sh
```

The installer will:
- Install `fswatch` if needed
- Configure screenshot save location
- Set up background monitoring service
- Start the service automatically

## Usage

Just take screenshots normally:
- `Cmd+Shift+4` - Select area (saves + copies to clipboard)
- `Cmd+Shift+4` then `Space` - Capture window (saves + copies to clipboard)
- `Cmd+Shift+3` - Full screen (saves + copies to clipboard)

All screenshots will be automatically copied to your clipboard!

## Configuration

### Change Screenshot Location

Edit the `SCREENSHOTS_DIR` variable in `~/.local/bin/screenshot-to-clipboard.sh`:

```bash
SCREENSHOTS_DIR="$HOME/Pictures/MyScreenshots"
```

Then restart the service:
```bash
launchctl unload ~/Library/LaunchAgents/com.user.screenshot-clipboard.plist
launchctl load ~/Library/LaunchAgents/com.user.screenshot-clipboard.plist
```

### Enable Notifications

Uncomment the notification line in the script to see a notification when screenshots are copied.

## Troubleshooting

### Check if service is running
```bash
launchctl list | grep screenshot-clipboard
```

### View logs
```bash
tail -f /tmp/screenshot-clipboard.log
tail -f /tmp/screenshot-clipboard.error.log
```

### Restart service
```bash
launchctl unload ~/Library/LaunchAgents/com.user.screenshot-clipboard.plist
launchctl load ~/Library/LaunchAgents/com.user.screenshot-clipboard.plist
```

### Manually test the script
```bash
~/.local/bin/screenshot-to-clipboard.sh
```

## Uninstall

```bash
cd screenshot-clipboard
./uninstall.sh
```

To reset screenshot location to Desktop:
```bash
defaults write com.apple.screencapture location ~/Desktop
killall SystemUIServer
```

## Performance

The service is extremely lightweight:
- **Memory**: ~3MB RAM total
- **CPU**: 0% when idle (event-based monitoring)
- **Disk**: Minimal (only active during screenshot creation)

## Technical Details

- Uses `fswatch` to monitor file system events (not polling)
- Leverages macOS's native FSEvents API
- Python 3 + osascript for clipboard operations
- LaunchAgent ensures automatic startup

## Contributing

Pull requests are welcome! For major changes, please open an issue first to discuss what you would like to change.

## License

MIT License - See LICENSE file for details

## Author

Created with ❤️ for macOS users who want their screenshots both saved and ready to paste.

## Acknowledgments

- [fswatch](https://github.com/emcrisostomo/fswatch) - Cross-platform file change monitor
