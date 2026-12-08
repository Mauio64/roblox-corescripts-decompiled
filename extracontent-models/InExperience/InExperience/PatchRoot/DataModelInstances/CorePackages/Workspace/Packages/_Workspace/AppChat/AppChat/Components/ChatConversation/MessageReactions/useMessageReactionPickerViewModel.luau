local AppChat = script:FindFirstAncestor("AppChat")
local parent = AppChat.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)
local Reactions = require(parent.Reactions)
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)

local Constants = require(AppChat.Stores.GetEmojiSetsStore.Constants)
local GetEmojiSetsStore = require(AppChat.Stores.GetEmojiSetsStore)
local GetMessageReactionPickerStore = require(AppChat.Stores.GetMessageReactionPickerStore)
local GetMessageReactionsViewModelStore = require(AppChat.Stores.GetMessageReactionsViewModelStore)
local sendMessageReaction = require(AppChat.Stores.GetMessageReactionsStore.sendMessageReaction)
local ReactionTelemetryConstants = require(script.Parent.ReactionTelemetryConstants)
local getViewerEmoteId = require(script.Parent.getViewerEmoteId)
local useReactionTelemetry = require(script.Parent.useReactionTelemetry)

local ClickAction = ReactionTelemetryConstants.ClickAction
local Component = ReactionTelemetryConstants.Component
local EventType = ReactionTelemetryConstants.EventType
local ReactionSource = ReactionTelemetryConstants.ReactionSource

local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide

local function useViewerReactionType(messageId: string)
	local v = React.useMemo(function()
		local displayReactions = GetMessageReactionsViewModelStore(false).getDisplayReactions(messageId)
		return (Signals.createComputed(function(p)
			for _, v in displayReactions(p) do
				if v.has_user_reacted then
					return GetEmojiSetsStore(p).getReactionType(v.emote_id, p)
				end
			end

			return nil
		end))
	end, { messageId })
	SignalsReact.useSignalState(v)
	return v(false)
end

local function useMessageReactionPickerViewModel(data, isOpen: boolean, anchorRef)
	local v = Foundation.Hooks.useTokens()
	local messageReactionPickerStore = GetMessageReactionPickerStore(false)
	local conversationId = data.conversationId
	local messageId = data.messageId

	local v2 = useReactionTelemetry(conversationId, messageId)

	React.useEffect(function()
		if isOpen then
			v2(EventType.Show, Component.ReactionBar, nil, { open_source = data.openSource })
		end
	end, { data, isOpen })

	local onDismiss = React.useCallback(function()
		if messageReactionPickerStore.getOpenPicker(false) == nil then
			return
		end

		v2(EventType.Dismiss, Component.ReactionBar)
		messageReactionPickerStore.closePicker()
	end, { messageReactionPickerStore, v2 })

	local v3 = useViewerReactionType(messageId)
	local selectedReactions = React.useMemo(function()
		if v3 == nil then
			return nil
		end

		local set = {}
		set[v3] = true
		return set
	end, { v3 })

	local v4 = {
		isOpen = isOpen,
		anchorRef = anchorRef,
		onReactionSelected = React.useCallback(function(p, _: Vector2)
			messageReactionPickerStore.closePicker()

			local emojiSetsStore = GetEmojiSetsStore(false)
			local v4 = p == v3
			local v5

			if not v4 then
				v5 = emojiSetsStore.getEmoteId(p, false)
			end

			if not v4 and v5 == nil then
				return
			end

			local viewerEmoteId = getViewerEmoteId(messageId)
			sendMessageReaction(conversationId, messageId, v5)
			local action

			if v4 then
				action = ClickAction.RemoveExisting
			elseif viewerEmoteId == nil then
				action = ClickAction.AttachNew
			else
				action = ClickAction.ReplaceExisting
			end

			v2(EventType.Click, Component.ReactionEmoji, v5 or viewerEmoteId, { action = action })

			if v4 then
				v2(EventType.Remove, Component.ReactionEmoji, viewerEmoteId, {
					reaction_source = ReactionSource.ReactionBar
				})
			else
				v2(EventType.Sent, Component.ReactionEmoji, v5, {
					reaction_source = ReactionSource.ReactionBar,
					previous_reaction_emoji_id = viewerEmoteId
				})
			end
		end, { messageReactionPickerStore, conversationId, messageId, v3, v2 }),
		onDismiss = onDismiss,
		reactions = Constants.PICKER_REACTION_ORDER,
		reactionSize = Reactions.Enums.ReactionSize.Medium,
		selectedReactions = selectedReactions,
		side = { position = PopoverSide.Top, offset = v.Size.Size_300 },
		align = 0
	}
	local align

	if data.isIncoming then
		align = PopoverAlign.Start
	else
		align = PopoverAlign.End
	end

	v4.align = align
	return v4
end

return useMessageReactionPickerViewModel
