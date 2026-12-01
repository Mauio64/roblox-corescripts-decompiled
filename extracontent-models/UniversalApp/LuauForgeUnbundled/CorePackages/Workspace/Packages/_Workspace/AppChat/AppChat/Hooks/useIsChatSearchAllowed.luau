local useAppPolicy = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useAppPolicy")
local useIsChatEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useIsChatEnabled")

return function()
	local v5 = useAppPolicy(function(p2)
		return p2.getChatHeaderSearch()
	end)

	local v6 = useIsChatEnabled()

	return v5 and v6 or false
end
