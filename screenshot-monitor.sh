#!/bin/bash

# Screenshot Monitor - Automatically copy screenshots to clipboard
# Monitors the Screenshots folder and copies each new image to clipboard

SCREENSHOTS_DIR="$HOME/Pictures/Capturas"

# Create directory if it doesn't exist
mkdir -p "$SCREENSHOTS_DIR"

# Monitor the screenshots folder
/usr/local/bin/fswatch -0 -e ".*" -i "\\.png$" -i "\\.jpg$" "$SCREENSHOTS_DIR" | while read -d "" file
do
    # Wait a moment to ensure the file is completely written
    sleep 0.2

    # Verify that the file exists and is an image
    if [[ -f "$file" ]] && [[ "$file" =~ \.(png|jpg|jpeg)$ ]]; then
        # Copy the image to clipboard using Python
        /usr/bin/python3 - "$file" <<'PYTHON'
import sys
import subprocess
import os

file_path = sys.argv[1]
if os.path.exists(file_path):
    # Use osascript to copy the image
    applescript = f'''
    set theFile to POSIX file "{file_path}"
    set theImage to read theFile as «class PNGf»
    set the clipboard to theImage
    '''
    subprocess.run(['osascript', '-e', applescript], capture_output=True)
PYTHON

        # Show notification (optional)
        # osascript -e "display notification \"Screenshot copied to clipboard\" with title \"Screenshot Monitor\""
    fi
done
