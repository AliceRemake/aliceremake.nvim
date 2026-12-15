# aliceremake.nvim

## NAME

aliceremake.nvim  personal Neovim configuration

## DESCRIPTION

A minimal personal Neovim setup: editor options in `init.lua`, plugins managed by lazy.nvim.

## SETTINGS

- Colorscheme: `habamax`
- Shell: `bash`
- Numbers: absolute and relative
- Indent: 4 spaces wide, tabs kept
- Whitespace: trailing chars shown as `@`

## PLUGINS

#### lazy.nvim

[lazy.nvim](https://github.com/folke/lazy.nvim):Plugin manager; installs, updates, and loads plugins.

#### nvim-lspconfig

[nvim-lspconfig](https://github.com/neovim/nvim-lspconfig):LSP configuration; powers C definition and reference lookup via clangd.

- `gd`  jump to definition
- `gr`  list references in quickfix
- `:cclose`  close reference panel

#### mini.align

[mini.align](https://github.com/echasnovski/mini.align):Text aligner; aligns visual selections on any character.

- `gA`  align selected text by character

#### multicursor.nvim

[multicursor.nvim](https://github.com/jake-stewart/multicursor.nvim):Multi-cursor editor; edits matches and same-column lines in parallel.

- `<C-n>`  add cursor at next match
- `<C-p>`  add cursor at previous match
- `<C-j>`  add cursor below in same column
- `<C-k>`  add cursor above in same column
- `<Esc>`  clear all cursors

#### oil.nvim

[oil.nvim](https://github.com/stevearc/oil.nvim):File manager; edits the filesystem like a buffer.

- `-`  edit filesystem as a buffer

#### mason.nvim

[mason.nvim](https://github.com/mason-org/mason.nvim):Portable package manager for Neovim that runs everywhere Neovim runs. Easily install and manage LSP servers, DAP servers, linters, and formatters.

