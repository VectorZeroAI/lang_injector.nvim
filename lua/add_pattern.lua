local M = {}

---@param pattern string
---@param filetype filetype
---@param language string
---@param name string|nil
---@param doc string|nil
---@return nil
function M.add_pattern.regex(pattern, filetype, language, name, doc)
	if not name then
		name = ""
	end

	---@type PatternJson
	local elem = {
		regex = pattern,
		name = name,
		filetype = filetype,
		doc = doc,
		language = language,
	}

	table.insert(M.patterns, elem)
end

---@param pattern_start string
---@param pattern_end string
---@param filetype filetype
---@param language string
---@param name string|nil
---@param doc string|nil
---@return nil
function M.add_pattern.string_literal(pattern_start, pattern_end, filetype, language, name, doc)
	if not name then
		name = ""
	end

	local pattern = string.format("%s(*.?)%s", pattern_start, pattern_end)

	---@type PatternJson
	local elem = {
		regex = pattern,
		name = name,
		language = language,
		filetype = filetype,
		doc = doc,
	}
	table.insert(M.patterns, elem)
end

---@param query string
---@param filetype filetype
---@param name string|nil
---@param doc string|nil
---@return nil
function M.add_pattern.direct_treesitter_querry(query, filetype, name, doc)
	if not name then
		name = ""
	end

	---@type PatternJson
	local elem = {
		treesitter_query = query,
		filetype = filetype,
		name = name,
		doc = doc,
	}
	table.insert(M.patterns, elem)
end

return M
