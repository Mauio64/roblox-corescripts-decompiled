local messageBus = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/MessageBus").MessageBus
local t = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/t")

local v5 = {
	mid = messageBus.getMessageId("CoplaySession", "statusChanged"),
	validateParams = t.strictInterface({
		universeId = t.string,
		isCoplaySession = t.boolean
	})
}

local function consumeCoplaySession(p2): boolean
	local success, result = pcall(messageBus.getLast, v5)

	if not success or result == nil or result.isCoplaySession ~= true then
		return false
	end

	messageBus.publish(v5, { universeId = result.universeId, isCoplaySession = false })

	return result.universeId == p2
end

return consumeCoplaySession
