local wezterm = require("wezterm")
local module = {}

-- Define these directly on the exported module table so other files can see them
module.dark_scheme = "Catppuccin Mocha"
module.light_scheme = 'Modus Operandi (Gogh)'

function scheme_for_appearance(appearance)
  if appearance:find "Dark" then
    return module.dark_scheme
  else
    return module.light_scheme
  end
end

-- Export this function as part of the module
function module.get_scheme_by_mode(mode)
  if mode == "Light" then
    return module.light_scheme
  elseif mode == "Dark" then
    return module.dark_scheme
  end
  return nil
end

function depending_on_appearance(arg)
  local appearance = wezterm.gui.get_appearance()
  if appearance:find 'Dark' then
    return arg.dark
  else
    return arg.light
  end
end

function module.apply_to_config(config)
    config.initial_cols = 100
    config.warn_about_missing_glyphs = false
    config.enable_wayland = false
    config.front_end = "Software"
    config.window_decorations = "RESIZE"

    config.font = wezterm.font('JetBrains Mono NL', { weight = 'DemiBold'} )
    config.font_size = 15
    config.color_scheme = scheme_for_appearance(wezterm.gui.get_appearance())
    config.cursor_thickness = "2px"

    config.window_frame = {
        active_titlebar_bg = "#a2dfe0",
        inactive_titlebar_bg = "#152238",
        font_size = 15.0,
    }

    config.window_padding = {
        left = "0.02cell",
        right = "0.0cell",
        top = "0.02cell",
        bottom = "0.02cell",
    }
end

return module

