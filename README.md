# Darktable Import Progress Tracker Plugin

A Lua plugin for Darktable that tracks and displays the progress of image imports in real-time.

## Features

- **Toggle Display Modes**: Choose between modal overlay or background progress bar
  - **Modal Mode**: Prominent overlay messages appear in the center of the screen
  - **Background Mode**: Progress bar in the background jobs panel (bottom-left)
- **Real-time Progress Bar**: Shows a visual progress indicator during import (background mode)
- **Live Updates**: Displays current progress (e.g., "Importing: 45/100 files")
- **Customizable Update Frequency**: Control how often modal messages appear (modal mode only)
- **Completion Summary**: Shows a detailed message when import finishes with:
  - Total number of files processed
  - Number of files successfully imported
  - Number of files with errors (if any)
- **Cancel Support**: Allows you to cancel an ongoing import operation (background mode)
- **Automatic Tracking**: Works automatically with both "copy & import" and "add to library" operations

## Installation

### Method 1: Manual Installation

1. Locate your Darktable configuration directory:
   - **Linux/macOS**: `~/.config/darktable/`
   - **Windows**: `%LOCALAPPDATA%\darktable\`

2. Copy the `import_progress_tracker.lua` file to a `lua` subdirectory in your config folder:
   ```bash
   # Linux/macOS
   mkdir -p ~/.config/darktable/lua
   cp import_progress_tracker.lua ~/.config/darktable/lua/
   ```

3. Edit or create the `luarc` file in your Darktable configuration directory:
   ```bash
   # Linux/macOS
   nano ~/.config/darktable/luarc
   ```

4. Add this line to the `luarc` file:
   ```lua
   require "lua/import_progress_tracker"
   ```

5. Save the file and restart Darktable

## Configuration

After installation, you can customize the plugin behavior through Darktable's preferences:

1. Open Darktable
2. Go to **Preferences** (Edit → Preferences or Ctrl+,)
3. Navigate to the **Lua Options** tab
4. Look for **Import Progress Tracker** settings:

### Available Settings

**Import Progress Display Mode**
- **Background** (default): Shows progress bar in bottom-left corner with cancel button
- **Modal**: Shows prominent overlay messages in the center of the screen

**Modal Update Frequency** (only applies to Modal mode)
- **Every 1 file**: Updates after each file (can be overwhelming for large imports)
- **Every 5 files**: Updates every 5 files
- **Every 10 files** (default): Updates every 10 files (good balance)
- **Every 25 files**: Updates every 25 files (for very large imports)

### Choosing Your Display Mode

**Use Background Mode when:**
- You want a subtle, non-intrusive progress indicator
- You need to cancel imports mid-process
- You're importing while working on other tasks
- You prefer the progress to be "out of the way"

**Use Modal Mode when:**
- You want prominent, attention-grabbing updates
- You're specifically waiting for the import to complete
- You want large, easy-to-read progress messages
- You prefer center-screen notifications

### Method 2: Using Script Manager (Recommended)

If you have the Darktable script manager installed:

1. Copy `import_progress_tracker.lua` to the lua-scripts directory
2. Open Darktable
3. Go to the script manager module
4. Enable "import_progress_tracker"
5. Restart Darktable

## Usage

The plugin works automatically once installed. No configuration needed!

### How It Works

1. **Start Import**: Click "copy & import" or "add to library" in Darktable
2. **Progress Tracking**: 
   - **Background Mode**: Progress bar appears in the bottom-left corner (background jobs panel)
   - **Modal Mode**: Overlay messages appear in the center of the screen
   - Shows "Importing X/Y files" with percentage
3. **Completion**: 
   - When done, a message appears showing:
     - "Import complete: 100 files processed, 100 successful"
     - Or if there were issues: "Import complete: 100 files processed, 95 successful, 5 errors"

### Example Output

**Background Mode - During Import:**
```
[Progress Bar in bottom-left] Importing: 45/100 files (45%)
```

**Modal Mode - During Import:**
```
Importing: 10/100 files (10%)
Importing: 20/100 files (20%)
Importing: 30/100 files (30%)
...
```

**After Import (Both Modes):**
```
Import complete: 100 files processed, 100 successful
```

**Modal Mode - Completion:**
```
═══════════════════════════════════
Import complete: 100 files processed, 100 successful
═══════════════════════════════════
```

**With Errors:**
```
Import complete: 100 files processed, 95 successful, 5 errors
```

## Testing

To test the plugin:

1. Start Darktable with Lua debugging enabled:
   ```bash
   darktable -d lua
   ```

2. Import some images using either:
   - "copy & import" button
   - "add to library" button

3. Watch the console and background jobs panel for progress updates

## Troubleshooting

### Plugin Not Loading

If you see no messages when starting Darktable:

1. Check that the `luarc` file has the correct `require` statement
2. Verify the file path is correct
3. Check console output for Lua errors:
   ```bash
   darktable -d lua
   ```

### Progress Bar Not Appearing

If using **Background Mode**:
1. Ensure you're using Darktable 3.0 or later
2. Check that the background jobs panel is visible (bottom-left corner)
3. Try switching to Modal mode in preferences to see if that works
4. Look for error messages in the console

### Modal Messages Not Showing

If using **Modal Mode**:
1. Check the update frequency setting - it might be set too high
2. For small imports (< 10 files), you might not see intermediate updates
3. The messages appear as overlays and may fade quickly
4. Try switching to Background mode to see the persistent progress bar

### Messages Not Showing

1. The `dt.print()` messages appear as overlays in the main window
2. They may disappear quickly - check the console for persistent logs
3. Run with `darktable -d lua` for detailed logging

## Compatibility

- **Darktable Version**: 3.0 or later (tested on 3.2+)
- **Operating Systems**: Linux, macOS, Windows
- **Lua API Version**: 7.0.0 or later

## Technical Details

The plugin uses three Darktable Lua events:

1. **pre-import**: Captures the list of files to be imported and creates the progress display (job or modal)
2. **post-import-image**: Tracks each individual image as it's imported and updates the progress
3. **post-import-film**: Triggered when import completes, displays final summary

### Preferences System

The plugin registers two preferences:
- `display_mode`: Enum (modal, background) - Controls display method
- `modal_update_frequency`: Enum (every_1, every_5, every_10, every_25) - Controls modal update intervals

### Code Structure

```lua
- Preferences: User-configurable display mode and update frequency
- State Management: Tracks total files, imported count, errors, and last modal update
- Display Modes:
  - Background: Uses dt.gui.libs.backgroundjobs.create()
  - Modal: Uses dt.print() for overlay messages
