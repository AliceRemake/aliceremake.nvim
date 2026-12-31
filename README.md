# aliceremake.nvim

## NAME

aliceremake.nvim  personal Neovim configuration

## DESCRIPTION

A minimal personal Neovim setup: editor options in `init.lua`, plugins managed by lazy.nvim.

## SETTINGS

- Colorscheme: `kanagawa` (`dragon`)
- Shell: `zsh`
- Leader: `Space`
- Numbers: absolute and relative
- Indent: 4 spaces wide, tabs kept
- Whitespace: trailing chars shown as `@`
- Command line: hidden (`cmdheight = 0`), mode not shown
- Python: `PYTHONUTF8=1` and `PYTHONIOENCODING=utf-8`

## KEYMAPS

- `<Esc>`  clear search highlight
- `<C-l>`  check for external file changes

## PLUGINS

#### alpha-nvim

[goolord/alpha-nvim](https://github.com/goolord/alpha-nvim):Dashboard; shows a centered sleeping cat welcome screen when no buffer is open, with date, plugin count, and responsive buttons.

- `h`  recent files
- `b`  open buffers
- `y`  open Oil file browser
- `/`  live grep
- `v`  open Neovim options
- `p`  open lazy.nvim
#### blink.cmp

[blink.cmp](https://github.com/Saghen/blink.cmp):Completion plugin; provides LSP and path completions with the default preset, plus pi's `@files` and `/commands` source in the `pi-chat-prompt` buffer.

- `<C-space>`  open completion menu or docs
- `<C-n>` / `<C-p>`  select next or previous item
- `<C-y>`  accept completion
- `<C-e>`  hide menu

#### bufferline.nvim

[bufferline.nvim](https://github.com/akinsho/bufferline.nvim):Bufferline; displays open buffers with their buffer IDs as numbers.

#### colorful-winsep.nvim

[nvim-zh/colorful-winsep.nvim](https://github.com/nvim-zh/colorful-winsep.nvim):Window separator; highlights the active window separator on `WinLeave` with animation disabled.

#### conform.nvim

[conform.nvim](https://github.com/stevearc/conform.nvim):Formatter; formats JSON and JSONL buffers using the external `jq` binary, which must be available on `PATH`.

- `:Format`  format current buffer
- `:ConformInfo`  show formatter status

#### faster.nvim

[pteroctopus/faster.nvim](https://github.com/pteroctopus/faster.nvim):Big-file mode; disables expensive features for large files, long lines, and macro execution.

#### gitsigns.nvim

[gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim):Git signs; shows changes in the sign column and provides diff, blame, and hunk actions.

- `<leader>hd`  review staged and unstaged changes in the diff panel
- `:Gitsigns diffthis HEAD`  diff current file against HEAD
- `:Gitsigns blame`  open blame split
- `:Gitsigns toggle_current_line_blame`  toggle inline blame

#### kanagawa.nvim

[kanagawa.nvim](https://github.com/rebelot/kanagawa.nvim):Colorscheme; loads the `dragon` theme.

#### lazy.nvim

[lazy.nvim](https://github.com/folke/lazy.nvim):Plugin manager; installs, updates, and loads plugins.

- `:Lazy`  open plugin manager

#### lualine.nvim

[nvim-lualine/lualine.nvim](https://github.com/nvim-lualine/lualine.nvim):Statusline; shows the current mode, git branch, diagnostics, and file info with the colorscheme's theme.

#### mason-lspconfig.nvim

[mason-lspconfig.nvim](https://github.com/mason-org/mason-lspconfig.nvim):LSP bridge; automatically installs and enables clangd, basedpyright, and lua_ls through Mason.

#### mason.nvim

[mason.nvim](https://github.com/mason-org/mason.nvim):Portable package manager for Neovim that runs everywhere Neovim runs. Easily install and manage LSP servers, DAP servers, linters, and formatters.

#### mini.align

[mini.align](https://github.com/echasnovski/mini.align):Text aligner; aligns visual selections on any character.

- `ga`  align selected text
- `gA`  align with preview

#### mini.clue

[nvim-mini/mini.clue](https://github.com/nvim-mini/mini.clue):Key hint menu; installed but lazy-loaded, not enabled by default. Use `:Lazy load mini.clue` to enable manually.

#### mini.move

[mini.move](https://github.com/nvim-mini/mini.move):Line and selection mover; moves the current line or visual selection in any direction.

- `<M-h>` / `<M-Left>`  move line or selection left
- `<M-j>` / `<M-Down>`  move line or selection down
- `<M-k>` / `<M-Up>`  move line or selection up
- `<M-l>` / `<M-Right>`  move line or selection right

#### multicursor.nvim

[multicursor.nvim](https://github.com/jake-stewart/multicursor.nvim):Multi-cursor editor; edits matches and same-column lines in parallel.

- `<C-n>`  add cursor at next match
- `<C-N>`  add cursor at previous match
- `<C-j>`  add cursor below in same column
- `<C-k>`  add cursor above in same column
- `<Esc>`  clear all cursors

#### noice.nvim

[folke/noice.nvim](https://github.com/folke/noice.nvim):Command panel; shows the cmdline in a centered floating popup while keeping Neovim's original message and warning display.

#### nvim-autopairs

[nvim-autopairs](https://github.com/windwp/nvim-autopairs):Auto-pairs; automatically closes brackets and quotes.

#### nvim-lspconfig

[nvim-lspconfig](https://github.com/neovim/nvim-lspconfig):LSP configuration; configures basedpyright (strict, workspace diagnostics) and lua_ls, and reloads buffers on external file changes.

- `gd`  jump to definition
- `gr`  list references in quickfix
- `:cclose`  close reference panel

#### nvim-treesitter

[nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter):Treesitter; provides syntax parsing and highlighting with managed parsers.

#### nvim-web-devicons

[nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons):Icon provider; supplies filetype icons for bufferline, lualine, and oil.

#### oil.nvim

[oil.nvim](https://github.com/stevearc/oil.nvim):File manager; edits the filesystem like a buffer and hides `__pycache__`.

- `-`  open parent directory in oil
- `:Oil`  edit filesystem as a buffer

#### pi.nvim

[pi.nvim](https://github.com/alex35mil/pi.nvim):Pi agent integration; runs `pi-launcher.js --mode rpc` through Node in the background and provides an in-editor chat with file mentions, diff review, and session resume. Chat history is rendered with render-markdown.nvim.

- `<leader>pp`  open chat in side layout
- `<leader>pf`  open chat in float layout
- `<leader>pl`  toggle layout
- `<leader>pc`  continue the most recent session
- `<leader>pr`  pick and resume a past session
- `<leader>pm`  mention the current file or selection
- `<leader>pa`  open the next attention request
- `<PageUp>` / `<PageDown>`  scroll chat history in pi panels

#### plenary.nvim

[plenary.nvim](https://github.com/nvim-lua/plenary.nvim):Lua utility library; required by telescope.nvim.

#### render-markdown.nvim

[MeanderingProgrammer/render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim):Markdown renderer; renders Markdown, tables, and code blocks in markdown buffers and pi chat history.

#### smear-cursor.nvim

[sphamba/smear-cursor.nvim](https://github.com/sphamba/smear-cursor.nvim):Cursor animation; animates the cursor as it moves between positions.

#### telescope-fzf-native.nvim

[telescope-fzf-native.nvim](https://github.com/nvim-telescope/telescope-fzf-native.nvim):Native FZF sorter; accelerates telescope.nvim matching and sorting.

#### telescope.nvim

[telescope.nvim](https://github.com/nvim-telescope/telescope.nvim):Fuzzy finder; searches files, buffers, help tags, LSP symbols, and file contents.

- `<leader>ff`  find files
- `<leader>fg`  live grep
- `<leader>fb`  switch buffers
- `<leader>fr`  recent files
- `<leader>fh`  help tags
- `<leader>fs`  workspace symbols

#### todo-comments.nvim

[folke/todo-comments.nvim](https://github.com/folke/todo-comments.nvim):TODO highlighter; highlights TODO, FIXME, HACK, WARN, NOTE, and other comment tags.

#### top.nvim

[szaffarano/top.nvim](https://github.com/szaffarano/top.nvim):System monitor; opens process viewers in a floating window.

- `:TaskCPU`  open btop4win
- `:TaskGPU`  open nvitop

#### trouble.nvim

[folke/trouble.nvim](https://github.com/folke/trouble.nvim):Diagnostics panel; lists workspace diagnostics in a structured view.

- `<leader>xx`  toggle workspace diagnostics
- `:Trouble`  open trouble
