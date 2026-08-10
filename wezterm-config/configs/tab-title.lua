local wezterm = require("wezterm")
local appearance = require("configs.appearance")
local module = {}

-- Equivalent to POSIX basename(3)
-- Given "/foo/bar" returns "bar"
-- Given "c:\\foo\\bar" returns "bar"
function basename(s)
	return string.gsub(s, "(.*[/\\])(.*)(%..*)", "%2")
end

-- The filled in variant of the < symbol
local SOLID_LEFT_ARROW = wezterm.nerdfonts.pl_right_hard_divider
local SOLID_RIGHT_ARROW = wezterm.nerdfonts.pl_left_hard_divider

-- title of the active pane in that tab.
function tab_title(tab_info)
	local title = tab_info.tab_title
	local tabNumber = tab_info.tab_index + 1
	-- if the tab title is explicitly set, take that
	if title and #title > 0 then
		return tabNumber .. ": " .. title
	end
	-- Otherwise, use the title from the active pane
	-- in that tab
	return tabNumber .. ": " .. basename(tab_info.active_pane.title)
end

function module.apply_to_config(config)
    config.colors = {
        tab_bar = {
            background = '#22000b',
            active_tab = depending_on_appearance{
                light = { fg_color = '#f8f8f2', bg_color = '#209fb5' },
                dark = { fg_color = '#6c7086', bg_color = '#74c7ec' },
            },
            inactive_tab = depending_on_appearance {
                light = { fg_color = '#92903d', bg_color = '#c4c988' },
                dark  = { fg_color = '#3d9092', bg_color = '#88acc4' },
            }
        }
   }

end

return module
