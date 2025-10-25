#!/bin/bash
# Install script for Custom Emoji Picker

echo "=========================================="
echo "Custom Emoji Picker - Installation"
echo "=========================================="
echo ""

# Get the directory where the install script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Destination directories
HOME_DIR="$HOME"
EMOJI_DEST="$HOME_DIR/.custom-emojis"
PICKER_DEST="$HOME_DIR/emoji-picker-visual.sh"

echo "Installing from: $SCRIPT_DIR"
echo "Installing to: $HOME_DIR"
echo ""

# Check if .custom-emojis directory exists in script directory
if [ -d "$SCRIPT_DIR/.custom-emojis" ]; then
    echo "📁 Installing emoji directory..."
    
    if [ -d "$EMOJI_DEST" ]; then
        read -p "Emoji directory already exists at ~/.custom-emojis. Overwrite? (y/n) " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            rm -rf "$EMOJI_DEST"
            cp -r "$SCRIPT_DIR/.custom-emojis" "$EMOJI_DEST"
            echo "✓ Emoji directory updated at ~/.custom-emojis"
        else
            echo "⊘ Skipped emoji directory"
        fi
    else
        cp -r "$SCRIPT_DIR/.custom-emojis" "$EMOJI_DEST"
        echo "✓ Emoji directory installed at ~/.custom-emojis"
    fi
else
    echo "⚠ Warning: .custom-emojis directory not found in $SCRIPT_DIR"
fi

# Check if emoji-picker-visual.sh exists in script directory
if [ -f "$SCRIPT_DIR/emoji-picker-visual.sh" ]; then
    echo "📄 Installing emoji picker script..."
    
    if [ -f "$PICKER_DEST" ]; then
        read -p "Picker script already exists at ~/emoji-picker-visual.sh. Overwrite? (y/n) " -n 1 -r
        echo
        if [[ $REPLY =~ ^[Yy]$ ]]; then
            cp "$SCRIPT_DIR/emoji-picker-visual.sh" "$PICKER_DEST"
            chmod +x "$PICKER_DEST"
            echo "✓ Picker script updated at ~/emoji-picker-visual.sh"
        else
            echo "⊘ Skipped picker script"
        fi
    else
        cp "$SCRIPT_DIR/emoji-picker-visual.sh" "$PICKER_DEST"
        chmod +x "$PICKER_DEST"
        echo "✓ Picker script installed at ~/emoji-picker-visual.sh"
    fi
else
    echo "⚠ Warning: emoji-picker-visual.sh not found in $SCRIPT_DIR"
fi

echo ""
echo "=========================================="
echo "Installation Complete!"
echo "=========================================="
echo ""
echo "Emoji directory: $EMOJI_DEST"
echo "Picker script: $PICKER_DEST"
echo ""
echo "Next steps:"
echo "1. Install dependencies: sudo apt install yad xclip imagemagick"
echo "2. Test the picker: ~/emoji-picker-visual.sh"
echo "3. Set up keyboard shortcut (Super+.):"
echo "   System Settings → Keyboard → Shortcuts → Custom Shortcuts"
echo "   Command: $PICKER_DEST"
echo ""
