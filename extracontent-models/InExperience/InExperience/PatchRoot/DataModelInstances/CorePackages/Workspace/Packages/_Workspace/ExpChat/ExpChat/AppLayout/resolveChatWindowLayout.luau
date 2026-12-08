local ExpChat = script:FindFirstAncestor("ExpChat")
local parent = ExpChat.Parent
local ExpChatShared = require(parent.ExpChatShared)
local Config = require(ExpChat.Config)
local ChatLayoutOffsetsReset = require(ExpChat.Actions.ChatLayoutOffsetsReset)

local ChatWindowLayoutCounters = require(script.Parent.ChatWindowLayoutCounters)
require(script.Parent.ChatWindowLayoutRules)

local set = {}

local function reportFailure(p: string, p2)
	local formatted = `{p}:{p2}`

	if not set[formatted] then
		set[formatted] = true
		ChatWindowLayoutCounters.reportFailed(p, p2)
	end
end

local function resetToDefaults() -- 2 equivalent calls inferred from this helper
	Config.resetToDefaults()
	local store = ExpChatShared.context.store

	if store then
		store:dispatch(ChatLayoutOffsetsReset())
	end
end

local function matches(p, p2): boolean
	for k, v in p.match do
		if k == "developer" then
			for k2, v2 in v do
				local v3 = p2.developer[k2]
				local v4

				if type(v2) == "function" then
					v4 = v2(v3)
				else
					v4 = v3 == v2
				end

				if not v4 then
					return false
				end
			end
		else
			local v2 = p2[k]
			local v3

			if type(v) == "function" then
				v3 = v(v2)
			else
				v3 = v2 == v
			end

			if not v3 then
				return false
			end
		end
	end

	return true
end

local function findActiveRule(p, items)
	for _, item in items do
		local success, result = pcall(matches, item, p)

		if success then
			if result then
				local success2, result2 = pcall(item.isActive, p)

				if success2 then
					if result2 then
						return item
					end
				else
					local name = item.name
					local formatted = `{name}:isActive`

					if not set[formatted] then
						set[formatted] = true
						ChatWindowLayoutCounters.reportFailed(name, "isActive")
					end
				end
			end
		else
			local name = item.name
			local formatted = `{name}:match`

			if not set[formatted] then
				set[formatted] = true
				ChatWindowLayoutCounters.reportFailed(name, "match")
			end
		end
	end

	return nil
end

return function(p, p2, p3)
	local activeRule = findActiveRule(p, p2)

	if activeRule == p3 then
		return activeRule
	end

	resetToDefaults() -- inferred equivalent call

	if activeRule == nil then
		return nil
	end

	if pcall(activeRule.applyLayout, p) then
		return activeRule
	end

	resetToDefaults() -- inferred equivalent call
	local name = activeRule.name
	local formatted = `{name}:applyLayout`

	if not set[formatted] then
		set[formatted] = true
		ChatWindowLayoutCounters.reportFailed(name, "applyLayout")
	end

	return nil
end
