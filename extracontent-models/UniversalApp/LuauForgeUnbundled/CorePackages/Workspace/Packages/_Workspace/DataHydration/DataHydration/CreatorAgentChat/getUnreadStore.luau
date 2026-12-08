local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/Signals")
local createUnreadStore = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/createUnreadStore")
local getCreatorAgentChatStore = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/getCreatorAgentChatStore")

return Signals.createComputed(function()
	return createUnreadStore(getCreatorAgentChatStore(false))
end)
