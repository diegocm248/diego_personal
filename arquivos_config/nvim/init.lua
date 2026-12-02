--[[
options/keymaps (independent) -> plugins manager -> treesitter ->
-> LSP (requires language servers) -> completion (requires LSP) ->
-> UI components
]]

--[[
########################################

		OPCIÓNS

########################################
]]

vim.o.number = true
vim.o.relativenumber = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.cursorline = true
vim.o.scrolloff = 10
vim.o.list = true -- Mostra os espazos e tabulacións como símbolos
vim.o.confirm = true
vim.o.winborder = "rounded"
vim.o.tabstop = 4
vim.o.shiftwidth = 4 -- Tabulación de 4 caracteres

--[[
########################################

		KEYMAPS

########################################
]]
-- See `:h vim.keymap.set()`, `:h mapping`, `:h keycodes` `:h mapleader`

vim.g.mapleader = ' '

-- Use <Esc> to exit terminal mode
vim.keymap.set('t', '<Esc>', '<C-\\><C-n>')

-- Map <A-j>, <A-k>, <A-h>, <A-l> to navigate between windows in any modes
vim.keymap.set({ 't', 'i' }, '<A-h>', '<C-\\><C-n><C-w>h')
vim.keymap.set({ 't', 'i' }, '<A-j>', '<C-\\><C-n><C-w>j')
vim.keymap.set({ 't', 'i' }, '<A-k>', '<C-\\><C-n><C-w>k')
vim.keymap.set({ 't', 'i' }, '<A-l>', '<C-\\><C-n><C-w>l')
vim.keymap.set({ 'n' }, '<A-h>', '<C-w>h')
vim.keymap.set({ 'n' }, '<A-j>', '<C-w>j')
vim.keymap.set({ 'n' }, '<A-k>', '<C-w>k')
vim.keymap.set({ 'n' }, '<A-l>', '<C-w>l')

--[[
########################################

		AUTOCOMMANDS

########################################
]]
-- See `:h lua-guide-autocommands`, `:h autocmd`, `:h nvim_create_autocmd()`

-- Sync clipboard between OS and Neovim. Schedule the setting after `UiEnter` because it can
-- increase startup-time. Remove this option if you want your OS clipboard to remain independent.
-- See `:help 'clipboard'`
vim.api.nvim_create_autocmd('UIEnter', {
  callback = function()
    vim.o.clipboard = 'unnamedplus'
  end,
})

-- Highlight when yanking (copying) text.
-- Try it with `yap` in normal mode. See `:h vim.hl.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  callback = function()
    vim.hl.on_yank()
  end,
})

-- [[ Create user commands ]]
-- See `:h nvim_create_user_command()` and `:h user-commands`

-- Create a command `:GitBlameLine` that print the git blame for the current line
vim.api.nvim_create_user_command('GitBlameLine', function()
  local line_number = vim.fn.line('.') -- Get the current line number. See `:h line()`
  local filename = vim.api.nvim_buf_get_name(0)
  print(vim.fn.system({ 'git', 'blame', '-L', line_number .. ',+1', filename }))
end, { desc = 'Print the git blame for the current line' })


--[[
########################################

		PLUGINS

########################################
]]
-- Comentarios
vim.pack.add({'https://github.com/tpope/vim-commentary'})

-- Airline
vim.pack.add({'https://github.com/vim-airline/vim-airline'})
vim.pack.add({'https://github.com/vim-airline/vim-airline-themes'})

-- More color themes
vim.pack.add({'https://github.com/rafi/awesome-vim-colorschemes'})

-- Developer icons
vim.pack.add({'https://github.com/ryanoasis/vim-devicons'})

-- Nerd-Tree
vim.pack.add({'https://github.com/preservim/nerdtree'})


-- Nvim comes bundled with a set of packages that are not enabled by
-- default. You can enable any of them by using the `:packadd` command.

-- For example, to add the "nohlsearch" package to automatically turn off search highlighting after
-- 'updatetime' and when going to insert mode
vim.cmd('packadd! nohlsearch')
--[[ Opcións para plugins ]]
-- Pendente

--[[
########################################

		TREE SITTER

########################################
]]

vim.pack.add({{src = 'https://github.com/nvim-treesitter/nvim-treesitter', version = 'main'}})

-- Configuración do tree-sitter
require('nvim-treesitter.configs').setup{
	ensure_installed = {
		"c", "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline",
		"typst", "latex", },
	highlight = {
		enable = true,
	}
}

--[[
########################################

		LSP

########################################
]]

vim.lsp.config("*", {
	root_markers = {".git"},
})

vim.opt.completeopt = { "menuone", "noinsert", "popup", --[["fuzzy",]] "preview", }
-- Activamos todos os lsp (están nos arquivos da carpeta lsp/ )
vim.lsp.enable("python")
vim.lsp.enable("typst")
vim.lsp.enable("lua")

-- Diagnostic
vim.diagnostic.config({
	virtual_lines = {
		-- diagnóstico activado para todas las lineas
		true,
		-- diagnóstico activado sólo para la linea del cursor
		-- current_line = true,
	}
})
-- [[ ]]
--[[
########################################

		USER INTERFACE (UI)
		
########################################
]]

vim.cmd[[colorscheme deus]] -- Carga a paleta de cores
	-- Unokai
	-- Deus
