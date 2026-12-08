local HttpService = game:GetService("HttpService")

local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Cryo")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")
local ToastNotification = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/ToastNotification")
local default = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/ToastNotificationsProtocol").ToastNotificationProtocol.default

local notificationGroups = ToastNotification.NotificationGroups

local useIsChatEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useIsChatEnabled")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Localization").Hooks.useLocalization
local shouldHideFriendsChatToast = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/EventReceivers/shouldHideFriendsChatToast")

local lifecycleEvents = ToastNotification.LifecycleEvents
local notificationTypeEnum = ToastNotification.ToastNotificationTypeModule.NotificationTypeEnum
local showNotificationSnoozeMenuSignal = ToastNotification.Signals.ShowNotificationSnoozeMenuSignal
local dismissNotificationSnoozeMenuSignal = ToastNotification.Signals.DismissNotificationSnoozeMenuSignal

local UniversalAppPolicy = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/UniversalAppPolicy")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SharedFlags")
local getFFlagAppChatInExpToastSnoozeMenuDismissFix = SharedFlags.GetFFlagAppChatInExpToastSnoozeMenuDismissFix
local fFlagAppChatToastChatTerminologyFixEnabled = SharedFlags.FFlagAppChatToastChatTerminologyFixEnabled
local fFlagAppChatEnableReactions = SharedFlags.FFlagAppChatEnableReactions

local v5 = {
	hideAllChatToasts = false,
	isAppChatVisible = false,
	isInExperience = false,
	navigateToChat = function() end
}

return function(p2)
	local joined = Cryo.Dictionary.join(v5, p2)

	local v6 = useLocalization({
		snoozeDescription = "Feature.Chat.Description.SnoozeDescription",
		snoozeTitle = fFlagAppChatToastChatTerminologyFixEnabled and (UniversalAppPolicy.getAppFeaturePolicies().getCanSeeChatTerminology() and "Feature.Chat.Label.MuteInGameChatToastNotifications" or "Feature.Chat.Label.MuteInGamePartyToastNotifications") or "Feature.Chat.Label.MuteInGameChatToastNotifications"
	})
	local v7

	if getFFlagAppChatInExpToastSnoozeMenuDismissFix() then
		v7 = joined.isAppChatVisible
	else
		v7 = joined.hideAllChatToasts
	end

	local canSeeChatTab = UniversalAppPolicy.getAppFeaturePolicies().getCanSeeChatTab()

	local v8 = useIsChatEnabled()
	local v9 = v7 or not v8

	React.useEffect(function()
		local callback = lifecycleEvents:RegisterCallback(
			lifecycleEvents.ToastEvents.UserAction,
			notificationTypeEnum.ChatNewMessage,
			function(data)
				if
					data
					and data.userActionType == "click"
					and data.notificationData
					and data.visualItem
					and data.visualItem.eventName == "ChatMessageBody"
					and data.visualItem.actionEventParams
				then
					local jsonDecode = HttpService:JSONDecode(data.visualItem.actionEventParams)
					default:dismissNotification(data.notificationData.id)
					joined.navigateToChat(jsonDecode.conversationId)
				end

				if
					data
					and data.userActionType == "click"
					and data.notificationData
					and data.visualItem
					and data.visualItem.eventName == "ChatMessageSnoozeSingleMetaAction"
				then
					showNotificationSnoozeMenuSignal:fire({
						context = "Toast",
						description = v6.snoozeDescription,
						notificationType = notificationGroups.ChatMessageGroup,
						title = v6.snoozeTitle
					})
				end
			end
		)

		return function()
			callback()
		end
	end, { joined.navigateToChat, v6 })

	React.useEffect(function()
		if fFlagAppChatEnableReactions then
			return lifecycleEvents:RegisterCallback(
				lifecycleEvents.ToastEvents.UserAction,
				notificationTypeEnum.ChatMessageReaction,
				function(data)
					if data == nil or data.userActionType ~= "click" or data.visualItem == nil then
						return
					end

					local eventName = data.visualItem.eventName
					local actionEventParams = data.visualItem.actionEventParams

					if
						eventName == "ChatMessageReactionBody"
						and data.notificationData
						and actionEventParams
					then
						local success, result = pcall(
							HttpService.JSONDecode,
							HttpService,
							actionEventParams
						)

						if
							success
							and type(result) == "table"
							and type(result.conversationId) == "string"
						then
							default:dismissNotification(data.notificationData.id)
							joined.navigateToChat(result.conversationId)
						end
					elseif eventName == "ChatMessageReactionSnoozeSingleMetaAction" then
						showNotificationSnoozeMenuSignal:fire({
							context = "Toast",
							description = v6.snoozeDescription,
							notificationType = notificationGroups.ChatMessageGroup,
							title = v6.snoozeTitle
						})
					end
				end
			)
		end

		return nil
	end, { joined.navigateToChat, v6 })

	React.useEffect(function()
		local connection = default:listenToDisplayNotification(function(p3)
			if
				p3.notificationType == notificationTypeEnum.ChatNewMessage
				or fFlagAppChatEnableReactions
				and p3.notificationType == notificationTypeEnum.ChatMessageReaction
			then
				local v10

				if joined.visibleFriendsConversationId == nil then
					v10 = false
				else
					v10 = shouldHideFriendsChatToast(p3, joined.visibleFriendsConversationId)
				end

				if v9 or not canSeeChatTab or v10 then
					default:dismissNotification(p3.notificationId)
				end
			end
		end)

		return function()
			connection:Disconnect()
		end
	end, { v9, canSeeChatTab, joined.visibleFriendsConversationId })

	if getFFlagAppChatInExpToastSnoozeMenuDismissFix() then
		React.useEffect(function()
			if not joined.isAppChatVisible and dismissNotificationSnoozeMenuSignal then
				dismissNotificationSnoozeMenuSignal:fire()
			end
		end, { joined.isAppChatVisible })
	end
end
