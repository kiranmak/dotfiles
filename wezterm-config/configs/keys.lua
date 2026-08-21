local wezterm = require("wezterm")
local appearance = require("configs.appearance")
local act = wezterm.action

local renameUtils = require("utils.rename")
local terminalUtils = require("utils.terminal")

local module = {}

-- 2. Updated custom event listener using the function
wezterm.on('toggle-color-scheme', function(window, pane)
  local overrides = window:get_config_overrides() or {}

  -- If no override exists yet, look at the window's active core configuration scheme
  local current_scheme = overrides.color_scheme or window:effective_config().color_scheme

  -- Access the exported functions and variables from appearance.lua
  if current_scheme == appearance.get_scheme_by_mode("Light") then
    overrides.color_scheme = appearance.get_scheme_by_mode("Dark")
  else
    overrides.color_scheme = appearance.get_scheme_by_mode("Light")
  end

  window:set_config_overrides(overrides)
end)


-- function that accepts the config object.
function module.apply_to_config(config)
    config.leader = {
        key = "Space",
        mods = "CTRL",
        timeout_milliseconds = 5000,
    }

    config.keys = {
       -- Split Right (Leader or Ctrl+Shift)
      { key = '\\', mods = 'LEADER',      action = act.SplitPane { direction = 'Right' } },
      { key = '\\', mods = 'CTRL|SHIFT',  action = act.SplitPane { direction = 'Right' } },

      -- Split Down (Leader or Ctrl+Shift)
      { key = '-',  mods = 'LEADER',      action = act.SplitPane { direction = 'Down' } },
      { key = '-',  mods = 'CTRL|SHIFT',  action = act.SplitPane { direction = 'Down' } },

      -- Toggle Color Scheme (Leader or Ctrl+Shift)
      { key = 'm',  mods = 'LEADER',      action = act.EmitEvent('toggle-color-scheme') },
      { key = 'm',  mods = 'CTRL|SHIFT',  action = act.EmitEvent('toggle-color-scheme') },

      -- other settings...
      { key = 'H', mods = 'CTRL|SHIFT', action = act.AdjustPaneSize { 'Left', 5 } },
      { key = 'J', mods = 'CTRL|SHIFT', action = act.AdjustPaneSize { 'Down', 5 } },
      { key = 'K', mods = 'CTRL|SHIFT', action = act.AdjustPaneSize { 'Up', 5 } },
      { key = 'L', mods = 'CTRL|SHIFT', action = act.AdjustPaneSize { 'Right', 5 } },
      { key = 'PageUp', mods = 'SHIFT', action = act.ScrollByPage(-0.5) },
      { key = 'PageDown', mods = 'SHIFT', action = act.ScrollByPage(0.5) },
      -- session restore, save, load --
      { key = 's', mods = 'ALT', action = act({ EmitEvent=  "save_session" }),},
      { key = 'l', mods = 'ALT', action = act({ EmitEvent=  "load_session" }),},
      { key = 'r', mods = 'ALT', action = act({ EmitEvent="restore_session"}),},
      -- rename tab interactively --
       {
        key = 'E',
        mods = 'CTRL|SHIFT',
        action = act.PromptInputLine {
          description = 'Enter new name for tab',
          initial_value = 'Fanapalli-Name',
          action = wezterm.action_callback(function(window, pane, line)
            -- line will be `nil` if they hit escape without entering anything
            -- An empty string if they just hit enter
            -- Or the actual line of text they wrote
            if line then
              window:active_tab():set_title(line)
            end
          end),
        },
      },
      {
        key = 'c',
        mods = 'CTRL',
        action = wezterm.action_callback(function(window, pane)
          local sel = window:get_selection_text_for_pane(pane)
          if (not sel or sel == '') then
            window:perform_action(wezterm.action.SendKey{ key='c', mods='CTRL' }, pane)
          else
            window:perform_action(wezterm.action{ CopyTo = 'ClipboardAndPrimarySelection' }, pane)
          end
        end),
      },
      --{ key = 'v', mods = 'CTRL', action = wezterm.action.Nop },
      { key = 'v', mods = 'SHIFT|CTRL', action = wezterm.action_callback(function(window, pane)
        window:perform_action(wezterm.action.SendKey{ key='v', mods='CTRL' }, pane) end),
      },
      { key = 'V', mods = 'SHIFT|CTRL', action = wezterm.action_callback(function(window, pane)
        window:perform_action(wezterm.action.SendKey{ key='v', mods='CTRL' }, pane) end),
      },
      { key = 'c', mods = 'ALT', action = wezterm.action.CopyTo 'ClipboardAndPrimarySelection' },
      { key = 'v', mods = 'ALT', action = wezterm.action.PasteFrom 'Clipboard' },
    }
end

return module
