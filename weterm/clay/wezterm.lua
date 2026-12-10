
local wezterm = require("wezterm")
local act = wezterm.action
local config = wezterm.config_builder()

-- ======================================================
-- General
-- ======================================================

config.exit_behavior = "Close"
config.automatically_reload_config = true

-- ======================================================
-- Performance
-- ======================================================

config.front_end = "OpenGL"
config.max_fps = 60
config.animation_fps = 60

config.default_cursor_style = "BlinkingBlock"
config.cursor_blink_rate = 200
config.term = "xterm-256color"

-- ======================================================
-- Shell: Nushell
-- ======================================================

config.default_prog = {
	"zsh",
	"-l",
}

-- ======================================================
-- Font
-- ======================================================

config.font = wezterm.font_with_fallback({
	"ComicShannsMono Nerd Font Mono",
	"ComicShannsMono Nerd Font",
	"Consolas",
})

config.font_size = 11

-- ======================================================
-- Window
-- ======================================================

config.window_background_opacity = 0.96
config.text_background_opacity = 1.0

config.window_padding = {
	left = 20,
	right = 20,
	top = 20,
	bottom = 20,
}

config.initial_cols = 130
config.initial_rows = 35

config.hide_mouse_cursor_when_typing = true
config.adjust_window_size_when_changing_font_size = false

config.enable_tab_bar = true
config.use_fancy_tab_bar = true
config.hide_tab_bar_if_only_one_tab = false
config.tab_max_width = 25

config.window_decorations = "TITLE | RESIZE"

-- ======================================================
-- Sepia Palette
-- Matched to Fastfetch
-- ======================================================

local bg = "#E8D2A8"
local tab_bg = "#D4BD91"

local foreground = "#70634F"
local title_fg = "#5B4F3F"

local coffee = "#79583C"
local walnut = "#695033"
local bronze = "#967044"
local espresso = "#302419"
local caramel = "#A98256"
local taupe = "#76604A"
local gold = "#A58B61"

local cream = "#FFF0C9"
local cream_soft = "#F4E5BE"

local selection = "#C4AD83"
local border = "#A58B61"
local muted = "#76684F"

-- ======================================================
-- Window Frame
-- Original Borders and Background Preserved
-- ======================================================

config.window_frame = {
	active_titlebar_bg = bg,
	inactive_titlebar_bg = bg,

	active_titlebar_fg = foreground,
	inactive_titlebar_fg = muted,

	active_titlebar_border_bottom = border,
	inactive_titlebar_border_bottom = border,

	button_fg = foreground,
	button_bg = bg,

	button_hover_fg = bg,
	button_hover_bg = sepia_dim,

	border_left_width = "10px",
	border_right_width = "10px",
	border_top_height = "10px",
	border_bottom_height = "10px",

	border_left_color = border,
	border_right_color = border,
	border_top_color = border,
	border_bottom_color = border,

	font = wezterm.font("ComicShannsMono Nerd Font"),
	font_size = 10.0,
}

config.ssh_backend = "Ssh2"

-- ======================================================
-- Command Palette
-- ======================================================

config.command_palette_fg_color = foreground

config.command_palette_font =
wezterm.font("ComicShannsMono Nerd Font Mono")

config.command_palette_font_size = 11

-- ======================================================
-- Terminal Colours
-- ======================================================

config.colors = {
	foreground = foreground,
		background = bg,

		cursor_bg = espresso,
		cursor_fg = cream,
		cursor_border = espresso,
		compose_cursor = espresso,

		selection_fg = espresso,
		selection_bg = selection,

		scrollbar_thumb = gold,
		split = "#B9A47E",

		-- ==================================================
		-- Normal ANSI Colours
		-- ==================================================

		ansi = {
			espresso,   -- Black
			coffee,     -- Red
			walnut,     -- Green
			bronze,     -- Yellow
			"#493523",  -- Blue
			"#896444",  -- Magenta
			"#A98256",  -- Cyan
			"#D4BD91",  -- White
		},

		-- ==================================================
		-- Bright ANSI Colours
		-- ==================================================

		brights = {
			taupe,       -- Bright Black
			"#A47754",   -- Bright Red
			"#92734E",   -- Bright Green
			"#B58D54",   -- Bright Yellow
			"#806044",   -- Bright Blue
			"#B18A60",   -- Bright Magenta
			"#C6A477",   -- Bright Cyan
			cream,       -- Bright White
		},

		indexed = {
			[136] = gold,
		},

		-- ==================================================
		-- Copy Mode
		-- ==================================================

		copy_mode_active_highlight_bg = {
			Color = "#B69A6B",
		},

		copy_mode_active_highlight_fg = {
			Color = espresso,
		},

		copy_mode_inactive_highlight_bg = {
			Color = tab_bg,
		},

		copy_mode_inactive_highlight_fg = {
			Color = foreground,
		},

		-- ==================================================
		-- Quick Select
		-- ==================================================

		quick_select_label_bg = {
			Color = "#806947",
		},

		quick_select_label_fg = {
			Color = cream,
		},

		quick_select_match_bg = {
			Color = tab_bg,
		},

		quick_select_match_fg = {
			Color = espresso,
		},

		-- ==================================================
		-- Original Fancy Tab Bar
		-- UNCHANGED
		-- ==================================================

		tab_bar = {
			background = bg,
			inactive_tab_edge = "#B9A47E",

			active_tab = {
				bg_color = "#A58B61",
				fg_color = "#FFF0C9",
				intensity = "Bold",
			},

			inactive_tab = {
				bg_color = tab_bg,
				fg_color = "#493D2B",
				intensity = "Bold",
			},

			inactive_tab_hover = {
				bg_color = cream_soft,
				fg_color = "#30291F",
				intensity = "Bold",
			},

			new_tab = {
				bg_color = tab_bg,
				fg_color = "#493D2B",
			},

			new_tab_hover = {
				bg_color = "#A58B61",
				fg_color = cream,
			},
		},
}

