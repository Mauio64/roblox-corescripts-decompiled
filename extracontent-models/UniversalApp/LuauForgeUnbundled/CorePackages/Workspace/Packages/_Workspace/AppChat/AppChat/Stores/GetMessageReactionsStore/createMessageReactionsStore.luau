require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChatNetworking")
local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/DataHydration")
require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Signals")

local v5 = {}

local function createMessageReactionsStore()
	local dataCache = DataHydration.createDataCache()

	local set = {}

	return {
		getMessageReactions = function(p2, p3)
			return dataCache.getItem(p2).data(p3)
		end,
		hasMessageReactions = function(p2): boolean
			return set[p2] ~= nil and dataCache.getItem(p2).data(false) ~= nil
		end,
		ingestMessageReactions = function(items)
			local v6 = {}

			for k, item in items do
				local id = item.id
				local data = dataCache.getItem(id).data(false)

				local id2 = item.id
				local v7 = {
					reactions = item.reactions or v5,
					pending = 0
				}
				local v8 = if data then data.pending else nil
				v7.pending = v8
				v6[id2] = v7

				set[item.id] = true
			end

			dataCache.replaceItems(v6)
		end,
		setPendingReaction = function(p2, pending)
			local data = dataCache.getItem(p2).data(false)

			if data == nil and pending == nil then
				return
			end

			local replaceItem = dataCache.replaceItem
			local v7 = if data then data.reactions else v5
			replaceItem(p2, { reactions = v7, pending = pending })

			set[p2] = true
		end,
		setConfirmedReactions = function(p2, p3)
			local data = dataCache.getItem(p2).data(false)

			if data == nil then
				return
			end

			dataCache.replaceItem(p2, { reactions = p3, pending = data.pending })
		end,
		evictMessageReactions = function(items)
			for k, item in items do
				local v6 = not (set[item] == nil) and dataCache.getItem(item).data(false) ~= nil

				if v6 then
					dataCache.replaceItem(item, nil)
				end
			end
		end,
		clear = dataCache.clear,
		dispose = dataCache.dispose
	}
end

return createMessageReactionsStore
