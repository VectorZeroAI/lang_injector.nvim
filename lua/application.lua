---@param bufnr number
---@param pattern TreesitterPatternJson
---@return nil
local function apply_treesitter(bufnr, lang, pattern)
	local query = ";; extends\n" .. pattern.treesitter_query
	local ok, err = pcall(vim.treesitter.query.set, lang, "injections", query)
	-- TODO: FINISH
	if not ok then
		vim.notify("lang injections: " .. tostring(err), vim.log.levels.WARN)
	end
end

---@param bufnr number
---@param pattern RegexPatternJson
---@return nil
local function apply_regex(bufnr, pattern)
	-- TODO: FINISH
end

---@param bufnr number
---@param patterns PatternJson[]
local function apply(bufnr, patterns)
	local ok, parser = pcall(vim.treesitter.get_parser, bufnr)
	if not ok or not parser then
		return
	end
	local lang = parser:lang()

	for _, pattern in ipairs(patterns) do
		if vim.bo[bufnr].filetype ~= pattern.filetype or pattern.filetype ~= "ALL" then
			goto continue
		end

		if pattern.treesitter_query ~= nil then
			---@diagnostic disable-next-line: param-type-mismatch
			apply_treesitter(bufnr, lang, pattern)
			goto continue
		end

		if pattern.regex ~= nil then
			---@diagnostic disable-next-line: param-type-mismatch
			apply_regex(bufnr, pattern)
			goto continue
		end
		-- FIXME: ERROR OUT OF HERE

		::continue::
	end
end

return apply
