local module = require("@game/CorePackages/Workspace/Packages/_Workspace/ToastNotification/ToastNotification/type")

local fFlagAppChatEnableReactions = require("@game/CorePackages/Workspace/Packages/_Workspace/ToastNotification/SharedFlags").FFlagAppChatEnableReactions

local notificationTypeEnum = module.NotificationTypeEnum

local v5 = {
	ChatMessageGroup = { notificationTypeEnum.ChatNewMessage, notificationTypeEnum.SquadInvitation },
	ChatLandingNotificationsGroup = {
		notificationTypeEnum.ChatNewMessage,
		notificationTypeEnum.SquadInvitation,
		notificationTypeEnum.SquadStartPartyPrompt,
		notificationTypeEnum.SquadNudgeInvite
	},
	SquadNudgeInviteGroup = { notificationTypeEnum.SquadNudgeInvite },
	SquadStartPartyPromptGroup = { notificationTypeEnum.SquadStartPartyPrompt }
}

if fFlagAppChatEnableReactions then
	table.insert(v5.ChatMessageGroup, notificationTypeEnum.ChatMessageReaction)
	table.insert(v5.ChatLandingNotificationsGroup, notificationTypeEnum.ChatMessageReaction)
end

return v5
