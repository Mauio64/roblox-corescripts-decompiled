local UserInputService = game:GetService("UserInputService")

local localUserIdStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/LocalUserIdStore").LocalUserIdStore
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Localization").Hooks.useLocalization
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")
local ReactionsUserList = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/ReactionsUserList")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SignalsReact")

local BackHandlerContext = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Contexts/BackHandlerContext")
local Enums = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/MessageData/Enums")
local GetConversationMessageStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetConversationMessageStore")
local GetMessageReactionsSheetStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetMessageReactionsSheetStore")
local sendMessageReaction = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetMessageReactionsStore/sendMessageReaction")
local ReactionTelemetryConstants = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/MessageReactions/ReactionTelemetryConstants")
local getViewerEmoteId = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/MessageReactions/getViewerEmoteId")
local useReactionTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/MessageReactions/useReactionTelemetry")
local useSheetUserReactions = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/MessageReactions/useSheetUserReactions")

local component = ReactionTelemetryConstants.Component
local eventType = ReactionTelemetryConstants.EventType
local reactionSource = ReactionTelemetryConstants.ReactionSource

local function closeSheet()
	GetMessageReactionsSheetStore(false).closeSheet()
end

local function OpenSheet(p2)
	local v5 = useSheetUserReactions(p2.messageId)
	local v6 = SignalsReact.useSignalState(localUserIdStore.getCurrentUserId)
	local v7 = useLocalization({
		title = "Feature.Chat.Label.Reactions",
		removeHint = UserInputService.TouchEnabled and not UserInputService.MouseEnabled and "Feature.Chat.Label.TapToRemove" or "Feature.Chat.Label.SelectToRemove"
	})

	local v8 = React.useMemo(function()
		return Signals.createComputed(function(p3): boolean
			local message = GetConversationMessageStore(false).getMessage(p2.messageId, p3)
			return message == nil or message.visibility == Enums.MessageVisibility.Hidden
		end)
	end, { p2.messageId })
	local v9 = SignalsReact.useSignalState(v8)

	local v10 = React.useContext(BackHandlerContext)
	React.useLayoutEffect(function()
		return v10(closeSheet)
	end, { v10 })

	local v11 = useReactionTelemetry(p2.conversationId, p2.messageId)

	React.useEffect(function()
		v11(eventType.Show, component.WhoReactedList)
	end, {})

	local v12 = React.useCallback(function()
		local v13 = getViewerEmoteId(p2.messageId)
		sendMessageReaction(p2.conversationId, p2.messageId, nil)
		v11(eventType.Remove, component.ReactionEmoji, v13, {
			reaction_source = reactionSource.WhoReactedList
		})
	end, { p2.conversationId, p2.messageId, v11 })

	local createElement = React.createElement
	local reactionsUserListSheet = ReactionsUserList.ReactionsUserListSheet
	local v13 = {
		title = v7.title,
		userReactions = v5,
		localUserId = 0,
		tapToRemoveText = 0,
		onRemoveReaction = 0,
		onClose = 0
	}

	if v9 then
		v6 = nil
	end

	v13.localUserId = v6
	v13.tapToRemoveText = v7.removeHint
	v13.onRemoveReaction = v12
	v13.onClose = closeSheet
	return createElement(reactionsUserListSheet, v13)
end

local function MessageReactionsSheet()
	local v5 = SignalsReact.useSignalState(GetMessageReactionsSheetStore(false).getOpenSheet)

	if v5 == nil then
		return nil
	end

	return React.createElement(OpenSheet, {
		key = v5.messageId,
		conversationId = v5.conversationId,
		messageId = v5.messageId
	})
end

return React.memo(MessageReactionsSheet)
