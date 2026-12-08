local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")
local Reactions = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Reactions")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SignalsReact")

local Constants = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetEmojiSetsStore/Constants")
local GetEmojiSetsStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetEmojiSetsStore")
local GetMessageReactionPickerStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetMessageReactionPickerStore")
local GetMessageReactionsViewModelStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetMessageReactionsViewModelStore")
local sendMessageReaction = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetMessageReactionsStore/sendMessageReaction")
local ReactionTelemetryConstants = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/MessageReactions/ReactionTelemetryConstants")
local getViewerEmoteId = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/MessageReactions/getViewerEmoteId")
local useReactionTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/MessageReactions/useReactionTelemetry")

local clickAction = ReactionTelemetryConstants.ClickAction
local component = ReactionTelemetryConstants.Component
local eventType = ReactionTelemetryConstants.EventType
local reactionSource = ReactionTelemetryConstants.ReactionSource

local popoverAlign = Foundation.Enums.PopoverAlign
local popoverSide = Foundation.Enums.PopoverSide

local function useViewerReactionType(messageId)
	local v5 = React.useMemo(function()
		local displayReactions = GetMessageReactionsViewModelStore(false).getDisplayReactions(messageId)
		return Signals.createComputed(function(p2)
			for k, v6 in displayReactions(p2) do
				if v6.has_user_reacted then
					return GetEmojiSetsStore(p2).getReactionType(v6.emote_id, p2)
				end
			end

			return nil
		end)
	end, { messageId })
	SignalsReact.useSignalState(v5)
	return v5(false)
end

local function useMessageReactionPickerViewModel(data, p2, p3)
	local v5 = Foundation.Hooks.useTokens()
	local v6 = GetMessageReactionPickerStore(false)
	local conversationId = data.conversationId
	local messageId = data.messageId

	local v7 = useReactionTelemetry(conversationId, messageId)

	React.useEffect(function()
		if p2 then
			v7(eventType.Show, component.ReactionBar, nil, {
				open_source = data.openSource
			})
		end
	end, { data, p2 })

	local v8 = React.useCallback(function()
		if v6.getOpenPicker(false) == nil then
			return
		end

		v7(eventType.Dismiss, component.ReactionBar)
		v6.closePicker()
	end, { v6, v7 })

	local v9 = useViewerReactionType(messageId)
	local v10 = React.useMemo(function()
		if v9 == nil then
			return nil
		end

		local set = {}
		set[v9] = true
		return set
	end, { v9 })

	local v11 = {
		isOpen = p2,
		anchorRef = p3,
		onReactionSelected = React.useCallback(function(p4, p5)
			v6.closePicker()

			local v12 = GetEmojiSetsStore(false)
			local v13 = p4 == v9
			local v14 = if not v13 then v12.getEmoteId(p4, false) else nil

			if not v13 and v14 == nil then
				return
			end

			local v15 = getViewerEmoteId(messageId)
			sendMessageReaction(conversationId, messageId, v14)
			local v16

			if v13 then
				v16 = clickAction.RemoveExisting
			else
				v16 = if v15 == nil then clickAction.AttachNew else clickAction.ReplaceExisting
			end

			v7(eventType.Click, component.ReactionEmoji, v14 or v15, { action = v16 })

			if v13 then
				v7(eventType.Remove, component.ReactionEmoji, v15, {
					reaction_source = reactionSource.ReactionBar
				})
			else
				v7(eventType.Sent, component.ReactionEmoji, v14, {
					reaction_source = reactionSource.ReactionBar,
					previous_reaction_emoji_id = v15
				})
			end
		end, { v6, conversationId, messageId, v9, v7 }),
		onDismiss = v8,
		reactions = Constants.PICKER_REACTION_ORDER,
		reactionSize = Reactions.Enums.ReactionSize.Medium,
		selectedReactions = v10,
		side = { position = popoverSide.Top, offset = v5.Size.Size_300 },
		align = 0
	}
	local v12 = if data.isIncoming then popoverAlign.Start else popoverAlign.End
	v11.align = v12
	return v11
end

return useMessageReactionPickerViewModel
