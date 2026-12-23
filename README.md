# gruber-darker-renaissance

_A dark, minimal Neovim colorscheme based on gruber-darker_

![gruber-darker-renaissance](assets/banner.png)

A pure black background with near-white names. Each hue has one shade: yellow
keywords, green strings, niagara blue functions, quartz types and constants,
warm ash gray comments. The accents share a lightness and saturation range, so
none of them stands out over the others.

![Rust, Go, TypeScript, Python, Lua and Bash in gruber-darker-renaissance](assets/languages.png)

Needs Neovim 0.10 or newer and nothing else.

## Installation

### [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  "kryptamine/gruber-darker-renaissance",
  lazy = false,
  priority = 1000,
  config = function()
    require("gruber-darker-renaissance").setup({})
    vim.cmd.colorscheme("gruber-darker-renaissance")
  end,
}
```

### Without a plugin manager

```lua
vim.pack.add({ "https://github.com/kryptamine/gruber-darker-renaissance" })
vim.cmd.colorscheme("gruber-darker-renaissance")
```

`vim.pack` needs Neovim 0.12; on older versions clone the repository into a
`pack/*/start/` directory on your `packpath`.

## Configuration

Call `setup()` before loading the colorscheme. Your options are merged over
the defaults.

### Defaults

```lua
require("gruber-darker-renaissance").setup({
  bold = true,
  italic = {
    strings = true,
    comments = true,
    operators = false,
    folds = true,
  },
  invert = {
    signs = false,
    tabline = false,
    visual = false,
  },
  undercurl = true,
  underline = true,
  transparent = false, -- leave the window background to the terminal; floats stay opaque
  terminal_colors = true, -- set `g:terminal_color_*`
  sidebars = { "qf", "help" }, -- filetypes with the darker sidebar background
  plugins = {}, -- every integration is on; set one to false, e.g. `snacks = false`
  on_colors = function(colors) end,
  on_highlights = function(highlights, colors) end,
})
```

### Overriding colors and highlights

```lua
require("gruber-darker-renaissance").setup({
  on_colors = function(c)
    c.syntax.keyword = c.red
  end,
  on_highlights = function(hl, c)
    hl.FzfLuaTitle = { fg = c.black, bg = c.green }
    hl.FzfLuaDirPart = "Comment" -- a string value is a link
  end,
})
```

`c` holds the raw palette (`c.yellow`, `c.niagara`, `c.ash`) and the semantic
colors built from it (`c.syntax.*`, `c.diag.*`, `c.git.*`, `c.bg_float`); see
[palette.lua](lua/gruber-darker-renaissance/palette.lua) and
[colors.lua](lua/gruber-darker-renaissance/colors.lua).

Floats and the completion menu share the editor's black background, so they
read best with a border: set `vim.o.winborder` or the plugin's own `border`.

## Extras

Themes for other tools, generated from the same palette. Wherever a tool asks
for a theme name, it is `gruber-darker-renaissance`.

| Tool | Setup |
|---|---|
| [Alacritty](extras/alacritty) | `general.import` in `alacritty.toml` |
| [btop](extras/btop) | link into `~/.config/btop/themes/`, set `color_theme` |
| [Claude Code](extras/claude-code) | link into `~/.claude/themes/`, set `"theme": "custom:gruber-darker-renaissance"` |
| [claude-hud](extras/claude-hud) | merge into its `config.json` |
| [delta](extras/delta) | git `include.path`, then `features = gruber-darker-renaissance` under `[delta]` |
| [eza](extras/eza) | link to `~/.config/eza/theme.yml`, unset `EZA_COLORS` |
| [fish](extras/fish) | link into `~/.config/fish/themes/`, run `fish_config theme choose` |
| [foot 1.24+](extras/foot) | `include=` in `foot.ini` |
| [fzf 0.48+](extras/fzf) | `FZF_DEFAULT_OPTS_FILE` |
| [Ghostty](extras/ghostty) | link into `~/.config/ghostty/themes/`, set `theme` |
| [git, diff-so-fancy](extras/git) | git `include.path` |
| [herdr](extras/herdr) | paste into `~/.config/herdr/config.toml` |
| [herdr desktop](extras/herdr-app) | link into `~/.config/herdr-app/themes/`, pick in Settings |
| [jq](extras/jq) | source from the shell config |
| [kitty](extras/kitty) | `include` in `kitty.conf` |
| [lazygit](extras/lazygit) | add to `LG_CONFIG_FILE`, comma-separated |
| [ripgrep](extras/ripgrep) | `RIPGREP_CONFIG_PATH` |
| [starship](extras/starship) | paste into `starship.toml`, set `palette` |
| [vivid](extras/vivid) | link into `~/.config/vivid/themes/`, set `LS_COLORS` from `vivid generate` |
| [Windows Terminal](extras/windows-terminal) | copy into `%LOCALAPPDATA%\Microsoft\Windows Terminal\Fragments\gruber-darker-renaissance\` |
| [yazi](extras/yazi) | link the `.yazi` directory into `~/.config/yazi/flavors/`, set `dark` under `[flavor]` |

## Credits

Gruber Darker was made for GNU Emacs by Jason Blevins, after John Gruber's
BBEdit theme. [blazkowolf/gruber-darker.nvim](https://github.com/blazkowolf/gruber-darker.nvim)
was a big help while writing this one.
