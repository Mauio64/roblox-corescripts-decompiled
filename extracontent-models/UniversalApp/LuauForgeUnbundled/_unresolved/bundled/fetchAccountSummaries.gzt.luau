local module = require("@luauforge/bundled/gyV")

require("@luauforge/bundled/gzk")

local function nonEmptyString(value)
	if typeof(value) == "string" and value ~= "" then
		return value
	end

	return nil
end

local function toUserNames(p2)
	if typeof(p2) ~= "table" then
		return nil
	end

	local name = p2.name

	if typeof(name) ~= "string" or name == "" then
		name = nil
	end

	if name == nil then
		return nil
	end

	local displayName = p2.displayName

	if typeof(displayName) ~= "string" or displayName == "" then
		displayName = nil
	end

	return {
		username = name,
		displayName = displayName or name
	}
end

local function distinctValidUserIds(items)
	local set = {}
	local result = {}

	for k, item in items do
		local v5 = typeof(item) == "number" and item > 0 and item <= 9007199254740992 and item % 1 == 0

		if not v5 or set[item] then
			continue
		end

		set[item] = true
		table.insert(result, item)
	end

	return result
end

local function headshotUrlFor(p2, p3)
	local getHeadshotUrl = p2.getHeadshotUrl

	if getHeadshotUrl == nil then
		return nil
	end

	local success, result = pcall(getHeadshotUrl, p3)

	if not success then
		return nil
	end

	if typeof(result) == "string" and result ~= "" then
		return result
	end

	return nil
end

local function lookUpNames(p2, p3)
	local success, result = pcall(p2.getUserById, p3)

	if success then
		return module.resolve(result):andThen(toUserNames, function(): nil
			return nil
		end)
	end

	return module.resolve(nil)
end

local function getStatus(p2, p3): string
	if p2 == 0 then
		return "empty"
	end

	if p3 == p2 then
		return "complete"
	end

	if p3 == 0 then
		return "failed"
	end

	return "partial"
end

local function buildResult(p2, items, p3)
	local v5 = {}
	local count = 0

	for k, item in items do
		local v6 = p3[k]

		if v6 ~= nil then
			count += 1
		end

		local v8 = if v6 then v6.username else nil
		local v9 = if v6 then v6.displayName else nil
		local v10 = string.format("%d", item)
		local getHeadshotUrl = p2.getHeadshotUrl
		local result

		if getHeadshotUrl ~= nil then
			local success
			success, result = pcall(getHeadshotUrl, v10)

			if success then
				if typeof(result) ~= "string" or result == "" then
					result = nil
				end
			else
				result = nil
			end
		end

		v5[k] = { userId = item, username = v8, displayName = v9, headshotUrl = result }
	end

	local count2 = #v5
	return {
		accounts = v5,
		status = count2 == 0 and "empty" or count == count2 and "complete" or count == 0 and "failed" or "partial"
	}
end

local function lookUpAllNames(p2, list)
	local v5 = {}
	local function lookUpBatchFrom(p3)
		if #list < p3 then
			return module.resolve(v5)
		end

		local v6 = {}

		for i = p3, math.min(p3 + 10 - 1, #list) do
			table.insert(v6, lookUpNames(p2, string.format("%d", list[i])):andThen(function(p4)
				v5[i] = p4
			end))
		end

		return module.all(v6):andThen(function()
			return lookUpBatchFrom(p3 + 10)
		end)
	end

	return lookUpBatchFrom(1)
end

local function fetchAccountSummaries(p2, p3)
	local v5 = distinctValidUserIds(p2)
	local v6 = {}
	local function lookUpBatchFrom(p4)
		if #v5 < p4 then
			return module.resolve(v6)
		end

		local v7 = {}

		for i = p4, math.min(p4 + 10 - 1, #v5) do
			table.insert(v7, lookUpNames(p3, string.format("%d", v5[i])):andThen(function(p5)
				v6[i] = p5
			end))
		end

		return module.all(v7):andThen(function()
			return lookUpBatchFrom(p4 + 10)
		end)
	end

	return lookUpBatchFrom(1):andThen(function(p4)
		return buildResult(p3, v5, p4)
	end)
end

return fetchAccountSummaries
