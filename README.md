# nvim-config

My Neovim config for Linux and Windows, based on the NvChad starter, plus the
scripts that put it in place. I use both daily.

## Install

```bash
git clone https://github.com/aldrsze/nvim-config.git ~/nvim-config
~/nvim-config/scripts/setup.sh
```

```powershell
git clone https://github.com/aldrsze/nvim-config.git $HOME\nvim-config
$HOME\nvim-config\scripts\setup.ps1
```

Both are safe to run twice. Anything they replace is moved to `<name>.bak`
first.

Linux symlinks `~/.config/nvim` to the repo, so editing the repo edits the
live config. Windows copies it to `%LOCALAPPDATA%\nvim`, because symlinks
there need admin rights and Neovim reads its config from there, not
`~/.config`.

## Layout

```
.config/nvim/  init.lua, lua/ config and plugins
scripts/       setup.sh (Linux), setup.ps1 (Windows)
```

## Config

- NvChad base, with personal options, mappings and autocmds in `lua/`
- nvim-cmp completion, treesitter, LSP config, conform format on save
- telescope, nvim-tree, lualine, gitsigns and which-key
- kanagawa colorscheme
- markdown extras: render-markdown and markdown-preview
- vimwiki notes

Plugins are managed by lazy.nvim, and `lazy-lock.json` pins their versions.
