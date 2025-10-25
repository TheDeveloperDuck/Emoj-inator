#!/bin/bash
# Visual emoji picker with thumbnail list

EMOJI_DIR="$HOME/.custom-emojis"
THUMB_DIR="$HOME/.cache/emoji-thumbnails"
THUMB_SIZE=128  # Increased to 128

# Create thumbnail directory
mkdir -p "$THUMB_DIR"

# Generate thumbnails if they don't exist
for emoji in "$EMOJI_DIR"/*.png; do
    if [ -f "$emoji" ]; then
        filename=$(basename "$emoji")
        thumb="$THUMB_DIR/$filename"
        
        if [ ! -f "$thumb" ]; then
            convert "$emoji" -resize ${THUMB_SIZE}x${THUMB_SIZE} "$thumb" 2>/dev/null
        fi
    fi
done

# Create the picker using thumbnails
SELECTED=$(find "$EMOJI_DIR" -name "*.png" | sort | while read original; do
    filename=$(basename "$original")
    thumb="$THUMB_DIR/$filename"
    name=$(echo "$filename" | sed 's/^[0-9]*[-_]//; s/\.png$//; s/_/ /g')
    echo "$thumb"
    echo "$name"
    echo "$original"
done | yad --list \
    --title="Emoji Picker" \
    --width=450 \
    --height=800 \
    --column="Preview:IMG" \
    --column="Name:TEXT" \
    --column="Path:HD" \
    --print-column=3 \
    --search-column=2 \
    --image-on-top \
    --no-headers \
    --hide-column=3)

# Extract the selected emoji path
if [ -n "$SELECTED" ]; then
    EMOJI_FILE=$(echo "$SELECTED" | cut -d'|' -f1)
    
    if [ -f "$EMOJI_FILE" ]; then
        # Copy image to clipboard
        xclip -selection clipboard -t image/png -i "$EMOJI_FILE"
        
        # Show notification
        EMOJI_NAME=$(basename "$EMOJI_FILE" .png | sed 's/^[0-9]*[-_]//; s/_/ /g')
        notify-send "Emoji Copied!" "📋 $EMOJI_NAME" -t 2000
    fi
fi
