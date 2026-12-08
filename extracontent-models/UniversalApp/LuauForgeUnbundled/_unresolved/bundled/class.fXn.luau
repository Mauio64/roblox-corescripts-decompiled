local module = require("@luauforge/bundled/dJT")

local module2 = require("@luauforge/bundled/fXo")

local module3 = require("@luauforge/bundled/fXp")
local module4 = require("@luauforge/bundled/fXq")

local function matchPath(p2, value)
	local v5 = { string.find(value, p2) }

	if #v5 > 0 then
		table.remove(v5, 1)
		table.remove(v5, 1)
		return v5
	end

	return nil
end

local function findMatch(p2, options)
	for i, list in ipairs(options or {}) do
		local v5, v6 = unpack(list)
		local v7 = matchPath(v5, p2)

		if v7 then
			return v6, v7
		end
	end

	return nil
end

local function defaultListKeyMapper(p2)
	return p2 .. "[]"
end

local function resolveUrl(p2, mappings, keymapper, value)
	module.isType(value, "string", "url")
	local v5, v6 = unpack(string.split(value, "?"))
	local match, v7 = findMatch(v5, mappings)

	if type(match) ~= "function" then
		warn("DeepLinkParser: URL not supported: " .. v5)
		return {}
	end

	table.insert(v7, (module2(v6, keymapper)))
	table.insert(v7, p2)
	return match(unpack(v7))
end

function LUAUWEAVE_MODULE_GLOBALS_fXn_preserveCase(value): boolean
	local v5, v6 = unpack(string.split(value, "?"))

	for k, v7 in pairs(module3) do
		if v5 == v7 then
			return true
		end
	end

	return false
end

local class = {}
class.__index = class

function class.new(options, p2)
	local v5 = {
		mappings = options or {},
		keymapper = p2 or defaultListKeyMapper
	}

	setmetatable(v5, class)
	return v5
end

local function parseRawQuery(value, keymapper)
	local v5, v6 = unpack(string.split(value, "?"))
	local rawQuery = {}

	for k, v7 in pairs(module2(v6, keymapper)) do
		rawQuery[string.lower(k)] = v7
	end

	return rawQuery
end

function class.resolve(p2, value, p3)
	if not LUAUWEAVE_MODULE_GLOBALS_fXn_preserveCase(value) then
		if module4 and type(p3) == "table" and string.find(value, "?", 1, true) ~= nil then
			p3 = table.clone(p3)
			p3.rawQuery = parseRawQuery(value, p2.keymapper)
		end

		value = string.lower(value)
	end

	return resolveUrl(p3, p2.mappings, p2.keymapper, value)
end

function class:matches(value): boolean
	local v5 = string.lower(value)
	local v6 = unpack(string.split(v5, "?"))
	return type((findMatch(v6, self.mappings))) == "function"
end

return class
