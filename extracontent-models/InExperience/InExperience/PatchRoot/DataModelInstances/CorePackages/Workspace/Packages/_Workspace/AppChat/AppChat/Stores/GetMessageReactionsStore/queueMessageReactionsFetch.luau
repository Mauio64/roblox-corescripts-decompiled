local AppChat = script:FindFirstAncestor("AppChat")
local parent = AppChat.Parent

local Promise = require(parent.Promise)

local FIntAppChatReactionsRefetchDebounceMs = require(AppChat.Flags.FIntAppChatReactionsRefetchDebounceMs)
local fetchMessageReactions = require(script.Parent.fetchMessageReactions)

local v = {}

local function fetchBatch(p: string, list)
	v[p] = nil

	local v2 = {}

	for i = 1, #list, 20 do
		local v3 = math.min(i + 20 - 1, #list)
		table.insert(v2, fetchMessageReactions(p, table.move(list, i, v3, 1, {})))
	end

	return Promise.all(v2)
end

local function queueMessageReactionsFetch(p: string, p2: string)
	local v2 = v[p]

	if v2 == nil then
		local messageIds = {}
		v2 = {
			messageIds = messageIds,
			promise = Promise.new(function(callback)
				task.delay(FIntAppChatReactionsRefetchDebounceMs / 1000, callback)
			end):andThen(function()
				return fetchBatch(p, messageIds)
			end)
		}

		v[p] = v2
	end

	if not table.find(v2.messageIds, p2) then
		table.insert(v2.messageIds, p2)
	end

	return v2.promise
end

return queueMessageReactionsFetch
