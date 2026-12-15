local M = {}

---https://herdr.dev
M.path = "herdr-app/gruber-darker-renaissance.json"

-- JSON has no comments
M.header = false

---@param c GruberDarkerRenaissanceColors
---@param ansi string[]
---@return string
function M.render(c, ansi)
	-- Herdr derives these from the terminal colors; set so panels match the herdr TUI theme
	local colors = {
		{ "canvas", c.bg },
		{ "chrome", c.bg },
		{ "surface", c.bg_classic },
		{ "popover", c.bg_classic },
		{ "raised", c.bg1 },
		{ "hover", c.bg1 },
		{ "selected", c.bg_selected },
		{ "border", c.border },
		{ "input", c.bg4 },
		{ "muted", c.quartz },
		{ "dim", c.ash },
		{ "accent", c.yellow },
		{ "accent_foreground", c.black },
		{ "solid", c.yellow },
		{ "solid_foreground", c.black },
		{ "working", c.yellow },
		{ "blocked", c.red },
		{ "done", c.green },
		{ "idle", c.gray },
		{ "unknown", c.ash },
	}
	local lines = {}
	for i, pair in ipairs(colors) do
		lines[i] = ('    "%s": "%s"'):format(pair[1], pair[2])
	end
	local quoted = {}
	for i, color in ipairs(ansi) do
		quoted[i] = ('"%s"'):format(color)
	end
	return ([[
{
  "background": "%s",
  "foreground": "%s",
  "selection": "%s",
  "cursor": "%s",
  "ansi": [
    %s,
    %s
  ],
  "colors": {
%s
  }
}]]):format(
		c.bg_float,
		c.fg,
		c.bg_visual,
		c.cursor,
		table.concat(quoted, ", ", 1, 8),
		table.concat(quoted, ", ", 9, 16),
		table.concat(lines, ",\n")
	)
end

return M
