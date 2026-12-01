local fFlagFriendsCallingClientGate_DEV = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SharedFlags").FFlagFriendsCallingClientGate_DEV

local Logger = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Logger")

local function startConversationCall(p2)
	if not fFlagFriendsCallingClientGate_DEV then
		return
	end

	local FriendsCallingService = game:GetService("FriendsCallingService")
	local success, result = pcall(function()
		FriendsCallingService:StartCall({ conversationId = p2 })
	end)

	if not success then
		Logger:debug(`FriendsCallingService:StartCall failed: {tostring(result)}`)
	end
end

return startConversationCall
