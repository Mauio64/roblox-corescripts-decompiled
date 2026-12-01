local ExpChat = script:FindFirstAncestor("ExpChat")
local parent = ExpChat.Parent

local Players = game:GetService("Players")

local IxpServiceWrapper = require(parent.IxpServiceWrapper)
local IXPServiceWrapper = IxpServiceWrapper.IXPServiceWrapper
local isUserChatEnabled = require(ExpChat.isUserChatEnabled)

local defineFastString = game:DefineFastString(
	"ExpChatStickyTabsIxpLayer",
	"User.Communication.SwitchChatTab.HasChatAccess.UserId"
)

local flag = false

local function logStickyTabsExposure(p: string, p2: string?)
	if flag or p == p2 then
		return
	end

	local localPlayer = Players.LocalPlayer

	if localPlayer == nil or not isUserChatEnabled(localPlayer.ChatAvailabilityStatus) then
		return
	end

	flag = true
	IXPServiceWrapper:LogFlagLinkedUserLayerExposure(defineFastString)
end

return logStickyTabsExposure
