local parent = script:FindFirstAncestor("AppChat").Parent

require(parent.AppChatNetworking)
local DataHydration = require(parent.DataHydration)
require(parent.Signals)

local v = {}

local function createMessageReactionsStore()
	local dataCache = DataHydration.createDataCache()

	local set = {}

	local function getMessageReactions(p: string, p2) -- 4 equivalent calls inferred from this helper
		return dataCache.getItem(p).data(p2)
	end

	local function hasMessageReactions(item: string): boolean -- 1 equivalent call inferred from this helper
		return set[item] ~= nil and getMessageReactions(item, false) ~= nil -- inferred equivalent call
	end

	return {
		getMessageReactions = getMessageReactions,
		hasMessageReactions = hasMessageReactions,
		ingestMessageReactions = function(items)
			local v2 = {}

			for _, item in items do
				local messageReactions = getMessageReactions(item.id, false) -- inferred equivalent call
				local id = item.id
				local v3 = {
					reactions = item.reactions or v,
					pending = 0
				}
				local pending

				if messageReactions then
					pending = messageReactions.pending
				end

				v3.pending = pending
				v2[id] = v3

				set[item.id] = true
			end

			dataCache.replaceItems(v2)
		end,
		setPendingReaction = function(p: string, pending)
			local messageReactions = getMessageReactions(p, false) -- inferred equivalent call

			if messageReactions == nil and pending == nil then
				return
			end

			local replaceItem = dataCache.replaceItem
			local reactions

			if messageReactions then
				reactions = messageReactions.reactions
			else
				reactions = v
			end

			replaceItem(p, { reactions = reactions, pending = pending })

			set[p] = true
		end,
		setConfirmedReactions = function(p: string, reactions)
			local messageReactions = getMessageReactions(p, false) -- inferred equivalent call

			if messageReactions == nil then
				return
			end

			dataCache.replaceItem(p, { reactions = reactions, pending = messageReactions.pending })
		end,
		evictMessageReactions = function(items)
			for _, item in items do
				if hasMessageReactions(item) then -- inferred equivalent call
					dataCache.replaceItem(item, nil)
				end
			end
		end,
		clear = dataCache.clear,
		dispose = dataCache.dispose
	}
end

return createMessageReactionsStore
