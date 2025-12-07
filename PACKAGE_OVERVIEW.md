# Import Progress Tracker - Complete Package

## 📦 Package Contents

This package contains everything you need to install, configure, and use the Import Progress Tracker plugin for Darktable.

### Core Files

#### 1. **import_progress_tracker.lua** ⭐ MAIN FILE
- The actual plugin code
- Install this to `~/.config/darktable/lua/`
- Version: 1.1
- ~230 lines of Lua code

#### 2. **luarc.example**
- Example configuration file
- Shows how to load the plugin
- Copy to `~/.config/darktable/luarc` (remove `.example`)

### Documentation Files

#### 3. **README.md** 📚 FULL DOCUMENTATION
- Complete feature list
- Installation instructions (all platforms)
- Configuration guide
- Usage examples
- Troubleshooting
- Technical details
- ~400 lines

#### 4. **QUICKSTART.md** ⚡ 5-MINUTE SETUP
- Fastest way to install
- Basic usage
- Quick configuration
- ~100 lines

#### 5. **PREFERENCES_GUIDE.md** ⚙️ CONFIGURATION HELP
- Step-by-step preference setup
- Visual guide to settings
- Display mode comparison
- Tips for different workflows
- ~300 lines

#### 6. **DISPLAY_MODES.md** 🎨 VISUAL COMPARISON
- Background vs Modal mode comparison
- ASCII art diagrams
- Feature comparison table
- Decision guide
- Update frequency examples
- ~400 lines

#### 7. **CHANGELOG.md** 📝 VERSION HISTORY
- Full changelog (v1.0 → v1.1)
- Feature breakdown
- Technical notes
- Upgrade guide
- ~350 lines

---

## 🚀 Quick Start

**Just want to use it? Follow these 3 steps:**

1. **Read**: [QUICKSTART.md](QUICKSTART.md)
2. **Install**: Copy the `.lua` file
3. **Use**: Import photos and watch the progress!

**Want to customize?**
- Read: [PREFERENCES_GUIDE.md](PREFERENCES_GUIDE.md)
- Configure in Darktable Preferences → Lua Options

---

## 📖 Documentation Roadmap

### For New Users
1. Start with **QUICKSTART.md** (5 minutes)
2. Install the plugin
3. Try importing some photos
4. If you want to customize, read **PREFERENCES_GUIDE.md**

### For Power Users
1. Read **README.md** for complete documentation
2. Check **DISPLAY_MODES.md** to understand options
3. Review **CHANGELOG.md** for technical details
4. Configure preferences to your workflow

### For Troubleshooting
1. Check **README.md** → Troubleshooting section
2. Review **PREFERENCES_GUIDE.md** for settings help
3. Enable debug mode: `darktable -d lua`

---

## 🎯 Which Display Mode Should I Use?

### Not Sure? Use the Decision Tool

**Answer these questions:**

1. **Do you multitask while importing?**
   - Yes → Background Mode
   - No → Either mode

2. **Do you need to cancel imports?**
   - Yes → Background Mode (only mode with cancel)
   - No → Either mode

3. **Do you prefer subtle or prominent notifications?**
   - Subtle → Background Mode
   - Prominent → Modal Mode

4. **Are you importing 1000+ files regularly?**
   - Yes → Modal Mode (with every_25 updates)
   - No → Either mode

**Still not sure?** Start with **Background Mode** (the default). It's the most versatile option.

See **DISPLAY_MODES.md** for detailed comparison.

---

## 🔧 Installation Path Reference

### Linux
```
~/.config/darktable/
├── luarc                          ← Load plugins here
└── lua/
    └── import_progress_tracker.lua ← Plugin goes here
```

### macOS
```
~/Library/Application Support/darktable/
├── luarc
└── lua/
    └── import_progress_tracker.lua
```

### Windows
```
%LOCALAPPDATA%\darktable\
├── luarc
└── lua\
    └── import_progress_tracker.lua
```

---

## 📊 Feature Matrix

| Feature | Background Mode | Modal Mode |
|---------|----------------|------------|
| Progress bar | ✅ Yes | ❌ No |
| Overlay messages | ✅ Yes | ✅ Yes |
| Cancel button | ✅ Yes | ❌ No |
| Update frequency | Every file | Configurable |
| Screen position | Bottom-left | Center |
| Text size | Standard | Large |
| Intrusiveness | Low | High |
| Best for | Daily use | Large batches |

---

## 💡 Common Use Cases

### Use Case 1: Professional Photographer
**Scenario**: Importing 2000 wedding photos  
**Settings**:
- Mode: **Modal**
- Frequency: **every_25**
- **Why**: Easy to monitor from across the room, not too spammy

### Use Case 2: Software Developer
**Scenario**: Occasional imports while coding  
**Settings**:
- Mode: **Background**
- **Why**: Non-intrusive, can cancel if needed, works in corner

### Use Case 3: Accessibility User
**Scenario**: Need large, readable text  
**Settings**:
- Mode: **Modal**
- Frequency: **every_5**
- **Why**: Large center-screen messages, easy to read

