local workspace_programs = {
	["5"] = { "firefox" },
}

local night_workspace_programs = {
	["1"] = { "alacritty" },
	["3"] = { "steam -silent" },
	["4"] = { "discord --start-minimized" },
	["5"] = { "firefox" },
}

hl.on("workspace.created", function(workspace)
	if not workspace.is_empty then
		return
	end

	local current_hour = os.date("*t").hour
	local programs = workspace_programs

	if current_hour >= 18 or current_hour < 5 then
		programs = night_workspace_programs
	end

	local program = programs[workspace.addressable_name]

	if not program then
		return
	end

	local command = table.unpack(program)
	local shallow_rules = {}

	shallow_rules.workspace = workspace.addressable_name .. " silent"

	hl.exec_cmd(command, shallow_rules)
end)
