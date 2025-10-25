# Emoj-inator

**The Doofenshmirtz of emoji pickers** - A Linux-based custom emoji keyboard that lets you quickly insert custom emojis anywhere with a simple keyboard shortcut.

## Dependencies

Before installing, you need to install the required packages:

```bash
sudo apt install yad xclip imagemagick curl file libnotify-bin
```

**Package descriptions:**
- **yad** - GUI dialog interface for the emoji picker window
- **xclip** - Clipboard management for copying emojis
- **imagemagick** - Thumbnail generation (converts emojis to uniform 128x128 size)
- **curl** - File downloads
- **file** - File validation
- **libnotify-bin** - Desktop notifications when emoji is copied

## Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/TheDeveloperDuck/Emoj-inator.git
   cd Emoj-inator
   ```

2. **Make the install script executable:**
   ```bash
   chmod +x install.sh
   ```

3. **Run the installer:**
   ```bash
   ./install.sh
   ```

4. **Make the emoji picker script executable:**
   ```bash
   chmod +x ~/emoji-picker-visual.sh
   ```

5. **Set up keyboard shortcut:**
   - Open **System Settings** → **Keyboard** → **Shortcuts**
   - Click **Custom Shortcuts** → **Add custom shortcut**
   - Name: `Emoji Picker`
   - Command: `/home/yourusername/emoji-picker-visual.sh`
   - Keyboard shortcut: Press **Super + .** (Windows key + period)

6. **Restart System:**
   - Restart System to apply changes.

## Files and Structure

```
emoj-inator/
├── .custom-emojis/          # Directory containing 115 custom emoji images
├── emoji-picker-visual.sh   # Main emoji picker script (requires chmod +x)
├── install.sh               # Installation script (requires chmod +x)
└── README.md                # This file
```

**File Descriptions:**

- **`.custom-emojis/`** - Contains all custom emoji PNG files (115 total). These are copied to `~/.custom-emojis/` during installation.

- **`emoji-picker-visual.sh`** - The main emoji picker application. Creates a visual interface using YAD with searchable emoji thumbnails. Copies selected emoji to clipboard.
  - **Permissions required:** `chmod +x emoji-picker-visual.sh`

- **`install.sh`** - Installation script that copies `.custom-emojis/` to `~/.custom-emojis/` and `emoji-picker-visual.sh` to `~/emoji-picker-visual.sh` in your home directory.
  - **Permissions required:** `chmod +x install.sh`

## Usage

1. Press **Super + .** (or your configured keyboard shortcut)
2. The emoji picker window appears
3. Type to search for emojis by name or number
4. Click on an emoji to copy it to clipboard
5. Paste anywhere with **Ctrl + V**

## How It Works

1. **Thumbnail Generation:** On first run, ImageMagick creates 128x128 thumbnails of all emojis and caches them in `~/.cache/emoji-thumbnails/` for fast subsequent loads.

2. **Visual Interface:** YAD displays the thumbnails in a scrollable list with search functionality.

3. **Selection & Copy:** When you click an emoji, xclip copies the full-resolution image to your clipboard.

4. **Notification:** A desktop notification confirms which emoji was copied.

## Adding Your Own Emojis

To add more custom emojis:

1. Add PNG files to `~/.custom-emojis/`
2. Emojis will automatically appear in the picker on next launch
3. Thumbnails are generated automatically

**Naming convention:** `[number]_[name].png` (e.g., `1234_happy.png`)

## Troubleshooting

**Emoji picker doesn't open:**
- Check if the script is executable: `ls -l ~/emoji-picker-visual.sh`
- Make it executable: `chmod +x ~/emoji-picker-visual.sh`

**No emojis showing:**
- Verify emoji directory exists: `ls ~/.custom-emojis/`
- Re-run installation: `./install.sh`

**Keyboard shortcut not working:**
- Check if the command path is correct in keyboard settings
- Try logging out and back in

**Images not copying:**
- Ensure xclip is installed: `which xclip`
- Test manually: `~/emoji-picker-visual.sh`

## Uninstallation

To remove Emoj-inator:

```bash
rm -rf ~/.custom-emojis
rm -rf ~/.cache/emoji-thumbnails
rm ~/emoji-picker-visual.sh
```

Then remove the keyboard shortcut from System Settings.

## Credits

Custom emojis sourced from user on [emoji.gg](https://emoji.gg).
User [Isaiah] (https://emoji.gg/user/425798021331025922).
