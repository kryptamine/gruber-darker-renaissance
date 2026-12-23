local M = {}

---https://yazi-rs.github.io/docs/flavors/overview
M.path = "yazi/gruber-darker-renaissance.yazi/flavor.toml"

---@param c GruberDarkerRenaissanceColors
---@return string
function M.render(c)
	local names = {
		fg = c.fg,
		fg1 = c.fg1,
		black = c.black,
		gray = c.gray,
		dim = c.fg_gutter,
		border = c.border,
		selected = c.bg_selected,
		segment = c.bg1_5,
		visual = c.bg_visual,
		bar = c.bg_statusline,
		yellow = c.yellow,
		green = c.green,
		red = c.red,
		brown = c.brown,
		quartz = c.quartz,
		niagara = c.niagara,
		wisteria = c.wisteria,
		error = c.diag.error,
		warn = c.diag.warn,
		info = c.diag.info,
	}
	-- gsub returns a count too, which would leak into the caller's write
	local theme = ([=[
[mgr]
cwd = { fg = "$niagara" }
find_keyword = { fg = "$yellow", bold = true }
find_position = { fg = "$gray" }
symlink_target = { fg = "$quartz" }
marker_copied = { fg = "$green", bg = "$green" }
marker_cut = { fg = "$red", bg = "$red" }
marker_marked = { fg = "$niagara", bg = "$niagara" }
marker_selected = { fg = "$yellow", bg = "$yellow" }
count_copied = { fg = "$black", bg = "$green" }
count_cut = { fg = "$black", bg = "$red" }
count_selected = { fg = "$black", bg = "$yellow" }
border_style = { fg = "$border" }

[tabs]
active = { fg = "$black", bg = "$yellow", bold = true }
inactive = { fg = "$fg", bg = "$segment" }

[mode]
normal_main = { fg = "$black", bg = "$yellow", bold = true }
normal_alt = { fg = "$fg", bg = "$segment" }
select_main = { fg = "$black", bg = "$niagara", bold = true }
select_alt = { fg = "$fg", bg = "$segment" }
unset_main = { fg = "$black", bg = "$red", bold = true }
unset_alt = { fg = "$fg", bg = "$segment" }

# A flat background, so the hovered name keeps its own color
[indicator]
parent = { bg = "$selected" }
current = { bg = "$selected" }
preview = { bg = "$selected" }
padding = { open = "█", close = "█" }

[status]
overall = { fg = "$fg", bg = "$bar" }
perm_sep = { fg = "$dim" }
perm_type = { fg = "$niagara" }
perm_read = { fg = "$yellow" }
perm_write = { fg = "$red" }
perm_exec = { fg = "$green" }
progress_label = { fg = "$fg1", bold = true }
progress_normal = { fg = "$green", bg = "$segment" }
progress_error = { fg = "$red", bg = "$segment" }

[which]
border = { fg = "$border" }
cand = { fg = "$yellow" }
rest = { fg = "$gray" }
desc = { fg = "$fg" }
separator_style = { fg = "$dim" }

[confirm]
border = { fg = "$border" }
title = { fg = "$yellow" }
body = { fg = "$fg" }
list = { fg = "$fg" }
btn_yes = { fg = "$black", bg = "$yellow" }
btn_no = { fg = "$fg" }

[spot]
border = { fg = "$border" }
title = { fg = "$yellow" }
tbl_col = { fg = "$niagara" }
tbl_cell = { fg = "$yellow", bg = "$selected" }

[notify]
title_info = { fg = "$info" }
title_warn = { fg = "$warn" }
title_error = { fg = "$error" }

[pick]
border = { fg = "$border" }
active = { fg = "$yellow", bg = "$selected" }
inactive = { fg = "$fg" }

[input]
border = { fg = "$border" }
title = { fg = "$yellow" }
value = { fg = "$fg" }
selected = { bg = "$visual" }

[cmp]
border = { fg = "$border" }
active = { fg = "$fg1", bg = "$selected" }
inactive = { fg = "$fg" }

[tasks]
border = { fg = "$border" }
title = { fg = "$yellow" }
hovered = { fg = "$fg1", bg = "$selected" }

[help]
border = { fg = "$border" }
chord = { fg = "$yellow" }
action = { fg = "$fg" }
hovered = { bg = "$selected" }

# The first match wins, so file kinds come before types, as in the eza extra
[filetype]
rules = [
	{ url = "*", is = "orphan", fg = "$red" },
	{ url = "*", is = "dummy", fg = "$red" },
	{ url = "*/", is = "dummy", fg = "$red" },
	{ url = "*", is = "link", fg = "$quartz" },
	{ url = "*/", is = "link", fg = "$quartz" },
	{ url = "*", is = "block", fg = "$brown" },
	{ url = "*", is = "char", fg = "$brown" },
	{ url = "*", is = "fifo", fg = "$brown" },
	{ url = "*", is = "sock", fg = "$brown" },
	{ url = "*/", fg = "$niagara" },
	{ url = "*", is = "exec", fg = "$green" },
	{ mime = "vfs/{absent,stale}", fg = "$gray" },
	{ mime = "**/{image,audio,video}/*", fg = "$wisteria" },
	{ mime = "**/application/{zip,rar,7z*,tar,gzip,xz,zstd,bzip*,lzma,compress,archive,cpio,arj,xar,ms-cab*}", fg = "$brown" },
	{ url = "*", fg = "$fg" },
]

# Per-language icons keep yazi's own colors
[icon]
dirs = [
	{ name = ".config", text = "\uE5FC", fg = "$niagara" },
	{ name = ".git", text = "\uE5FB", fg = "$niagara" },
	{ name = ".github", text = "\uE5FD", fg = "$niagara" },
	{ name = ".npm", text = "\uE5FA", fg = "$niagara" },
	{ name = "Desktop", text = "\uF108", fg = "$niagara" },
	{ name = "Development", text = "\uE70C", fg = "$niagara" },
	{ name = "Documents", text = "\uF401", fg = "$niagara" },
	{ name = "Downloads", text = "\uF498", fg = "$niagara" },
	{ name = "Library", text = "\uEB9C", fg = "$niagara" },
	{ name = "Movies", text = "\uF447", fg = "$niagara" },
	{ name = "Music", text = "\uF025", fg = "$niagara" },
	{ name = "Pictures", text = "\uE244", fg = "$niagara" },
	{ name = "Public", text = "\uF42B", fg = "$niagara" },
	{ name = "Videos", text = "\uF447", fg = "$niagara" },
]
conds = [
	{ if = "orphan", text = "\uF127", fg = "$red" },
	{ if = "link", text = "\uF481", fg = "$quartz" },
	{ if = "block", text = "\uF0C9", fg = "$brown" },
	{ if = "char", text = "\uF1C0", fg = "$brown" },
	{ if = "fifo", text = "\uF1D1", fg = "$brown" },
	{ if = "sock", text = "\uF1E4", fg = "$brown" },
	{ if = "sticky", text = "\uF08D", fg = "$brown" },
	{ if = "dummy", text = "\uF057", fg = "$red" },
	{ if = "dir & hovered", text = "\uE5FE", fg = "$niagara" },
	{ if = "dir", text = "\uE5FF", fg = "$niagara" },
	{ if = "exec", text = "\uF489", fg = "$green" },
	{ if = "!dir", text = "\uF15B", fg = "$fg" },
]]=]):gsub("%$([%w_]+)", names)
	return theme
end

return M
