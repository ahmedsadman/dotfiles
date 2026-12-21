-- Seamless argus <-> tmux navigation (pairs with the is_vim pass-through in
-- ~/.tmux.conf). Moves between argus panes; at an edge, hands off to the
-- neighbouring tmux pane.
local pane = os.getenv("TMUX") and os.getenv("TMUX_PANE")

local directions = {
	{ dir = "L", side = "left", keys = { "ctrl+h", "ctrl+w>h", "ctrl+w>left" } },
	{ dir = "D", side = "down", keys = { "ctrl+j", "ctrl+w>j", "ctrl+w>down" } },
	{ dir = "U", side = "up", keys = { "ctrl+k", "ctrl+w>k", "ctrl+w>up" } },
	{ dir = "R", side = "right", keys = { "ctrl+l", "ctrl+w>l", "ctrl+w>right" } },
}

for _, d in ipairs(directions) do
	local name = "argus_seamless_focus_" .. string.lower(d.dir)
	local action = "client.pane.focus." .. d.side

	argus.action({
		name = name,
		title = "Focus " .. (d.side:gsub("^%l", string.upper)),
		run = function()
			local r = argus.invoke(action)
			if not r then
				return false
			end
			if pane and not r.ok then
				argus.exec({ "tmux", "select-pane", "-t", pane, "-" .. d.dir })
			end
			return true
		end,
	})

	for _, key in ipairs(d.keys) do
		argus.bind(key, name)
	end
end

argus.set("appearance.theme", "catppuccin-macchiato")
