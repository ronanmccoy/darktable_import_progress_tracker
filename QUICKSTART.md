# Quick Start Guide - Import Progress Tracker

## 5-Minute Installation

### For Linux/macOS Users

1. **Open Terminal and run these commands:**

```bash
# Create the lua directory if it doesn't exist
mkdir -p ~/.config/darktable/lua

# Copy the plugin (adjust the source path to where you downloaded the file)
cp import_progress_tracker.lua ~/.config/darktable/lua/

# Create or append to luarc file
echo 'require "lua/import_progress_tracker"' >> ~/.config/darktable/luarc
```

2. **Restart Darktable**

3. **Test it:**
   - Import some photos
   - Watch the progress bar appear in the bottom-left corner!

### For Windows Users

1. **Find your Darktable config folder:**
   - Press `Win + R`
   - Type: `%LOCALAPPDATA%\darktable`
   - Press Enter

2. **Create a `lua` folder inside if it doesn't exist**

3. **Copy `import_progress_tracker.lua` into the `lua` folder**

4. **Create or edit the `luarc` file** in the darktable folder:
   - Add this line: `require "lua/import_progress_tracker"`

5. **Restart Darktable**

## Verify Installation

After restarting Darktable, you should see:
- Console message: "Import Progress Tracker loaded successfully"
- Or run Darktable with: `darktable -d lua` to see debug output

## First Use

1. Go to Lighttable view
2. Click "import" button
3. Choose "copy & import" or "add to library"
4. Select some images
5. **Watch the magic happen!**
   - Progress bar appears in bottom-left (default)
   - Shows "Importing: X/Y files"
   - Completion message when done

## Configuration (Optional)

Want to change how progress is displayed?

1. Open **Preferences** (Edit → Preferences or Ctrl+,)
2. Go to **Lua Options** tab
3. Find **Import Progress Tracker** settings
4. Choose your display mode:
   - **Background**: Progress bar in corner (default)
   - **Modal**: Center-screen overlay messages
5. If using Modal, adjust update frequency (every 1, 5, 10, or 25 files)

See **PREFERENCES_GUIDE.md** for detailed configuration help!

## Troubleshooting

**Nothing happens?**
- Check the file path is correct
- Verify `luarc` has the require statement
- Run `darktable -d lua` to see error messages

**Need help?**
- See the full README.md for detailed documentation
- Check Darktable Lua API docs: https://docs.darktable.org/lua/

## That's It!

You're now tracking all your imports with real-time progress. Enjoy! 🎉
