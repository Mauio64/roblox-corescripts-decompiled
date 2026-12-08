local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local CallPip = require(CorePackages.Workspace.Packages.FriendsCalling.CallPip)
local CallPipDisplayOrder = require(CorePackages.Workspace.Packages.FriendsCalling.CallPipDisplayOrder)
local FFlagFriendsCallingCallPip = require(CorePackages.Workspace.Packages.FriendsCalling.FFlagFriendsCallingCallPip)

local FriendsCallingExternalContext = require(CorePackages.Workspace.Packages.FriendsCalling.FriendsCallingExternalContext)

local VoiceCallReceivedEventReceiver = require(CorePackages.Workspace.Packages.FriendsCalling.VoiceCallReceivedEventReceiver)

local friendsCalling = Instance.new("Folder")
friendsCalling.Name = "FriendsCalling"
friendsCalling.Parent = CoreGui

local host = {
	displayOrder = CallPipDisplayOrder.InExperience,
	isInExperience = true,
	followsAppColorMode = false
}
local callPip

if FFlagFriendsCallingCallPip then
	local robloxGui = CoreGui:WaitForChild("RobloxGui")
	local VoiceChatServiceManager = require(robloxGui.Modules.VoiceChat.VoiceChatServiceManager)
	local default = VoiceChatServiceManager.default

	local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
	local onOpenChat

	if SharedFlags.GetFFlagEnableAppChatInExperience() then
		local openConversationRequestSignal = require(CorePackages.Workspace.Packages.AppChat.openConversationRequestSignal)
		local SocialCommon = require(CorePackages.Workspace.Packages.SocialCommon)
		local chatEntryPointNames = SocialCommon.Enums.ChatEntryPointNames
		onOpenChat = function(p: string)
			openConversationRequestSignal:fire(p, chatEntryPointNames.CallingPip)
		end
	else
		onOpenChat = nil
	end

	local function InExperienceCallPip()
		local tryMuteExperienceVoice = React.useCallback(function(flag: boolean?)
			local v = flag and "FriendsCallingUnmute" or nil
			local micManager = default:GetMicManager()

			if micManager and not micManager:HasConsumer("voice_chat") and micManager:GetConsumerCount() > 0 then
				if micManager.localMuted == false then
					micManager:SetMicActiveForAllConsumers(false, v)
				end
			else
				if default.service ~= nil and default.localMuted == false then
					default:ToggleMic(v)
				end

				if micManager and micManager.localMuted ~= nil and micManager:GetConsumerCount() > 1 then
					micManager:SetMicActiveForAllConsumers(false)
				end
			end
		end, {})
		local v = React.useMemo(function()
			return { tryMuteExperienceVoice = tryMuteExperienceVoice, onOpenChat = onOpenChat }
		end, { tryMuteExperienceVoice })

		return React.createElement(FriendsCallingExternalContext.Context.Provider, { value = v }, {
			CallPip = React.createElement(CallPip, { host = host })
		})
	end

	callPip = React.createElement(InExperienceCallPip)
end

ReactRoblox.createRoot(friendsCalling):render(React.createElement(React.Fragment, nil, {
	CallPip = callPip,
	VoiceCallReceivedEventReceiver = React.createElement(VoiceCallReceivedEventReceiver)
}))
