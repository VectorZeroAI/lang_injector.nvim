local M = {}

require("types")

local FILENAME = ".lang_injections.json"
local function path()
	return vim.loop.cwd() .. FILENAME
end

---@return PatternJson[]
function M.load()
	local path = path()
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
function M.save(patterns)
	local f = io.open(path())
	if not f then
		vim.notify("lang-injections: cannot write " .. M.path(), vim.log.levels.ERROR)
		return
	end
	f:write(vim.json.encode(patterns))
	f:close()
end

return M
