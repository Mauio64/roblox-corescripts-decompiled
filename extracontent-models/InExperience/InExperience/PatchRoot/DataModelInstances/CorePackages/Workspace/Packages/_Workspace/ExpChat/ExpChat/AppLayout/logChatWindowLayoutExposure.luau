local ExpChat = script:FindFirstAncestor("ExpChat")
local parent = ExpChat.Parent

local Players = game:GetService("Players")

local IxpServiceWrapper = require(parent.IxpServiceWrapper)
local IXPServiceWrapper = IxpServiceWrapper.IXPServiceWrapper
local isUserChatEnabled = require(ExpChat.isUserChatEnabled)

local set = {}

local function logChatWindowLayoutExposure(p: string)
	if set[p] then
		return
	end

	local localPlayer = Players.LocalPlayer

	if localPlayer == nil or not isUserChatEnabled(localPlayer.ChatAvailabilityStatus) then
		return
	end

	set[p] = true
	IXPServiceWrapper:LogFlagLinkedUserLayerExposure(p)
end

return logChatWindowLayoutExposure
