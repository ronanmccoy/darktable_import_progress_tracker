--[[
    Import Progress Tracker for Darktable
    
    This plugin tracks the progress of image imports and displays:
    - Real-time progress bar during import (background mode)
    - Prominent overlay messages (modal mode)
    - Number of files being imported
    - Number of files successfully imported
    - Number of files with errors (if any)
    - Final summary message when import is complete
    
    Features:
    - Toggle between background and modal display modes
    - Configurable update frequency for modal mode
    - Cancel support in background mode
    
    API Compatibility:
    - Requires Darktable 3.6+ (Lua API 7.0.0+)
    - Uses API 9.5.0 event registration signature
    - Signature: dt.register_event(name, event_type, callback)
    
    Author: Claude
    Version: 1.5
    License: GPL-3.0
]]

local dt = require "darktable"

-- Plugin metadata
local script_data = {}
script_data.metadata = {
  name = "import_progress_tracker",
  purpose = "Track and display import progress with detailed statistics",
  author = "Claude",
  help = "Automatically tracks import progress when using 'copy & import' or 'add to library'"
}

-- Register preference for display mode
dt.preferences.register(
  "import_progress_tracker",
  "display_mode",
  "enum",
  "Import Progress Display Mode",
  "Choose how to display import progress:\n• Modal: Shows prominent overlay messages in center\n• Background: Shows progress bar in bottom-left corner",
  "background",
  "modal", "background"
)

-- Register preference for modal update frequency
dt.preferences.register(
  "import_progress_tracker",
  "modal_update_frequency",
  "enum",
  "Modal Update Frequency",
  "How often to update modal progress messages (only applies to modal mode)",
  "every_10",
  "every_1", "every_5", "every_10", "every_25"
)

-- State variables
local import_state = {
  total_files = 0,
  imported_count = 0,
  error_count = 0,
  job = nil,
  is_importing = false,
  last_modal_update = 0,
  start_time = 0  -- Track when import started for statistics
}

-- Helper function to get display mode
local function get_display_mode()
  return dt.preferences.read("import_progress_tracker", "display_mode", "string")
end

-- Helper function to check if modal update should be shown
local function should_update_modal()
  local frequency = dt.preferences.read("import_progress_tracker", "modal_update_frequency", "string")
  local interval = 10 -- default
  
  if frequency == "every_1" then
    interval = 1
  elseif frequency == "every_5" then
    interval = 5
  elseif frequency == "every_10" then
    interval = 10
  elseif frequency == "every_25" then
    interval = 25
  end
  
  return (import_state.imported_count - import_state.last_modal_update) >= interval
end

-- Helper function to show modal progress
local function show_modal_progress()
  local percentage = math.floor((import_state.imported_count / import_state.total_files) * 100)
  dt.print(string.format(
    "Importing: %d/%d files (%d%%)",
    import_state.imported_count,
    import_state.total_files,
    percentage
  ))
  import_state.last_modal_update = import_state.imported_count
end

-- Function to reset import state
local function reset_import_state()
  import_state.total_files = 0
  import_state.imported_count = 0
  import_state.error_count = 0
  import_state.is_importing = false
  import_state.last_modal_update = 0
  
  -- Clean up existing job if it exists
  if import_state.job then
    import_state.job.valid = false
    import_state.job = nil
  end
end

-- Function to update progress bar
local function update_progress()
  if import_state.job and import_state.total_files > 0 then
    local progress = import_state.imported_count / import_state.total_files
    import_state.job.percent = progress
  end
end

-- Check if events are available (compatibility check)
local events_available = true
local event_check_msg = ""

