local wezterm = require("wezterm")
local wez_bar = wezterm.plugin.require("https://github.com/nekowinston/wezterm-bar")
local config = wezterm.config_builder()
local module = {}

-- The suggested convention for making modules that update
-- the config is for them to export an `apply_to_config`
-- function that accepts the config object.
function module.apply_to_config(config)
  wez_bar.apply_to_config(config, {
  position = "top",
  dividers = "arrows",
  indicator = {
    leader = {
      enabled = true,
      off = "^",
      on = "& ",
    },
  },
  tabs = {
    numerals = "arabic", -- or "roman"
    pane_count = "superscript", -- or "subscript", false
    brackets = {
      active = { " --", " :" },
      inactive = { "", ":" },
    },
  },
  clock = {
    enabled = true,
    format = "%H:%M",
  },
})
end

return module
