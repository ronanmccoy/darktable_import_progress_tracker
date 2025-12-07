# Configuring Import Progress Tracker - Visual Guide

## How to Access Preferences

### Step 1: Open Preferences
1. Launch Darktable
2. Click on **Edit** in the menu bar (or **darktable** on macOS)
3. Select **Preferences** (or press `Ctrl+,` on Linux/Windows, `Cmd+,` on macOS)

### Step 2: Navigate to Lua Options
1. In the Preferences window, look for tabs at the top
2. Click on the **Lua Options** tab
3. Scroll down to find **Import Progress Tracker** settings

### Step 3: Configure Display Mode

You'll see two settings:

#### 1. Import Progress Display Mode
```
┌─────────────────────────────────────────────┐
│ Import Progress Display Mode                │
│ ┌─────────────────────────────────────────┐ │
│ │ Background                            ▼ │ │
│ └─────────────────────────────────────────┘ │
└─────────────────────────────────────────────┘
```

**Options:**
- **Background**: Progress bar in bottom-left corner (default)
- **Modal**: Overlay messages in center of screen

#### 2. Modal Update Frequency
```
┌─────────────────────────────────────────────┐
│ Modal Update Frequency                      │
│ ┌─────────────────────────────────────────┐ │
│ │ every_10                              ▼ │ │
│ └─────────────────────────────────────────┘ │
└─────────────────────────────────────────────┘
```

**Options:**
- **every_1**: Update after each file (frequent, can be distracting)
- **every_5**: Update every 5 files
- **every_10**: Update every 10 files (default, recommended)
- **every_25**: Update every 25 files (for large imports)

*Note: This setting only applies when using Modal display mode*

### Step 4: Apply Changes
1. Close the Preferences window
2. Your settings are saved automatically
3. Changes take effect on the next import

## Display Mode Comparison

### Background Mode (Default)
```
┌─────────────────────────────────────────────────────────┐
│  Main Darktable Window                                  │
│                                                          │
│                 [Your Photos Here]                       │
│                                                          │
│                                                          │
│  ┌────────────────────────────────────────────────┐     │
│  │ 🔄 Importing: 45/100 files   [██████░░░░] 45% [✖]│   │  ← Progress Bar
│  └────────────────────────────────────────────────┘     │
└─────────────────────────────────────────────────────────┘
```

**Features:**
- ✓ Unobtrusive progress in corner
- ✓ Cancel button available
- ✓ Percentage bar
- ✓ Can work while importing

### Modal Mode
```
┌─────────────────────────────────────────────────────────┐
│  Main Darktable Window                                  │
│                                                          │
│           ╔════════════════════════════════╗            │
│           ║  Importing: 45/100 files (45%) ║            │  ← Center Overlay
│           ╚════════════════════════════════╝            │
│                                                          │
│                                                          │
│                                                          │
└─────────────────────────────────────────────────────────┘
```

**Features:**
- ✓ Large, prominent messages
- ✓ Easy to read from distance
- ✓ Updates at configurable intervals
- ✗ No cancel button
- ✗ Messages fade after a few seconds

## Which Mode Should You Use?

### Choose Background Mode If:
- ✓ You multitask during imports
- ✓ You want to cancel imports occasionally
- ✓ You prefer subtle notifications
- ✓ You're importing frequently throughout the day

### Choose Modal Mode If:
- ✓ You specifically wait for imports to complete
- ✓ You want highly visible progress
- ✓ You need large text (accessibility)
- ✓ You're importing large batches and want to monitor at a glance

## Tips & Tricks

### For Large Imports (1000+ files)
1. Use **Modal Mode** with **every_25** update frequency
2. This prevents notification spam while keeping you informed

### For Quick Imports (< 50 files)
1. Use **Background Mode** for subtle tracking
2. Or use **Modal Mode** with **every_5** for detailed progress

### For Monitoring from Across the Room
1. Use **Modal Mode** - messages are large and centered
2. Set to **every_10** for good update balance

### Testing Your Settings
1. Import a small batch (10-20 photos)
2. Observe the behavior
3. Adjust settings if needed
4. Settings change immediately for next import

## Troubleshooting Preferences

### Can't Find Lua Options Tab?
- Make sure the plugin is installed correctly
- Check that `luarc` has the require statement
- Restart Darktable after installation

### Changes Not Taking Effect?
- Close and reopen preferences window
- Settings are saved automatically
- New settings apply to next import (not current one)

### Preference Shows Wrong Default?
- First time opening preferences, it shows built-in defaults
- After first import, it will show your selected preference
- You can change it anytime

## Advanced: Preference Files

Preferences are stored in Darktable's database:
- **Linux**: `~/.config/darktable/data.db`
- **Windows**: `%LOCALAPPDATA%\darktable\data.db`
- **macOS**: `~/Library/Application Support/darktable/data.db`

The preferences use these keys:
- `import_progress_tracker.display_mode`
- `import_progress_tracker.modal_update_frequency`

You generally don't need to edit these directly - use the GUI preferences instead!
