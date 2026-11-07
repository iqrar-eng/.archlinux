---------------------
---- MY PROGRAMS ----
---------------------

local browser = "firefox"
local tmux = "kitty --class kitty-tmux ~/.archlinux/.config/tmux/bin/open"
local clipboard = "copyq --start-server show"
local fileManager = "~/.archlinux/.config/yazi/bin/open"
local player = "mpv"

------------------------
---- RULES ---
------------------------

hl.window_rule({ match = { class = "Firefox" }, workspace = "1" })
hl.window_rule({ match = { class = "kitty-tmux" }, workspace = "2" })
hl.window_rule({ match = { class = "com.github.hluk.copyq" }, workspace = "4" })
hl.window_rule({ match = { class = "kitty-yazi" }, workspace = "5" })
hl.window_rule({ match = { class = "mpv" }, workspace = "6" })

hl.window_rule({ match = { workspace = "w[tv1]" }, border_size = 0, rounding = 0 })

local programs = {
	[1] = browser,
	[2] = tmux,
	[4] = clipboard,
	[5] = fileManager,
	[6] = player,
}

hl.on("workspace.created", function(ws)
	local cmd = programs[ws.id]
	if cmd and ws.is_empty then
		hl.exec_cmd(cmd)
	end
end)

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/
hl.on("hyprland.start", function()
	hl.exec_cmd("hypridle")
	hl.exec_cmd("trash-empty -f 30")
	hl.exec_cmd("batsignal -e -b -w 35 -c 20 -d 10 -f 90")
	hl.exec_cmd(clipboard)
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/

hl.env("XCURSOR_SIZE", "20")
hl.env("HYPRCURSOR_SIZE", "20")

-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
	xwayland = {
		force_zero_scaling = true,
	},

	general = {
		gaps_in = 0,
		gaps_out = 0,
		border_size = 2,
		col = {
			active_border = {
				colors = {
					"rgba(8f00ffff)",
					"rgba(4b00ffff)",
					"rgba(0066ffff)",
					"rgba(00ff40ff)",
					"rgba(ffee00ff)",
					"rgba(ff7a00ff)",
					"rgba(ff0000ff)",
					"rgba(8f00ffff)",
				},
				angle = 45,
			},
		},
	},

	decoration = {
		rounding = 0,
		shadow = { enabled = false },
		blur = { enabled = false },
	},

	animations = { enabled = false },

	-- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
	dwindle = {
		force_split = 2,
	},

	misc = {
		on_focus_under_fullscreen = 1,
		focus_on_activate = true,
		force_default_wallpaper = false,
		disable_splash_rendering = true,
		disable_hyprland_logo = true,
	},

	input = {
		sensitivity = 0.7,
		touchpad = {
			natural_scroll = true,
		},
	},
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

require("bind")
