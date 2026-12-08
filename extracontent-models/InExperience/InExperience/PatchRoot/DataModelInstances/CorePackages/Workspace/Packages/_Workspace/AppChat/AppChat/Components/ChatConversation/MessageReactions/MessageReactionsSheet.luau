local AppChat = script:FindFirstAncestor("AppChat")
local parent = AppChat.Parent
local UserInputService = game:GetService("UserInputService")

local LocalUserIdStore = require(parent.LocalUserIdStore)
local localUserIdStore = LocalUserIdStore.LocalUserIdStore
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local React = require(parent.React)
local ReactionsUserList = require(parent.ReactionsUserList)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)

local BackHandlerContext = require(AppChat.Contexts.BackHandlerContext)
local Enums = require(AppChat.MessageData.Enums)
local GetConversationMessageStore = require(AppChat.Stores.GetConversationMessageStore)
local GetMessageReactionsSheetStore = require(AppChat.Stores.GetMessageReactionsSheetStore)
local sendMessageReaction = require(AppChat.Stores.GetMessageReactionsStore.sendMessageReaction)
local ReactionTelemetryConstants = require(script.Parent.ReactionTelemetryConstants)
local getViewerEmoteId = require(script.Parent.getViewerEmoteId)
local useReactionTelemetry = require(script.Parent.useReactionTelemetry)
local useSheetUserReactions = require(script.Parent.useSheetUserReactions)

local Component = ReactionTelemetryConstants.Component
local EventType = ReactionTelemetryConstants.EventType
local ReactionSource = ReactionTelemetryConstants.ReactionSource

local function closeSheet()
	GetMessageReactionsSheetStore(false).closeSheet()
end

local function OpenSheet(p)
	local userReactions = useSheetUserReactions(p.messageId)
	local localUserId = SignalsReact.useSignalState(localUserIdStore.getCurrentUserId)
	local v = useLocalization({
		title = "Feature.Chat.Label.Reactions",
		removeHint = UserInputService.TouchEnabled and not UserInputService.MouseEnabled and "Feature.Chat.Label.TapToRemove" or "Feature.Chat.Label.SelectToRemove"
	})

	local v2 = React.useMemo(function()
		return Signals.createComputed(function(p2): boolean
			local message = GetConversationMessageStore(false).getMessage(p.messageId, p2)
			return message == nil or message.visibility == Enums.MessageVisibility.Hidden
		end)
	end, { p.messageId })
	local v3 = SignalsReact.useSignalState(v2)

	local v4 = React.useContext(BackHandlerContext)
	React.useLayoutEffect(function()
		return v4(closeSheet)
	end, { v4 })

	local v5 = useReactionTelemetry(p.conversationId, p.messageId)

	React.useEffect(function()
		v5(EventType.Show, Component.WhoReactedList)
	end, {})

	local onRemoveReaction = React.useCallback(function()
		local viewerEmoteId = getViewerEmoteId(p.messageId)
		sendMessageReaction(p.conversationId, p.messageId, nil)
		v5(EventType.Remove, Component.ReactionEmoji, viewerEmoteId, {
			reaction_source = ReactionSource.WhoReactedList
		})
	end, { p.conversationId, p.messageId, v5 })

	local createElement = React.createElement
	local reactionsUserListSheet = ReactionsUserList.ReactionsUserListSheet
	local v6 = {
		title = v.title,
		userReactions = userReactions,
		localUserId = 0,
		tapToRemoveText = 0,
		onRemoveReaction = 0,
		onClose = 0
	}

	if v3 then
		localUserId = nil
	end

	v6.localUserId = localUserId
	v6.tapToRemoveText = v.removeHint
	v6.onRemoveReaction = onRemoveReaction
	v6.onClose = closeSheet
	return createElement(reactionsUserListSheet, v6)
end

local function MessageReactionsSheet()
	local v = SignalsReact.useSignalState(GetMessageReactionsSheetStore(false).getOpenSheet)

	if v == nil then
		return nil
	end

	return React.createElement(OpenSheet, {
		key = v.messageId,
		conversationId = v.conversationId,
		messageId = v.messageId
	})
end

return React.memo(MessageReactionsSheet)
