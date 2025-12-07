# Display Mode Comparison

Quick visual guide to help you choose between Background and Modal display modes.

## Background Mode (Default)

### Appearance
```
Darktable Window - Lighttable View
┌────────────────────────────────────────────────────────────────┐
│ File Edit ... View                                             │
├────────────────────────────────────────────────────────────────┤
│                                                                │
│  [Photo] [Photo] [Photo] [Photo] [Photo] [Photo] [Photo]      │
│                                                                │
│  [Photo] [Photo] [Photo] [Photo] [Photo] [Photo] [Photo]      │
│                                                                │
│  [Photo] [Photo] [Photo] [Photo] [Photo] [Photo] [Photo]      │
│                                                                │
├────────────────────────────────────────────────────────────────┤
│  Collections         [Timeline]                  Filmstrip     │
│  ┌─────────────┐                                               │
│  │ 📁 2024     │     ╔════════════════════════════════════╗    │
│  │ 📁 2023     │     ║ 🔄 Importing: 45/100 files        ║    │
│  │ 📁 2022     │     ║ [████████████░░░░░░░░░░░] 45%   [✖]║   │
│  └─────────────┘     ╚════════════════════════════════════╝    │
│                           ↑ Progress indicator here            │
└────────────────────────────────────────────────────────────────┘
```

### Behavior
- **Location**: Bottom-left corner (background jobs panel)
- **Update**: Real-time, every file
- **Visibility**: Always visible while importing
- **Persistence**: Stays until import completes
- **Cancel**: ✓ Yes, via [✖] button

### Example Flow
```
Step 1: Start import
→ Progress bar appears: "Importing: 1/100 files [█░░░░░░░░] 1%"

Step 2: During import  
→ Updates continuously: "Importing: 23/100 files [████░░░░░] 23%"
→ Updates continuously: "Importing: 45/100 files [████████░] 45%"

Step 3: Completion
→ Bar disappears
→ Message overlay: "Import complete: 100 files processed, 100 successful"
```

### Best For
✓ Normal workflow  
✓ Multitasking during import  
✓ Ability to cancel imports  
✓ Subtle, non-intrusive tracking  
✓ Precise progress percentage  

---

## Modal Mode

### Appearance
```
Darktable Window - Lighttable View
┌────────────────────────────────────────────────────────────────┐
│ File Edit ... View                                             │
├────────────────────────────────────────────────────────────────┤
│                                                                │
│  [Photo] [Photo] [Photo] [Photo] [Photo] [Photo] [Photo]      │
│                                                                │
│          ╔════════════════════════════════════════╗            │
│          ║                                        ║            │
│          ║   Importing: 45/100 files (45%)       ║  ← Overlay │
│          ║                                        ║            │
│          ╚════════════════════════════════════════╝            │
│                                                                │
│  [Photo] [Photo] [Photo] [Photo] [Photo] [Photo] [Photo]      │
│                                                                │
├────────────────────────────────────────────────────────────────┤
│  Collections         [Timeline]                  Filmstrip     │
└────────────────────────────────────────────────────────────────┘
```

### Behavior
- **Location**: Center of screen (overlay)
- **Update**: Configurable interval (1, 5, 10, or 25 files)
- **Visibility**: Appears at intervals, fades after few seconds
- **Persistence**: Messages disappear, not persistent
- **Cancel**: ✗ No cancel button

### Example Flow (with "every_10" setting)
```
Step 1: Start import
→ Overlay appears: "Starting import of 100 files..."
→ Fades after ~3 seconds

Step 2: During import  
→ At file 10: "Importing: 10/100 files (10%)"
→ At file 20: "Importing: 20/100 files (20%)"
→ At file 30: "Importing: 30/100 files (30%)"
→ ... (each message fades after ~3 seconds)
→ At file 100: "Importing: 100/100 files (100%)"

Step 3: Completion
→ Large bordered message:
   ═══════════════════════════════════
   Import complete: 100 files processed, 100 successful
   ═══════════════════════════════════
```

