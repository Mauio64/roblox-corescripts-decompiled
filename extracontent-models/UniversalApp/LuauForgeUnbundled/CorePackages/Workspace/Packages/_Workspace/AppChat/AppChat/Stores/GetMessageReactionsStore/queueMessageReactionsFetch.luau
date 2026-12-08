local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Promise")

local FIntAppChatReactionsRefetchDebounceMs = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FIntAppChatReactionsRefetchDebounceMs")
local fetchMessageReactions = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetMessageReactionsStore/fetchMessageReactions")

local v5 = {}

local function fetchBatch(p2, list)
	v5[p2] = nil

	local v6 = {}

	for i = 1, #list, 20 do
		local v7 = math.min(i + 20 - 1, #list)
		table.insert(v6, fetchMessageReactions(p2, table.move(list, i, v7, 1, {})))
	end

	return Promise.all(v6)
end

local function queueMessageReactionsFetch(p2, p3)
	local v6 = v5[p2]

	if v6 == nil then
		local v7 = {}
		v6 = {
			messageIds = v7,
			promise = Promise.new(function(callback)
				task.delay(FIntAppChatReactionsRefetchDebounceMs / 1000, callback)
			end):andThen(function()
				return fetchBatch(p2, v7)
			end)
		}

		v5[p2] = v6
	end

	if not table.find(v6.messageIds, p3) then
		table.insert(v6.messageIds, p3)
	end

	return v6.promise
end

return queueMessageReactionsFetch