-- ======================================================
-- Window Decoration Toggle
-- ======================================================

wezterm.on("toggle-window-decoration", function(window)
local overrides = window:get_config_overrides() or {}

if overrides.window_decorations == "RESIZE" then
	overrides.window_decorations = "TITLE | RESIZE"
	else
		overrides.window_decorations = "RESIZE"
		end

		window:set_config_overrides(overrides)
		end)

-- ======================================================
-- Keybinds
-- ======================================================

config.disable_default_key_bindings = true

config.keys = {

	-- Window Decoration

	{
		key = "t",
		mods = "ALT|SHIFT",
		action = act.EmitEvent("toggle-window-decoration"),
	},

	-- Tabs

	{
		key = "PageUp",
		mods = "ALT",
		action = act.ActivateTabRelative(1),
	},

	{
		key = "PageDown",
		mods = "ALT",
		action = act.ActivateTabRelative(-1),
	},

	{
		key = "n",
		mods = "ALT|SHIFT",
		action = act.SpawnTab("CurrentPaneDomain"),
	},

	{
		key = "p",
		mods = "ALT",
		action = act.ActivateCommandPalette,
	},

	-- Font

	{
		key = "=",
		mods = "CTRL",
		action = act.IncreaseFontSize,
	},

	{
		key = "-",
		mods = "CTRL",
		action = act.DecreaseFontSize,
	},

	{
		key = "0",
		mods = "CTRL",
		action = act.ResetFontSize,
	},

	-- Opacity

	{
		key = "[",
		mods = "ALT",
		action = wezterm.action_callback(function(window)
		local overrides = window:get_config_overrides() or {}

		local opacity =
		overrides.window_background_opacity
		or config.window_background_opacity

		overrides.window_background_opacity =
		math.max(opacity - 0.05, 0.35)

		window:set_config_overrides(overrides)
		end),
	},

	{
		key = "]",
		mods = "ALT",
		action = wezterm.action_callback(function(window)
		local overrides = window:get_config_overrides() or {}

		local opacity =
		overrides.window_background_opacity
		or config.window_background_opacity

		overrides.window_background_opacity =
		math.min(opacity + 0.05, 1.0)

		window:set_config_overrides(overrides)
		end),
	},

	-- Splits

	{
		key = "v",
		mods = "ALT|SHIFT",
		action = act.SplitPane({
			direction = "Right",
			size = { Percent = 50 },
		}),
	},

	{
		key = "h",
		mods = "ALT|SHIFT",
		action = act.SplitPane({
			direction = "Down",
			size = { Percent = 50 },
		}),
	},

	-- Resize Panes

	{
		key = "LeftArrow",
		mods = "ALT",
		action = act.AdjustPaneSize({ "Left", 5 }),
	},

	{
		key = "DownArrow",
		mods = "ALT",
		action = act.AdjustPaneSize({ "Down", 5 }),
	},

	{
		key = "UpArrow",
		mods = "ALT",
		action = act.AdjustPaneSize({ "Up", 5 }),
	},

	{
		key = "RightArrow",
		mods = "ALT",
		action = act.AdjustPaneSize({ "Right", 5 }),
	},

	-- Pane Navigation

	{
		key = "\\",
		mods = "ALT",
		action = act.PaneSelect,
	},

	-- Close Pane

	{
		key = "Backspace",
		mods = "ALT",
		action = act.CloseCurrentPane({
			confirm = false,
		}),
	},

	-- Pane Navigation

	{
		key = "LeftArrow",
		mods = "SHIFT",
		action = act.ActivatePaneDirection("Left"),
	},

	{
		key = "RightArrow",
		mods = "SHIFT",
		action = act.ActivatePaneDirection("Right"),
	},

	{
		key = "UpArrow",
		mods = "SHIFT",
		action = act.ActivatePaneDirection("Up"),
	},

	{
		key = "DownArrow",
		mods = "SHIFT",
		action = act.ActivatePaneDirection("Down"),
	},

	-- Debug

	{
		key = "l",
		mods = "ALT",
		action = act.ShowDebugOverlay,
	},


}

return config

