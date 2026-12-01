local AppChat = script:FindFirstAncestor("AppChat")
local parent = AppChat.Parent

local SharedFlags = require(parent.SharedFlags)
local FFlagFriendsCallingClientGate_DEV = SharedFlags.FFlagFriendsCallingClientGate_DEV

local Logger = require(AppChat.Logger)

local function startConversationCall(conversationId: string)
	if not FFlagFriendsCallingClientGate_DEV then
		return
	end

	local FriendsCallingService = game:GetService("FriendsCallingService")
	local success, result = pcall(function()
		FriendsCallingService:StartCall({ conversationId = conversationId })
	end)

	if not success then
		Logger:debug(`FriendsCallingService:StartCall failed: {tostring(result)}`)
	end
end

return startConversationCall
