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

## PLUGINS

#### blink.cmp

[blink.cmp](https://github.com/Saghen/blink.cmp):Completion plugin; provides LSP, path, snippet, and buffer completions with the default preset, plus pi's `@files` and `/commands` source in the `pi-chat-prompt` buffer.

- `<C-space>`  open completion menu or docs
- `<C-n>` / `<C-p>`  select next or previous item
- `<C-y>`  accept completion
- `<C-e>`  hide menu

#### bufferline.nvim

[bufferline.nvim](https://github.com/akinsho/bufferline.nvim):Bufferline; displays open buffers with their buffer IDs as numbers.

#### friendly-snippets

[friendly-snippets](https://github.com/rafamadriz/friendly-snippets):Snippet collection; provides snippet source for blink.cmp.

#### gitsigns.nvim

[gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim):Git signs; shows changes in the sign column and provides diff, blame, and hunk actions.

- `:Gitsigns diffthis HEAD`  diff current file against HEAD
- `:Gitsigns blame`  open blame split
- `:Gitsigns toggle_current_line_blame`  toggle inline blame

#### kanagawa.nvim

[kanagawa.nvim](https://github.com/rebelot/kanagawa.nvim):Colorscheme; loads the `dragon` theme.

#### lazy.nvim

[lazy.nvim](https://github.com/folke/lazy.nvim):Plugin manager; installs, updates, and loads plugins.

- `:Lazy`  open plugin manager

#### markdown-preview.nvim

[markdown-preview.nvim](https://github.com/iamcco/markdown-preview.nvim):Markdown preview; renders Markdown and LaTeX in the browser using Node installed via npm.

- `:Mdp`  toggle preview
- `:MarkdownPreview`  open preview
- `:MarkdownPreviewStop`  stop preview

#### mason-lspconfig.nvim

[mason-lspconfig.nvim](https://github.com/mason-org/mason-lspconfig.nvim):LSP bridge; automatically installs and enables clangd, pyright, and lua_ls through Mason.

#### mason.nvim

[mason.nvim](https://github.com/mason-org/mason.nvim):Portable package manager for Neovim that runs everywhere Neovim runs. Easily install and manage LSP servers, DAP servers, linters, and formatters.

#### mini.align

[mini.align](https://github.com/echasnovski/mini.align):Text aligner; aligns visual selections on any character.

- `ga`  align selected text
- `gA`  align with preview

#### mini.move

[mini.move](https://github.com/nvim-mini/mini.move):Line and selection mover; moves the current line or visual selection in any direction.

- `<M-h>`  move line or selection left
- `<M-j>`  move line or selection down
- `<M-k>`  move line or selection up
- `<M-l>`  move line or selection right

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

[nvim-lspconfig](https://github.com/neovim/nvim-lspconfig):LSP configuration; configures lua_ls and provides definition and reference lookup for C, Python, and Lua.

- `gd`  jump to definition
- `gr`  list references in quickfix
- `:cclose`  close reference panel

#### nvim-treesitter

[nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter):Treesitter; provides syntax parsing and highlighting with managed parsers.

#### nvim-web-devicons

[nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons):Icon provider; supplies filetype icons for bufferline and oil.

#### oil.nvim

[oil.nvim](https://github.com/stevearc/oil.nvim):File manager; edits the filesystem like a buffer.

- `-`  open parent directory in oil
- `:Oil`  edit filesystem as a buffer

#### pi.nvim

[pi.nvim](https://github.com/alex35mil/pi.nvim):Pi agent integration; runs `pi --mode rpc` in the background and provides an in-editor chat with file mentions, diff review, and session resume.

- `<leader>pp`  open chat in side layout
- `<leader>pf`  open chat in float layout
- `<leader>pl`  toggle layout
- `<leader>pc`  continue the most recent session
- `<leader>pr`  pick and resume a past session
- `<leader>pm`  mention the current file or selection
- `<leader>pa`  open the next attention request

#### plenary.nvim

[plenary.nvim](https://github.com/nvim-lua/plenary.nvim):Lua utility library; required by telescope.nvim.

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
- `<leader>fs`  document symbols
- `<leader>fS`  workspace symbols