-- Try to register events with proper error handling
-- API 9.5.0 uses REVERSED signature: register_event(name, event_type, callback)
local function safe_register_event(unique_name, event_name, callback)
  local success, err = pcall(function()
    dt.register_event(unique_name, event_name, callback)
  end)
  
  if not success then
    events_available = false
    local error_msg = tostring(err)
    event_check_msg = event_check_msg .. string.format("Failed to register %s: %s\n", event_name, error_msg)
    dt.print_error(string.format("Import Progress Tracker: Could not register %s event", event_name))
    dt.print_error(string.format("  Detailed error: %s", error_msg))
  else
    dt.print_error(string.format("✓ Successfully registered %s event", event_name))
  end
  
  return success
end

-- Pre-import event handler - captures the total number of files to import
local function pre_import_handler(event, images)
  reset_import_state()
  
  import_state.total_files = #images
  import_state.is_importing = true
  import_state.start_time = os.time()  -- Track start time for statistics
  
  local display_mode = get_display_mode()
  
  if display_mode == "modal" then
    -- Modal mode: Show prominent overlay message with enhanced formatting
    dt.print("╔═══════════════════════════════════════════════════╗")
    dt.print("║          📥 IMPORT STARTED                        ║")
    dt.print("╠═══════════════════════════════════════════════════╣")
    dt.print(string.format("║  Total Files: %d                                   ", import_state.total_files))
    dt.print("║  Status: Preparing import...                      ║")
    dt.print("╚═══════════════════════════════════════════════════╝")
  else
    -- Background mode: Create a progress bar job with enhanced info
    import_state.job = dt.gui.libs.backgroundjobs.create(
      string.format("📥 Import: 0/%d files (0%%) | Preparing...", import_state.total_files),
      true,  -- Show percentage
      function(job)  -- Cancel callback
        if import_state.is_importing then
          dt.print("⚠️  Import cancelled by user")
        else
          dt.print("✓ Import summary dismissed")
        end
        reset_import_state()
      end
    )
    
    -- Initialize progress to 0%
    import_state.job.percent = 0
    
    dt.print(string.format("📥 Starting import of %d files", import_state.total_files))
  end
end

-- Post-import-image event handler - tracks each individual image import
local function post_import_image_handler(event, image)
  if not import_state.is_importing then
    return
  end
  
  import_state.imported_count = import_state.imported_count + 1
  
  local display_mode = get_display_mode()
  local percentage = math.floor((import_state.imported_count / import_state.total_files) * 100)
  local remaining = import_state.total_files - import_state.imported_count
  
  -- Calculate statistics
  local elapsed = os.time() - import_state.start_time
  local speed = elapsed > 0 and (import_state.imported_count / elapsed) or 0
  local eta = speed > 0 and math.ceil(remaining / speed) or 0
  
  if display_mode == "modal" then
    -- Modal mode: Show enhanced overlay messages at intervals
    if should_update_modal() or import_state.imported_count == import_state.total_files then
      dt.print("╔═══════════════════════════════════════════════════╗")
      dt.print("║          📥 IMPORT IN PROGRESS                    ║")
      dt.print("╠═══════════════════════════════════════════════════╣")
      dt.print(string.format("║  Progress: %d/%d files (%d%%)                     ", 
        import_state.imported_count, 
        import_state.total_files, 
        percentage))
      dt.print(string.format("║  Remaining: %d files                              ", remaining))
      if speed > 0 then
        dt.print(string.format("║  Speed: %.1f files/sec                            ", speed))
        dt.print(string.format("║  Est. Time: %d seconds                            ", eta))
      end
      dt.print(string.format("║  Elapsed: %d seconds                              ", elapsed))
      dt.print("╚═══════════════════════════════════════════════════╝")
    end
  else
    -- Background mode: Update progress bar with enhanced information
    update_progress()
    
    -- Create detailed status text with statistics
    if import_state.job then
      local status_text
      if speed > 0 and eta > 0 then
        -- Show speed and ETA
        status_text = string.format(
          "📥 Import: %d/%d (%d%%) | ⚡ %.1f/sec | ⏱️  ETA %ds | ✓ %d",
          import_state.imported_count,
          import_state.total_files,
          percentage,
          speed,
          eta,
          import_state.imported_count
        )
      else
        -- Just show basic info if no speed data yet
        status_text = string.format(
          "📥 Import: %d/%d files (%d%%) | ✓ %d successful",
          import_state.imported_count,
          import_state.total_files,
          percentage,
          import_state.imported_count
        )
      end
      
      import_state.job.text = status_text
    end
  end
