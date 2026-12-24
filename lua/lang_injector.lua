local M = {}

local fileops = require("fileops")

---@param opts LangInjectorOptionsType
function M.setup(opts)
	local group = vim.api.nvim_create_augroup("LangInjections", { clear = true })
	vim.api.nvim_create_autocmd("BufEnter", {
		group = group,
		callback = function()
			M.apply(vim.api.nvim_get_current_buf())
		end,
	})

	M.patterns = fileops.load()
end

---creates a floating window that is editable and lists the patterns
function M.list_patterns() end

M.add_pattern = require("add_pattern")

---@param bufnr number
function M.apply(bufnr)
	local ft = vim.bo[bufnr].filetype
	local lang = vim.treesitter.language.get_lang(ft)
	if not lang then
		return
	end
end

return M
