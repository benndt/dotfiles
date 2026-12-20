hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

hl.window_rule({
	name = "move-hyprland-run",
	match = {
		class = "hyprland-run",
	},

	move = "20 monitor_h-120",
	float = true,
})

hl.window_rule({
	name = "flameshot-multi-display-fix",
	match = {
		class = "flameshot",
	},

	animation = "fade",
	rounding = 0,
	border_size = 0,
	fullscreen_state = "0 0",
	float = true,
	pin = true,
	move = "0 0",
	size = "monitor_w monitor_h",
})

hl.window_rule({
	name = "godot-debug",
	match = {
		initial_title = "^Godot$",
		class = "negative:org\\.godotengine\\.Editor",
	},

	float = true,
	fullscreen_state = "0 0",
	size = "(monitor_w/1.33) (monitor_h/1.33)",
})

hl.window_rule({
	match = {
		class = "^gw2-64\\.exe$",
	},

	render_unfocused = true,
})

local apps_to_center = {
	"org.kde.kcalc",
}

for _, app in ipairs(apps_to_center) do
	hl.window_rule({
		name = app .. "_center",
		match = {
			class = "^(" .. app .. ")$",
		},

		float = true,
		center = true,
	})
end

local apps_to_resize_centered = {
	"org.pulseaudio.pavucontrol",
	"org.freedesktop.impl.portal.desktop.kde",
	"nm-connection-editor",
}

for _, app in ipairs(apps_to_resize_centered) do
	hl.window_rule({
		name = app .. "_resize-centered",
		match = {
			class = "^(" .. app .. ")$",
		},

		float = true,
		center = true,
		size = "(monitor_w*.45) (monitor_h*.45)",
	})
end

local games = {
	["exe-files"] = ".*\\.exe",
	["minecraft"] = ".*minecraft.*",
	["steam-games"] = ".*(steam_app).*",
}

for name, title in pairs(games) do
	hl.window_rule({
		name = name .. "_allow-tearing",
		match = {
			title = title,
		},

		immediate = true,
	})
end
