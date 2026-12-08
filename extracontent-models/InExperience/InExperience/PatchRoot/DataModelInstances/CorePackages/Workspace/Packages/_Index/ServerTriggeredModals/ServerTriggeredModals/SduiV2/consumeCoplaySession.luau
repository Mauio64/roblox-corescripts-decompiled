local parent = script:FindFirstAncestor("ServerTriggeredModals").Parent

local MessageBus = require(parent.MessageBus)
local messageBus = MessageBus.MessageBus
local t = require(parent.t)

local v = {
	mid = messageBus.getMessageId("CoplaySession", "statusChanged"),
	validateParams = t.strictInterface({ universeId = t.string, isCoplaySession = t.boolean })
}

local function consumeCoplaySession(p: string): boolean
	local success, result = pcall(messageBus.getLast, v)

	if not success or result == nil or result.isCoplaySession ~= true then
		return false
	end

	messageBus.publish(v, { universeId = result.universeId, isCoplaySession = false })

	return result.universeId == p
end

return consumeCoplaySession