end

-- Post-import-film event handler - triggered when import is complete
local function post_import_film_handler(event, film)
  if not import_state.is_importing then
    return
  end
  
  -- Check if we imported fewer files than expected (error detection)
  if import_state.imported_count < import_state.total_files then
    import_state.error_count = import_state.total_files - import_state.imported_count
  end
  
  -- Calculate statistics
  local success_count = import_state.imported_count - import_state.error_count
  local elapsed = os.time() - import_state.start_time
  local avg_speed = elapsed > 0 and (import_state.imported_count / elapsed) or 0
  
  local display_mode = get_display_mode()
  
  if display_mode == "modal" then
    -- Modal mode: Show prominent completion message with full stats
    dt.print("╔═══════════════════════════════════════════════════╗")
    dt.print("║          ✅ IMPORT COMPLETE                       ║")
    dt.print("╠═══════════════════════════════════════════════════╣")
    dt.print(string.format("║  Total Processed: %d files                        ", import_state.total_files))
    dt.print(string.format("║  ✓ Successful: %d files                           ", success_count))
    
    if import_state.error_count > 0 then
      dt.print(string.format("║  ⚠️  Errors: %d files                              ", import_state.error_count))
    end
    
    dt.print(string.format("║  ⏱️  Total Time: %d seconds                         ", elapsed))
    
    if avg_speed > 0 then
      dt.print(string.format("║  ⚡ Average Speed: %.1f files/sec                  ", avg_speed))
    end
    
    dt.print("╚═══════════════════════════════════════════════════╝")
  else
    -- Background mode: Update job to show completion with full stats and keep visible
    local completion_text
    
    if import_state.error_count > 0 then
      completion_text = string.format(
        "✅ Import Done: %d total | ✓ %d success | ⚠️  %d errors | ⏱️  %ds | ⚡ %.1f/sec | Click [×] to dismiss",
        import_state.total_files,
        success_count,
        import_state.error_count,
        elapsed,
        avg_speed
      )
    else
      completion_text = string.format(
        "✅ Import Done: %d files | ✓ All successful | ⏱️  %ds | ⚡ %.1f/sec | Click [×] to dismiss",
        import_state.total_files,
        elapsed,
        avg_speed
      )
    end
    
    -- Also print to console for record
    dt.print(completion_text:gsub(" | Click %[×%] to dismiss", ""))
    
    if import_state.job then
      -- Update the job to show completion
      import_state.job.percent = 1.0  -- Show 100%
      import_state.job.text = completion_text
      
      -- The job stays visible with the [×] button
      -- When user clicks [×], the cancel_callback will be triggered
      -- which calls reset_import_state() and sets job.valid = false
    end
  end
  
  -- Mark as no longer importing (but don't reset state yet in background mode)
  import_state.is_importing = false
end

-- Register events with API 9.5.0 compatible signature (name first, then event type!)
safe_register_event("import_tracker_pre", "pre-import", pre_import_handler)
safe_register_event("import_tracker_image", "post-import-image", post_import_image_handler)
safe_register_event("import_tracker_film", "post-import-film", post_import_film_handler)

-- Final status message
if events_available then
  dt.print("📥 Import Progress Tracker v1.5 loaded successfully! 🎉")
  dt.print("✨ Enhanced with detailed statistics and visual improvements")
  dt.print("⚙️  Configure in Preferences → Lua Options")
else
  dt.print("Import Progress Tracker v1.5 loaded with warnings:")
  dt.print(event_check_msg)
  dt.print("Note: Some Darktable versions may not support import tracking events.")
  dt.print("Please check that you're using Darktable 3.6 or later with Lua API 7.0.0+.")
end

return script_data
