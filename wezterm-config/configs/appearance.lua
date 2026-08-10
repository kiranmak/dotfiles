local wezterm = require("wezterm")
local module = {}

-- The suggested convention for making modules that update
-- the config is for them to export an `apply_to_config`
-- function that accepts the config object.
--
function scheme_for_appearance(appearance)
  if appearance:find "Dark" then
    return "Catppuccin Mocha"
  else
    --return "Catppuccin Latte"
    --return 'Mar (Gogh)'
    return 'Modus Operandi (Gogh)'
  end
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

    config.font = wezterm.font('JetBrains Mono NL',
       { weight = 'DemiBold'}
   )

	config.font_size = 15
	-- See: https://wezterm.org/colorschemes/index.html
	--config.color_scheme = "Catppuccin Latte"
    config.color_scheme = scheme_for_appearance(wezterm.gui.get_appearance())
    -- Set the cursor to 3 pixels thick
    config.cursor_thickness = "2px"


	config.window_frame = {
		-- The overall background color of the tab bar when
		-- the window is focused
		active_titlebar_bg = "#a2dfe0",

		-- The overall background color of the tab bar when
		-- the window is not focused
		inactive_titlebar_bg = "#152238",

		-- The size of the font in the tab bar.
		-- Default to 10.0 on Windows but 12.0 on other systems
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
