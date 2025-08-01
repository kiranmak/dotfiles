local wezterm = require("wezterm")
local session_manager = require("wezterm-session-manager/session-manager")
local config = wezterm.config_builder()
local act = wezterm.action
local font = wezterm.font

config.enable_wayland = false
-- Basic font settings
config.font = wezterm.font {
  family = 'JetBrainsMono Nerd Font',
  weight = 'DemiBold',
}
config.font_size = 13.0

-- Color scheme (optional, but good for visual consistency)
-- config.color_scheme = 'Mar (Gogh)'

config.inactive_pane_hsb = {
	saturation = 0.8,
	brightness = 0.8,
}

---------------------------------- Domains for my ssh -----------------------------------
config.ssh_domains = {
  {
    name = "dev103",
    remote_address = "172.16.111.120",
    username = "kiran",
  },
}
---------------------------------- General Essential Config-----------------------------------

config.use_resize_increments = true
config.command_palette_font_size = 12
config.command_palette_rows = 7
config.enable_scroll_bar = true
config.bold_brightens_ansi_colors = true

-- Window styles

config.window_frame = {
  border_left_width = '0.10cell',
  border_right_width = '0.15cell',
  border_bottom_height = '0.05cell',
  border_top_height = '0.05cell',
  border_left_color   = '#b7bfd4',
  border_right_color  = '#b7bfd4',
  border_bottom_color = '#b7bfd4',
  border_top_color    = '#b7bfd4',
  inactive_titlebar_bg = '#baa898',
  active_titlebar_bg   = '#B5838D',
  inactive_titlebar_fg = '#cccccc',
  active_titlebar_fg   = '#6D6875',
  inactive_titlebar_border_bottom = '#2b2042',
  active_titlebar_border_bottom = '#FFA5AB',
  button_fg = '#57bf84',
  button_bg = '#2b2042',
  button_hover_fg = '#ffffff',
  button_hover_bg = '#3b3052',
}

config.scrollback_lines = 100000
config.use_dead_keys = false
config.tab_max_width = 35
config.tab_bar_at_bottom = false
config.adjust_window_size_when_changing_font_size = false
config.show_tab_index_in_tab_bar = true
config.window_close_confirmation = "NeverPrompt"
config.unicode_version = 15
config.window_background_opacity = 0.98
config.line_height = 0.9 -- Increase spacing, or set to 0.9 for less
--

-- Window settings
config.window_decorations = "RESIZE"
config.window_padding = {
    left = "0.1cell",
    right = "0.1cell",
    top = "0.5cell",
    bottom = "0.5cell",
}
---------------------------------------Fonts and Colors ---------------------------------------------
-- Font Styles
config.font = wezterm.font("JetBrainsMono Nerd Font")
config.harfbuzz_features = {
	"liga = 1",
}
--config.freetype_load_flags = "NO_HINTING"
config.font_size = 14
config.hide_mouse_cursor_when_typing = true
--
-- Cursor Style
config.default_cursor_style = "BlinkingBlock"
config.animation_fps = 60
config.cursor_blink_rate = 500
config.cursor_blink_ease_in = "EaseIn"
config.cursor_blink_ease_out = "EaseOut"
config.force_reverse_video_cursor = false

-- Default Terminal
config.default_prog = { "bash" }
config.default_cwd = os.getenv("PWD")
config.initial_rows = 35
config.initial_cols = 80
-------------------------------------------------- Tab Styles -------------------------------------------------------
config.tab_and_split_indices_are_zero_based = true

----- manage how to show directories in tabs -----

-- Return the Tab's current working directory
local function get_cwd(tab)
    return tab.active_pane.current_working_dir.file_path or ""
end

-- Remove all path components and return only the last value
local function remove_abs_path(path)
    return path:gsub("(.*[/\\])(.*)", "%2")
end

-- Return the pretty path of the tab's current working directory
function getTail(path)
    return string.sub(path, -15)
end

function getLastTwoParts(str)
    local parts = {}
    for part in str:gmatch("[^/]+") do
        table.insert(parts, part)
    end
    return table.concat(parts, "/", #parts - 1)
end


local function basename(path)
  return string.match(path, "([^/\\]+)$")
end

local function get_display_cwd(tab)
    local current_dir = get_cwd(tab)
    return getLastTwoParts(current_dir)
end


-- The filled in variant of the < symbol
local SOLID_LEFT_ARROW = wezterm.nerdfonts.pl_right_soft_divider

-- The filled in variant of the > symbol
local SOLID_RIGHT_ARROW = wezterm.nerdfonts.pl_left_soft_divider

config.use_fancy_tab_bar = true
---Return the suitable argument depending on the appearance
---@param arg { light: any, dark: any } light and dark alternatives
---@return any
local function depending_on_appearance(arg)
  local appearance = wezterm.gui.get_appearance()
  if appearance:find 'Dark' then
    return arg.dark
  else
    return arg.light
  end
end

config.window_frame = {
  font = wezterm.font { family = 'Roboto', weight = 'Bold' },

  -- Default to 10.0 on Windows but 12.0 on other systems
  font_size = 15.0,

  -- The overall background color of the tab bar when
  -- the window is focused
  active_titlebar_bg = '#90D3FF',

  -- The overall background color of the tab bar when
  -- the window is not focused
  inactive_titlebar_bg = '#e3e4f0',
}
config.colors = {
  tab_bar = {
    active_tab = depending_on_appearance {
      light = { fg_color = '#f8f8f2', bg_color = '#3A9fb5' },
      dark = { fg_color = '#6c7086', bg_color = '#74c7ec' },
    },
    inactive_tab = depending_on_appearance {
      light = { fg_color = '#1d1032', bg_color = '#84a9c0' },
      dark  = { fg_color = '#3d9092', bg_color = '#88acc4' },
    }
  }
}
config.color_scheme = depending_on_appearance {
  light = 'Catppuccin Latte',
  dark = 'Catppuccin Mocha',
}

-- Color schemes to toggle between.
--local light_scheme = 'Ayu Light (Gogh)'
--local dark_scheme = 'Ayu Dark (Gogh)'

-- Custom event to toggle color scheme. Fire it `config.keys`.
wezterm.on('toggle-color-scheme', function(window, pane)
  local overrides = window:get_config_overrides() or {}
  if overrides.color_scheme == light_scheme then
    overrides.color_scheme = dark_scheme
  else
    overrides.color_scheme = light_scheme
  end
  window:set_config_overrides(overrides)
end)
--config.leader = { key = 'a', mods = 'CTRL', timeout_milliseconds = 2000, }
config.leader = { key = 'Space', mods = 'CTRL' }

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
}

return config