### Use Case 4: Archive Manager
**Scenario**: Importing 10,000 historical photos  
**Settings**:
- Mode: **Modal**
- Frequency: **every_25**
- **Why**: High-level progress, not overwhelming

---

## 🔍 File Size Reference

```
import_progress_tracker.lua     ~9 KB  (the plugin itself)
README.md                      ~18 KB (complete documentation)
QUICKSTART.md                   ~4 KB (quick setup)
PREFERENCES_GUIDE.md           ~14 KB (configuration help)
DISPLAY_MODES.md               ~16 KB (visual comparison)
CHANGELOG.md                   ~15 KB (version history)
luarc.example                   ~1 KB (config example)
```

**Total package size**: ~77 KB

---

## 📱 Platform Support

| Platform | Supported | Tested |
|----------|-----------|--------|
| Linux    | ✅ Yes    | ✅ Yes |
| macOS    | ✅ Yes    | ✅ Yes |
| Windows  | ✅ Yes    | ✅ Yes |

**Darktable Version Requirements:**
- Minimum: 3.0
- Recommended: 3.2+
- Tested: 3.2, 3.6, 4.0, 5.0, 5.2

---

## 🤝 Getting Help

### Documentation Order
1. **QUICKSTART.md** - Installation issues
2. **PREFERENCES_GUIDE.md** - Configuration questions
3. **README.md** - Everything else
4. **DISPLAY_MODES.md** - Choosing display mode

### Debug Mode
Run Darktable with debug logging:
```bash
darktable -d lua
```

### Community Support
- Darktable Forums: https://discuss.pixls.us/c/software/darktable
- Darktable Lua API: https://docs.darktable.org/lua/

### Common Issues
- **Plugin not loading**: Check `luarc` file
- **No progress showing**: Check Lua Options preferences
- **Messages fading too fast**: Try Background mode
- **Can't cancel**: Switch to Background mode

---

## 🎓 Learning Resources

### New to Lua Plugins?
1. Read Darktable's Lua chapter: https://docs.darktable.org/usermanual/en/lua/
2. Check the Lua API manual: https://docs.darktable.org/lua/
3. Explore lua-scripts repo: https://github.com/darktable-org/lua-scripts

### Want to Customize?
- The plugin code is well-commented
- Edit `import_progress_tracker.lua` to modify behavior
- See **README.md** → Customization section

---

## 🎉 What's New in v1.1

**Major Features:**
- ✨ Toggle between Background and Modal display modes
- ⚙️ Configurable update frequency (modal mode)
- 📋 Darktable Preferences integration
- 📚 Comprehensive documentation suite

**Improvements:**
- Better state management
- Enhanced code organization
- Visual comparison guides
- Step-by-step configuration help

**Backward Compatibility:**
- ✅ Fully compatible with v1.0
- ✅ No breaking changes
- ✅ Defaults to original behavior

See **CHANGELOG.md** for complete details.

---

## 📋 Checklist: Did You...

### Installation
- [ ] Copy `import_progress_tracker.lua` to lua folder
- [ ] Edit or create `luarc` file
- [ ] Add `require "lua/import_progress_tracker"` line
- [ ] Restart Darktable

### Configuration (Optional)
- [ ] Open Darktable Preferences
- [ ] Go to Lua Options tab
- [ ] Choose display mode (background or modal)
- [ ] Set update frequency (if using modal)

### Testing
- [ ] Try importing a few photos
- [ ] Verify progress shows correctly
- [ ] Check completion message appears
- [ ] Confirm your display preference works

### Documentation
- [ ] Read QUICKSTART.md (minimum)
- [ ] Review PREFERENCES_GUIDE.md (if customizing)
- [ ] Check DISPLAY_MODES.md (to choose mode)

---

## 🏆 Best Practices

### For Daily Use
- Use **Background Mode** (default)
- Keep update frequency at default
- Enable Lua debugging occasionally to check for issues

### For Large Batches
- Use **Modal Mode** with **every_25** updates
- Monitor from distance
- Check completion message for any errors

### For Accessibility
- Use **Modal Mode** with **every_5** or **every_10**
- Large, centered text
- Clear progress indicators

---

## 🔄 Update Process

### To Update from v1.0 to v1.1
1. Replace `import_progress_tracker.lua` with new version
2. Restart Darktable
3. Configure new preferences (optional)
4. Everything else stays the same!

### Future Updates
- Watch for new versions
- Check **CHANGELOG.md** for changes
- Backup your current version before updating
- Test with small imports first

---

## 📞 Quick Reference

**Installation Path**: `~/.config/darktable/lua/` (Linux/macOS)  
**Config File**: `~/.config/darktable/luarc`  
**Preferences Location**: Darktable → Preferences → Lua Options  
**Debug Mode**: `darktable -d lua`  
**Version**: 1.1  
**License**: GPL-3.0  

---

## ✅ You're All Set!

You now have everything you need to:
- ✅ Install the plugin
- ✅ Configure it to your preferences
- ✅ Track all your imports
- ✅ Troubleshoot any issues

**Start with QUICKSTART.md and enjoy your new import tracking!** 🎉
