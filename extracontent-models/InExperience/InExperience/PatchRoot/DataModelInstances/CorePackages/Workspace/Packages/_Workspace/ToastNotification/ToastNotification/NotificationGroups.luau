local parent = script.Parent
local parent2 = parent.Parent
local kind = require(parent.type)

local SharedFlags = require(parent2.SharedFlags)
local FFlagAppChatEnableReactions = SharedFlags.FFlagAppChatEnableReactions

local notificationTypeEnum = kind.NotificationTypeEnum

local NotificationGroups = {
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

if FFlagAppChatEnableReactions then
	table.insert(NotificationGroups.ChatMessageGroup, notificationTypeEnum.ChatMessageReaction)
	table.insert(NotificationGroups.ChatLandingNotificationsGroup, notificationTypeEnum.ChatMessageReaction)
end

return NotificationGroups
