local wezterm = require("wezterm")
local act = wezterm.action

local renameUtils = require("utils.rename")
local terminalUtils = require("utils.terminal")

local module = {}

-- The suggested convention for making modules that update
-- the config is for them to export an `apply_to_config`
-- function that accepts the config object.
function module.apply_to_config(config)
    config.leader = {
        key = "Space",
        mods = "CTRL",
        timeout_milliseconds = 5000,
    }

    config.keys = {
      { key = '\\', mods = 'LEADER', action = act.SplitPane { direction = 'Right' }, },
      { key = '-', mods = 'LEADER', action = act.SplitPane { direction = 'Down' }, },
      { key = 'm', mods = 'SHIFT|CTRL', action = wezterm.action({ EmitEvent = 'toggle-color-scheme' }), },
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
      { key = 'v', mods = 'CTRL', action = wezterm.action.PasteFrom 'Clipboard' },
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
