local DataHydration = script:FindFirstAncestor("DataHydration")
local Signals = require(DataHydration.Parent.Signals)
local createUnreadStore = require(script.Parent.createUnreadStore)
local getCreatorAgentChatStore = require(script.Parent.getCreatorAgentChatStore)

return Signals.createComputed(function()
	return createUnreadStore(getCreatorAgentChatStore(false))
end)
