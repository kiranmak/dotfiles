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
        -- Turn off problematic default key bindings
        { key = "p", mods = "CTRL|SHIFT", action = wezterm.action.DisableDefaultAssignment },
        { key = "PageUp", mods = "CTRL", action = wezterm.action.DisableDefaultAssignment },
        { key = "PageDown", mods = "CTRL", action = wezterm.action.DisableDefaultAssignment },
        -- ============================================================
        -- Keybindings
        -- ============================================================
        {
          key = '|',
          mods = 'CTRL|SHIFT',
          action = wezterm.action.SplitHorizontal { domain = 'CurrentPaneDomain' },
        },
        {
          key = '_', -- Shift + -
          mods = 'CTRL|SHIFT',
          action = wezterm.action.SplitVertical { domain = 'CurrentPaneDomain' },
        },
        {
          key = '0',
          mods = 'CTRL|SHIFT',
          action = wezterm.action.CloseCurrentPane { confirm = true },
        },
    }

    for i = 1, 9 do
        -- leader + number to activate that tab
        table.insert(config.keys, {
            key = tostring(i),
            mods = "LEADER",
            action = wezterm.action.ActivateTab(i - 1),
        })

        -- ALT + number to activate that tab
        table.insert(config.keys, {
            key = tostring(i),
            mods = "ALT",
            action = wezterm.action.ActivateTab(i - 1),
        })
    end
end

return module