- Event Handlers: Three registered events for different import stages
- Error Tracking: Compares expected vs actual import counts
```

## Customization

### Using Preferences (Recommended)

The easiest way to customize behavior:
1. Open Darktable Preferences
2. Go to Lua Options tab
3. Adjust the Import Progress Tracker settings
4. Changes take effect immediately (no restart needed)

### Editing the Code

You can modify the plugin behavior by editing the Lua file:

- **Change progress message format**: Edit the `string.format()` calls
- **Add more detailed logging**: Add `dt.print_log()` statements
- **Modify summary format**: Edit the summary message in the post-import-film handler
- **Adjust modal appearance**: Modify the decoration lines (═══) in modal completion message
- **Add custom update intervals**: Add new options to the modal_update_frequency preference

## Known Limitations

1. Error detection is based on count discrepancies (Darktable doesn't provide specific import error events)
2. **Background mode**: Progress bar appears in the background jobs panel, not as a modal dialog
3. **Modal mode**: Cancel functionality is not available (only in background mode)
4. Very fast imports (< 1 second) may not show progress updates
5. Modal messages may fade before you can read them - they're designed for the overlay system
6. Preference changes for display mode take effect on the next import (not retroactively)

## Contributing

Feel free to modify and improve this plugin. Suggestions:
- Add sound notifications on completion
- Create a persistent log file
- Add import time statistics
- Support for multiple simultaneous imports

## License

GPL-3.0 - Same as Darktable

## Support

For issues or questions:
1. Check Darktable Lua documentation: https://docs.darktable.org/lua/
2. Visit Darktable forums: https://discuss.pixls.us/c/software/darktable
3. Enable debug mode: `darktable -d lua`

## Version History

- **1.1** (2025-11-01): Added display mode toggle
  - New preference for modal vs background display
  - Configurable modal update frequency
  - Enhanced modal mode with decorative completion message
  - Better user control over notification style

- **1.0** (2025-11-01): Initial release
  - Basic import progress tracking
  - Real-time progress bar
  - Completion summary with error counts
  - Cancel support
