local M = {}

require("types")

local FILENAME = ".lang_injections.json"

---@return PatternJson[]
function M.load()
	local path = vim.loop.cwd() .. FILENAME
	local f = io.open(path, "r")
	if not f then
		return {}
	end
	local content = f:read("*a")
	f:close()

	local ok, decoded = pcall(vim.json.decode, content)
	if ok and type(decoded) == "table" then
		return decoded
	else
		vim.notify("lang-injections: bad JSON in " .. path, vim.log.levels.WARN)
		return {}
	end
end

---@param patterns PatternJson[]
function M.save(patterns) end

return M
