local terminal = "alacritty"
local fileManager = terminal .. " --command spf"
local screenshot = "flameshot screen"
local menu = "rofi -show drun"
local windowMenu = "rofi -show window"
local browser = "firefox"
local notes = "obsidian"

local mainMod = "SUPER"

hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(notes))
hl.bind(mainMod .. " + TAB", hl.dsp.exec_cmd(windowMenu))

local activeMonitor = [[$(hyprctl monitors -j | jq ".[] | select(.focused) | .id")]]

hl.bind("Print", hl.dsp.exec_cmd(screenshot .. " --number " .. activeMonitor .. " --edit"))
hl.bind(
	mainMod .. " + Print",
	hl.dsp.exec_cmd(
		screenshot
			.. " --number "
			.. activeMonitor
			.. " "
			.. [[ --region "$(hyprctl activewindow -j | jq -r '"\(.size[0])x\(.size[1])+\(.at[0])+\(.at[1])"')" --path ~/images/screenshots ]]
	)
)

hl.bind(mainMod .. " + T", function()
	local layout = hl.get_config("general.layout")
	if layout == "dwindle" then
		hl.config({ general = { layout = "master" } })
	else
		hl.config({ general = { layout = "dwindle" } })
	end

	hl.dispatch(hl.dsp.exec_cmd("pkill -RTMIN+8 waybar"))
end)

hl.bind(mainMod .. " + M", hl.dsp.layout("swapwithmaster master"))

hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("pidof hyprlock || hyprlock -q"))
hl.bind(mainMod .. " + SHIFT + X", hl.dsp.exit())

hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())

hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

for i = 1, 8 do
	hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
