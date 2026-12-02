-- lua lsp

vim.lsp.config("lua", {
	cmd = {"lua-language-server"},
	filetypes = {"lua"},

	on_attach = function(client, bufnr)
		vim.lsp.completion.enable(true, client.id, bufnr, {
			autotrigger = true,
			convert = function(item)
				return { abbr = item.label:gsub("%b()", "") }
			end,
		})
		vim.keymap.set("i", "<C-space>", vim.lsp.completion.get, { desc = "trigger autocompletion" })
	end,

	settings = {
		Lua = {
			diagnostics = {
				globals = {"vim"}
			},
			-- runtime = {
			-- 	version = "LuaJIT",
			-- }
		}
	}
})
