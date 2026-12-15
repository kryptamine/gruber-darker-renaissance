---Raw palette.
---Highlight groups should prefer semantic colors from `gruber-darker-renaissance.colors`.
---@class GruberDarkerRenaissancePalette
local M = {
	none = "NONE",
	black = "#000000",
	gray = "#8c8c8c",
	gray_dark = "#3a3a3a",
	ash = "#6e6a64",

	-- Foreground, from base to brightest
	fg = "#d2d2cc",
	fg1 = "#ebebe6",

	-- Background, from darkest to lightest
	bg = "#000000",
	bg_classic = "#181818",
	bg_alt = "#101010",
	bg1 = "#1e1e1e",
	bg1_3 = "#282828",
	bg1_5 = "#323232",
	bg2 = "#484848",
	bg4 = "#555555",

	-- Accents
	red = "#d64c4b",
	red_light = "#f26063",
	red_muted = "#732727",
	red_darker = "#2a1516",
	green = "#8ac568",
	green_muted = "#476834",
	green_darker = "#1b2e12",
	yellow = "#efd45b",
	yellow_muted = "#7d6f2a",
	yellow_dark = "#433b12",
	yellow_darker = "#26230f",
	brown = "#cc8c3c",
	quartz = "#96a29c",
	niagara_dark = "#6c7790",
	niagara = "#9fb2d6",
	niagara_light = "#bdd0f6",
	wisteria = "#9e95c7",
	match = "#2b293b",
}

return M
