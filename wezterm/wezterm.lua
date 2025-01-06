local wezterm = require("wezterm")

-- This table will hold the configuration.
local config = {}
--
local act = wezterm.action
local font = wezterm.font

-- In newer versions of wezterm, use the config_builder which will
-- help provide clearer error messages
if wezterm.config_builder then
  config = wezterm.config_builder()
  config:set_strict_mode(true)
end


-- Color Scheme
config.color_scheme = 'Mar (Gogh)'

config.inactive_pane_hsb = {
	saturation = 0.8,
	brightness = 0.8,
}

config.use_resize_increments = true
config.window_decorations = "RESIZE"
config.command_palette_font_size = 12
config.command_palette_rows = 7
config.enable_scroll_bar = true
config.bold_brightens_ansi_colors = true

-- Window styles
config.window_padding = {
	left = 5,
	right = 5,
	top = 5,
	bottom = 5,
}

config.window_frame = {
  border_left_width = '0.10cell',
  border_right_width = '0.15cell',
  border_bottom_height = '0.05cell',
  border_top_height = '0.05cell',
  border_left_color = '#57bf84',
  border_right_color = '#57bf84',
  border_bottom_color = '#57bf84',
  border_top_color = '#57bf84',
  inactive_titlebar_bg = '#baa898',
  active_titlebar_bg = '#5083a5',
  inactive_titlebar_fg = '#cccccc',
  active_titlebar_fg = '#C52233',
  inactive_titlebar_border_bottom = '#2b2042',
  active_titlebar_border_bottom = '#2b2042',
  button_fg = '#57bf84',
  button_bg = '#2b2042',
  button_hover_fg = '#ffffff',
  button_hover_bg = '#3b3052',
}

config.scrollback_lines = 100000
config.use_dead_keys = false
config.tab_max_width = 25
config.tab_bar_at_bottom = false
config.adjust_window_size_when_changing_font_size = false
config.show_tab_index_in_tab_bar = true
config.window_close_confirmation = "NeverPrompt"
config.unicode_version = 15
config.window_background_opacity = 0.98
--
-- Font Styles
config.font = font("Noto Mono")
config.harfbuzz_features = {
	"liga = 1",
}
config.freetype_load_flags = "NO_HINTING"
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
config.initial_rows = 38
config.initial_cols = 80
-------------------------------------------------- Tab Styles -------------------------------------------------------
config.use_fancy_tab_bar = true
config.tab_and_split_indices_are_zero_based = true


-- The filled in variant of the < symbol
local SOLID_LEFT_ARROW = wezterm.nerdfonts.pl_right_soft_divider

-- The filled in variant of the > symbol
local SOLID_RIGHT_ARROW = wezterm.nerdfonts.pl_left_soft_divider
local tab_colors = {
  "#c5b895", "#a8ad87", "#878323", "#BFAE85", "#b47062", "#a86569"
}

wezterm.on("format-tab-title",
    function(tab, tabs, panes, config, hover, max_width)
      local tab_index = (tab.tab_index % #tab_colors) + 1
      local background = tab_colors[tab_index]
      local foreground = "#FCE8C3"

      if tab.is_active then
          background =  "#FFFFFF"
          foreground = "#0C08C3"
      end
      local pos = tab.tab_index + 1
      local title = string.format('%s.  %s %s', SOLID_RIGHT_ARROW, pos, tab.active_pane.title)
      return {
        {Background={Color=background}},
        {Foreground={Color=foreground}},
        {Text= title .. " "},
        --{Text=tab.active_pane.title},
      }
end)

wezterm.on('update-right-status', function(window, pane)
  local cells = {}
  
  -- Add hostname
  table.insert(cells, wezterm.hostname())
  
  -- Add current working directory
  local cwd = pane:get_current_working_dir()
  if cwd then
    table.insert(cells, cwd.file_path)
  end
  -- show leader status
  local leader = ''
  if window:leader_is_active() then
    table.insert(cells, 'LDR')
  end

  -- Add date and time
  table.insert(cells, wezterm.strftime('%Y-%m-%d %H:%M:%S'))

  -- Format cells with colors and separators
  local elements = {}
  for i, cell in ipairs(cells) do
    table.insert(elements, {Background={Color='#41668e'}})
    table.insert(elements, {Foreground={Color='#ffffff'}})
    table.insert(elements, {Text=' ' .. cell .. ' ' })

    if i < #cells then
      table.insert(elements, {Foreground={Color='#AfAfAf'}})
      table.insert(elements, {Text=SOLID_RIGHT_ARROW})
    end
  end
  
  window:set_right_status(wezterm.format(elements))
end)

-- below event is supposed to fix resizing. IDK. to test
wezterm.on('window-resized', function(window, pane)
  local overrides = window:get_config_overrides() or {}
  local dims = window:get_dimensions()
  
  if dims.is_full_screen then
    -- Adjust padding for fullscreen mode
    overrides.window_padding = {left = 0, right = 0, top = 0, bottom = 0}
  else
    -- Reset padding for windowed mode
    overrides.window_padding = nil
  end
  
  window:set_config_overrides(overrides)
end)



-- below event  helps toggle them from dark/light by ctrl-shigt-m. see keymap
local light_scheme = 'Ayu Light (Gogh)'
local dark_scheme = 'Ayu Dark (Gogh)'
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
  {
    key = '\\',
    mods = 'LEADER',
    action = act.SplitPane { direction = 'Right' },
  },
  {
    key = '-',
    mods = 'LEADER',
    action = act.SplitPane { direction = 'Down' },
  },
  {
      key = 'm',
      mods = 'SHIFT|CTRL',
      action = wezterm.action({ EmitEvent = 'toggle-color-scheme' }),
  },
  -- other settings...
  { key = 'H', mods = 'CTRL|SHIFT', action = act.AdjustPaneSize { 'Left', 5 } },
  { key = 'J', mods = 'CTRL|SHIFT', action = act.AdjustPaneSize { 'Down', 5 } },
  { key = 'K', mods = 'CTRL|SHIFT', action = act.AdjustPaneSize { 'Up', 5 } },
  { key = 'L', mods = 'CTRL|SHIFT', action = act.AdjustPaneSize { 'Right', 5 } },
}

return config