### Best For
✓ Monitoring from distance  
✓ Large batches (1000+ files)  
✓ Accessibility (large text)  
✓ When waiting for completion  
✓ Prominent notifications  

---

## Side-by-Side Feature Comparison

| Feature | Background Mode | Modal Mode |
|---------|----------------|------------|
| **Location** | Bottom-left corner | Center screen |
| **Size** | Small, compact | Large, prominent |
| **Persistence** | Always visible | Fades after 3s |
| **Update Frequency** | Every file | Configurable |
| **Cancel Import** | ✓ Yes | ✗ No |
| **Progress Bar** | ✓ Yes | ✗ No (text only) |
| **Percentage** | ✓ Visual bar + number | ✓ Number only |
| **Intrusiveness** | Low | High |
| **Visibility** | Must look at corner | Center attention |
| **CPU Usage** | Very low | Very low |
| **Accessibility** | Standard size | Large text |

---

## Configuration Examples

### Example 1: Software Developer Workflow
**Goal**: Minimal distraction, ability to cancel  
**Settings**:
- Display Mode: **Background**
- Works in corner while you code
- Can cancel if needed

### Example 2: Professional Photographer
**Goal**: Monitor large event imports  
**Settings**:
- Display Mode: **Modal**  
- Update Frequency: **every_25**
- Large messages every 25 files
- Easy to see from across studio

### Example 3: Accessibility User
**Goal**: Large, readable progress  
**Settings**:
- Display Mode: **Modal**
- Update Frequency: **every_5**
- Frequent, large messages

### Example 4: Power User
**Goal**: Precise tracking, cancel control  
**Settings**:
- Display Mode: **Background**
- Real-time percentage
- Full control over process

---

## Update Frequency Impact (Modal Mode Only)

### every_1 (Update after each file)
```
Importing: 1/100 files (1%)
Importing: 2/100 files (2%)
Importing: 3/100 files (3%)
...
```
- ✓ Most detailed tracking
- ✗ Can be overwhelming
- Best for: < 50 files

### every_5 (Update every 5 files)
```
Importing: 5/100 files (5%)
Importing: 10/100 files (10%)
Importing: 15/100 files (15%)
...
```
- ✓ Good detail
- ✓ Not too spammy
- Best for: 50-500 files

### every_10 (Update every 10 files) **DEFAULT**
```
Importing: 10/100 files (10%)
Importing: 20/100 files (20%)
Importing: 30/100 files (30%)
...
```
- ✓ Balanced
- ✓ Clear progress sense
- Best for: 100-1000 files

### every_25 (Update every 25 files)
```
Importing: 25/100 files (25%)
Importing: 50/100 files (50%)
Importing: 75/100 files (75%)
...
```
- ✓ Minimal messages
- ✓ High-level overview
- Best for: 1000+ files

---

## Quick Decision Guide

**Answer these questions:**

1. **Do you need to cancel imports sometimes?**
   - Yes → **Background Mode**
   - No → Either mode

2. **Do you multitask during imports?**
   - Yes → **Background Mode**
   - No → **Modal Mode**

3. **Are you importing 1000+ files regularly?**
   - Yes → **Modal Mode** (every_25)
   - No → Either mode

4. **Do you need large, readable text?**
   - Yes → **Modal Mode**
   - No → Either mode

5. **Do you prefer subtle vs prominent notifications?**
   - Subtle → **Background Mode**
   - Prominent → **Modal Mode**

---

## Summary

- **Background Mode**: Professional, subtle, full-featured ⭐ *Recommended for most users*
- **Modal Mode**: Bold, attention-grabbing, simple ⭐ *Recommended for large batches or accessibility*

Both modes show the same completion summary, so you'll always know the final result!

**Not sure?** Start with **Background Mode** (the default) and switch if you prefer more prominent notifications.
