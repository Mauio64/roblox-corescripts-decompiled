local IXPService = game:GetService("IXPService")
local UserInputService = game:GetService("UserInputService")
local AppChat = script:FindFirstAncestor("AppChat")
local parent = AppChat.Parent

local LuauPolyfill = require(parent.LuauPolyfill)
local setTimeout = LuauPolyfill.setTimeout
local React = require(parent.React)
local ReactFocusNavigation = require(parent.ReactFocusNavigation)
local UIBlox = require(parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local Navigation = require(parent.Navigation)
local useNavigation = Navigation.useNavigation
local useGetConversationFromId = require(AppChat.Hooks.useGetConversationFromId)
local Options = require(AppChat.Components.ChatConversation.MessageInteraction.Options)
local OptionsEnum = require(AppChat.Components.ChatConversation.MessageInteraction.OptionsEnum)
local ChatMessageContainerConstants = require(script.Parent.ChatMessageContainerConstants)
local EnumScreens = require(AppChat.EnumScreens)
local Cryo = require(parent.Cryo)
local Foundation = require(parent.Foundation)
local Skeleton = Foundation.Skeleton
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local Style = require(parent.Style)
local GetTextSize = Style.GetTextSize

local RobloxAppHooks = require(parent.RobloxAppHooks)
local useLocalUserId = RobloxAppHooks.useLocalUserId
local Conversation = require(AppChat.Models.Conversation)
local getReplyLabelDescriptor = require(AppChat.Utils.getReplyLabelDescriptor)
require(AppChat.Analytics.EventNames)

local useChatPagePadding = require(AppChat.Contexts.ChatPagePadding.useChatPagePadding)

local Logger = require(script.Parent.Logger)
local NoticeText = require(script.Parent.NoticeText)
local SystemMessage = require(script.Parent.SystemMessage)
local UserProfiles = require(parent.UserProfiles)
local DataHydration = require(parent.DataHydration)
local DataStatus = DataHydration.DataStatus
local useProfileNames = require(AppChat.Hooks.useProfileNames)
local getCombinedNameFromProfileNames = require(AppChat.Users.getCombinedNameFromProfileNames)
local FFlagAppChatUseUserProfileHydration = require(AppChat.Flags.FFlagAppChatUseUserProfileHydration)
local ChatConversationTelemetryEvents = require(AppChat.Components.ChatConversation.ChatConversationTelemetryEvents)
local ChatConversationTelemetryLayer = require(AppChat.Telemetry.Layers.ChatConversationTelemetryLayer)
local GlobalLongPressSignal = require(AppChat.Components.ChatConversation.Utils.GlobalLongPressSignal)
local MessageFtuxTooltip = require(script.Parent.MessageFtuxTooltip)
local messageFtuxTooltip = MessageFtuxTooltip.MessageFtuxTooltip
local MessageFtuxTooltipVariant = MessageFtuxTooltip.MessageFtuxTooltipVariant
local MessageFtuxTooltipDismissSignal = MessageFtuxTooltip.MessageFtuxTooltipDismissSignal
local SwipeDirection = require(AppChat.Enums.SwipeDirection)

local getFFlagDebugAppChat = require(AppChat.Flags.getFFlagDebugAppChat)
local GetReplyingToStore = require(AppChat.Stores.GetReplyingToStore)

local useReplyingToMessageDispatch = require(AppChat.Components.ChatConversation.MessageInteraction.ReplyingContext.useReplyingToMessageDispatch)
local FFlagAppChatSignalsReplyStore = require(AppChat.Flags.FFlagAppChatSignalsReplyStore)
local FFlagAppChatMessageModelOnDemand = require(AppChat.Flags.FFlagAppChatMessageModelOnDemand)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local useTelemetry = require(AppChat.Telemetry.useTelemetry)
local createTelemetryEmitter = require(AppChat.Telemetry.createTelemetryEmitter)
local InteractionFeedback = require(parent.InteractionFeedback)
local useTriggerFeedback = InteractionFeedback.useTriggerFeedback
local HapticFeedback = require(AppChat.Utils.HapticFeedback)
local HapticFeedbackContext = HapticFeedback.HapticFeedbackContext
local HapticFeedback2 = require(AppChat.Utils.HapticFeedback)
local HapticFeedbackType = HapticFeedback2.HapticFeedbackType
local useSwipeGesture = require(AppChat.Hooks.useSwipeGesture)

local UserTile = require(parent.UserTile)
local userTile = UserTile.UserTile
local UserTile2 = require(parent.UserTile)
local LayoutMode = UserTile2.LayoutMode
local Foundation2 = require(parent.Foundation)
local UserPresence = Foundation2.Enums.UserPresence

local FFlagAppChatEnableMessageContextMenu = require(AppChat.Flags.FFlagAppChatEnableMessageContextMenu)
local FFlagAppChatConsoleFocusFixes = require(AppChat.Flags.FFlagAppChatConsoleFocusFixes)
local FFlagAppChatAlignAvatarToMessageGroupBottom = require(AppChat.Flags.FFlagAppChatAlignAvatarToMessageGroupBottom)
local useDescendantSelected = require(script.Parent.Hooks.useDescendantSelected)
local useDescendantSelected2 = useDescendantSelected.useDescendantSelected
local MessageReactionChip = require(script.Parent.MessageReactions.MessageReactionChip)
local useMessageHasReactions = require(script.Parent.MessageReactions.useMessageHasReactions)
local GetMessageReactionPickerStore = require(AppChat.Stores.GetMessageReactionPickerStore)
local ReactionTelemetryConstants = require(script.Parent.MessageReactions.ReactionTelemetryConstants)
local useIsInExperience = require(AppChat.Hooks.useIsInExperience)
local SharedFlags = require(parent.SharedFlags)
local FFlagAppChatEnableReactions = SharedFlags.FFlagAppChatEnableReactions

local defineFastFlag = game:DefineFastFlag("AppChatEnableRepliesUIIxpEnabled2", false)

local defineFastString = game:DefineFastString("AppChatEnableRepliesUIIxpLayer1", "Party.ConversationPage")
local defineFastInt = game:DefineFastInt("AppChatMessageLongPressDistanceThreshold", 25)
local MessageModel = require(AppChat.Models.MessageModel)
local defineFastFlag2 = game:DefineFastFlag("AppChatUseSymmetricSwipe", false)
local defineFastInt2 = game:DefineFastInt("AppChatReplyIconSwipeOffset", 25)
local SignalsMigrationConfig = require(AppChat.Flags.SignalsMigrationConfig)
local shouldReadMessageListFromSignalsStore = SignalsMigrationConfig.shouldReadMessageListFromSignalsStore
	or FFlagAppChatSignalsReplyStore
local GetConversationMessageViewModelStore

if shouldReadMessageListFromSignalsStore then
	GetConversationMessageViewModelStore = require(AppChat.Stores.GetConversationMessageViewModelStore)
else
	GetConversationMessageViewModelStore = nil
end

local udim = UDim2.new(0, 0, 0.5, 0)
local udim2 = UDim2.new(1, 0, 0.5, 0)
local vector2 = Vector2.new(0, 0.5)
local vector2_2 = Vector2.new(1, 0.5)

local v = {
	failed = false,
	filteredForReceivers = false,
	Font = Enum.Font.Gotham,
	isIncoming = false,
	isNewSender = false,
	parentWidth = 0,
	messageId = "",
	conversationId = "",
	messageType = nil,
	messageTypePaddingOffset = 0,
	moderated = false,
	messageMaxWidth = 0,
	openViewProfile = function()
		Logger:warning("openViewProfile was not passed to ChatMessage")
	end,
	renderMessage = function()
		Logger:warning("renderMessage was not passed to ChatMessage")
	end,
	closeKeyboard = function() end,
	inputBoxRef = nil,
	viewProfileOnAvatarPressed = true,
	messageDefaultNoticeText = "PLACEHOLDER Not everyone in this chat can see your message.",
	messageModeratedNoticeText = "PLACEHOLDER Your message was moderated and not sent.",
	messageHiddenNoticeText = "PLACEHOLDER This message is not available",
	unknownUserKey = "Feature.Chat.Label.UnknownUser",
	isPending = false,
	visibility = nil,
	unitTestTouchEnabled = false
}

local v2 = getFFlagDebugAppChat() and "TextButton" or "Frame"
function ChatMessageContainer(p)
	local joined = Cryo.Dictionary.join(v, p)
	local v3

	if joined.visibility then
		v3 = joined.visibility == MessageModel.VisibilityTypes.Hidden
	else
		v3 = false
	end

	local v4

	if FFlagAppChatEnableReactions then
		v4 = not useIsInExperience()
	else
		v4 = false
	end

	local v5

	if FFlagAppChatEnableReactions then
		v5 = useMessageHasReactions(joined.messageId)
	else
		v5 = false
	end

	local useCallback = React.useCallback
	local function fn()
		if joined.viewProfileOnAvatarPressed then
			joined.openViewProfile(joined.senderUserId)
		end
	end
	local senderUserId = joined.senderUserId
	local openViewProfile

	if FFlagAppChatConsoleFocusFixes then
		openViewProfile = joined.openViewProfile
	end

	local v6

	if FFlagAppChatConsoleFocusFixes then
		v6 = joined.viewProfileOnAvatarPressed
	end

	local onActivated = useCallback(fn, { senderUserId, openViewProfile, v6 })

	local v7 = useStyle()
	local shouldShowName = joined.shouldShowName
	local v8 = useChatPagePadding()

	local v9 = Foundation.Hooks.useTokens()

	local v10 = React.useMemo(function()
		if not defineFastFlag2 then
			return {
				direction = SwipeDirection.Right,
				iconName = Foundation.Enums.IconName.ArrowThickToRight,
				messagePosition = udim,
				iconOffset = defineFastInt2,
				iconAnchorPoint = vector2
			}
		end

		local direction

		if joined.isIncoming then
			direction = SwipeDirection.Right
		else
			direction = SwipeDirection.Left
		end

		local iconName

		if joined.isIncoming then
			iconName = Foundation.Enums.IconName.ArrowThickToRight
		else
			iconName = Foundation.Enums.IconName.ArrowThickToLeft
		end

		local messagePosition

		if joined.isIncoming then
			messagePosition = udim
		else
			messagePosition = udim2
		end

		local iconOffset

		if joined.isIncoming then
			iconOffset = defineFastInt2
		else
			iconOffset = -defineFastInt2
		end

		local iconAnchorPoint

		if joined.isIncoming then
			iconAnchorPoint = vector2
		else
			iconAnchorPoint = vector2_2
		end

		return {
			direction = direction,
			iconName = iconName,
			messagePosition = messagePosition,
			iconOffset = iconOffset,
			iconAnchorPoint = iconAnchorPoint
		}
	end, { joined.isIncoming })

	local v11 = nil
	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)
	local ref3 = React.useRef(Vector2.zero)
	local v12

	if FFlagAppChatMessageModelOnDemand then
		local v13 = React.useContext(ChatConversationTelemetryLayer.Context)
		v12 = React.useMemo(function()
			return createTelemetryEmitter(v13)
		end, { v13 })
	else
		v12 = useTelemetry(ChatConversationTelemetryLayer.Context)
	end

	local v13 = useTriggerFeedback()
	local ref4, ref5, ref6, state, v14

	if FFlagAppChatEnableReactions then
		ref4 = React.useRef(false)

		ref5 = React.useRef(nil)
		ref6 = React.useRef(nil)
		local setState
		state, setState = React.useState(nil)

		local ref7 = React.useRef(joined.renderMessage)
		ref7.current = joined.renderMessage
		v14 = React.useCallback(function(openSource)
			local current

			if ref6 then
				current = ref6.current
			end

			if current == nil then
				return
			end

			v13(HapticFeedbackContext.Default, HapticFeedbackType.Press)
			GetMessageReactionPickerStore(false).openPicker({
				conversationId = joined.conversationId,
				messageId = joined.messageId,
				isIncoming = joined.isIncoming,
				openSource = openSource,
				bubble = current,
				renderBubble = function()
					return ref7.current(nil, nil)
				end,
				onShownEnded = function()
					setState(nil)
				end
			})

			setState(current.AbsoluteSize.Y)
		end, { joined.conversationId, joined.messageId, joined.isIncoming, v13 })

		React.useEffect(function()
			local messageId = joined.messageId
			return function()
				GetMessageReactionPickerStore(false).closePickerForMessage(messageId)
			end
		end, { joined.messageId })

		React.useEffect(function()
			if v3 then
				GetMessageReactionPickerStore(false).closePickerForMessage(joined.messageId)
			end
		end, { v3, joined.messageId })
	else
		state = nil
		ref4 = nil
		ref5 = nil
		v14 = nil
		ref6 = nil
	end

	local v15 = state ~= nil

	if ref4 then
		ref4.current = v15
	end

	local state2, setState = React.useState(false)
	local state3, setState2 = React.useState(false)
	local state4, setState3 = React.useState(false)
	local v16, v17

	if FFlagAppChatConsoleFocusFixes then
		v16, v17 = useDescendantSelected2()
	else
		v16 = nil
		v17 = nil
	end

	local v18

	if FFlagAppChatConsoleFocusFixes then
		local v19 = ReactFocusNavigation.useFocusGuiObject()

		v18 = React.useCallback(function()
			local current = ref2.current

			if current then
				v19(current)
			end
		end, { ref2, v19 })
	else
		v18 = nil
	end

	React.useEffect(function()
		local dismissedConnection = GlobalLongPressSignal.dismissed:connect(function()
			setState3(false)
		end)
		return function()
			dismissedConnection:disconnect()
		end
	end)

	local v19 = React.useMemo(function()
		local v19 = {
			conversationId = joined.conversationId,
			targetMessageSenderId = joined.senderUserId,
			targetMessageId = joined.messageId,
			targetMessageSentAt = 0,
			targetMessageLength = 0,
			targetMessageVisibility = 0
		}
		local targetMessageSentAt

		if joined.sent then
			targetMessageSentAt = joined.sent.dateTime
		end

		v19.targetMessageSentAt = targetMessageSentAt
		v19.targetMessageLength = joined.content and #joined.content or nil
		v19.targetMessageVisibility = joined.visibility
		return v19
	end, {
		joined.conversationId,
		joined.senderUserId,
		joined.messageId,
		joined.sent,
		joined.content,
		joined.visibility
	})
	local v20

	if FFlagAppChatConsoleFocusFixes then
		v20 = React.useMemo(function()
			return not v3 and (state3 or v16)
		end, { state3, v3, v16 })
	else
		v20 = React.useMemo(function()
			return not v3 and state3
		end, { state3, v3 })
	end

	React.useEffect(function()
		if v20 and joined.isLastIncomingChatMessage then
			MessageFtuxTooltipDismissSignal.dismiss(MessageFtuxTooltipVariant.Replies)
		end
	end, { v20, joined.isLastIncomingChatMessage })
	local emitImpressionTelemetryEvent = React.useCallback(function()
		v12.emit(ChatConversationTelemetryEvents.ConversationMessageReplyIconImpression, v19)
	end, { v12, v19 })
	local v21 = useNavigation()
	local v22 = useGetConversationFromId(joined.conversationId)
	local v23

	if FFlagAppChatSignalsReplyStore then
		v23 = GetReplyingToStore(false)
	else
		v23 = nil
	end

	local v24 = nil
	local v25 = nil

	if
		FFlagAppChatMessageModelOnDemand
		and shouldReadMessageListFromSignalsStore
		and GetConversationMessageViewModelStore
	then
		v25 = GetConversationMessageViewModelStore(false).conversationMessageStore.messages[joined.messageId]
	elseif shouldReadMessageListFromSignalsStore and GetConversationMessageViewModelStore then
		local message = GetConversationMessageViewModelStore(false).conversationMessageStore.messages[joined.messageId]

		if message then
			v24 = MessageModel.fromChannelsApi(message, joined.conversationId)
		else
			v24 = nil
		end
	elseif v22 and v22.messages then
		v24 = v22.messages:Get(joined.messageId)
	end

	local v26

	if FFlagAppChatMessageModelOnDemand then
		v26 = React.useCallback(function()
			if v25 then
				return MessageModel.fromChannelsApi(v25, joined.conversationId)
			end

			return v24
		end, { v25, v24, joined.conversationId })
	else
		v26 = nil
	end

	local v27 = useReplyingToMessageDispatch()
	local v28 = useLocalUserId()

	local onSwipeThresholdReached = React.useCallback(function()
		if not v3 then
			v13(HapticFeedbackContext.Default, HapticFeedbackType.Press)
		end
	end, { v3, v13 })

	local useCallback2 = React.useCallback
	local function fn2()
		if ref4 and ref4.current then
			return
		end

		v12.emit(ChatConversationTelemetryEvents.ConversationMessageSwiped, v19)

		if not v3 then
			if FFlagAppChatSignalsReplyStore and v23 then
				v23.setReplyingTo(joined.messageId)
				return
			end

			local v29

			if FFlagAppChatMessageModelOnDemand then
				v29 = v26()
			else
				v29 = v24
			end

			v27(v29)
		end
	end

	local v29

	if FFlagAppChatSignalsReplyStore then
		v29 = v23
	end

	local messageId

	if FFlagAppChatSignalsReplyStore then
		messageId = joined.messageId
	end

	local v30

	if FFlagAppChatMessageModelOnDemand then
		v30 = v26
	end

	local v31 = useSwipeGesture({
		onSwipeThresholdReached = onSwipeThresholdReached,
		onSwipeComplete = useCallback2(fn2, { v27, v24, v12, v19, v3, v29, messageId, v30 }),
		direction = v10.direction
	})

	local v32 = React.useCallback(function()
		v21.navigate(EnumScreens.MessageContextMenu, {
			messageId = joined.messageId,
			conversationId = joined.conversationId,
			inputBoxRef = joined.inputBoxRef
		})
	end, { v21.navigate, joined.messageId, joined.conversationId, joined.inputBoxRef })

	local v42 = React.useCallback(function(p2, p3, p4: number)
		if p3 then
			ref3.current = Vector2.new(p3.Position.X, p3.Position.Y)
		end

		setTimeout(function()
			local v43

			if p3 then
				local current = ref3.current
				v43 = (Vector2.new(p3.Position.X, p3.Position.Y) - current).Magnitude
			else
				v43 = 0
			end

			if
				p3
				and (p3.UserInputState == Enum.UserInputState.Begin or p3.UserInputState == Enum.UserInputState.Change)
				and v43 < defineFastInt
			then
				local v44

				if ref5 and ref5.current then
					v44 = ref5.current
				else
					v44 = v11
				end

				v44(p2, p3)
			end
		end, p4)
	end, { v11 })

	local useCallback3 = React.useCallback
	local function fn3(p2, p3, p4: string?)
		if joined.isPending then
			return
		end

		if UserInputService.MouseEnabled then
			if p2 == React.Event.MouseEnter then
				setState2(true)
			end

			if p2 == React.Event.MouseLeave then
				setState2(false)
			end

			if p2 == React.Event.MouseButton1Down then
				joined.closeKeyboard()
			end
		end

		if UserInputService.GamepadEnabled or UserInputService.TouchEnabled or joined.unitTestTouchEnabled then
			if p2 == React.Event.TouchLongPress then
				v12.emit(ChatConversationTelemetryEvents.ConversationMessageLongPressed, v19)

				if not v3 then
					setState3(true)

					local v43 = FFlagAppChatEnableReactions and v4

					if v43 then
						if p3 == nil then
							v43 = false
						else
							v43 = p3.UserInputType == Enum.UserInputType.Touch
						end
					end

					if FFlagAppChatEnableMessageContextMenu and not v43 then
						v32()
					end

					if v43 and v14 then
						v14(ReactionTelemetryConstants.OpenSource.LongPress)
					end

					v42(React.Event.InputEnded, p3, ChatMessageContainerConstants.PEEK_VIEW_ANIMATION_MILLISEC)
				end
			end

			if p2 == React.Event.InputBegan and p3 then
				v12.emit(ChatConversationTelemetryEvents.ConversationMessagePressed, v19)

				if not (v3 or state4) then
					GlobalLongPressSignal.dismiss()
				end

				v42(React.Event.TouchLongPress, p3, ChatMessageContainerConstants.LONG_PRESS_DELAY_MILLISEC)
			end

			if p2 == React.Event.TouchTap then
				joined.closeKeyboard()
			end
		end

		if p2 == React.Event.Activated then
			GlobalLongPressSignal.dismiss()

			if p4 == OptionsEnum.MessageContextMenu then
				if ChatConversationTelemetryEvents.ConversationMessageOpenMenuIconClicked then
					v12.emit(ChatConversationTelemetryEvents.ConversationMessageOpenMenuIconClicked, v19)
				end

				v32()
			end

			if p4 == OptionsEnum.Reaction and v14 then
				v14(ReactionTelemetryConstants.OpenSource.ReactionButton)
			end

			if p4 == OptionsEnum.Reply then
				v12.emit(ChatConversationTelemetryEvents.ConversationMessageReplyIconClicked, v19)

				v13(HapticFeedbackContext.Default, HapticFeedbackType.Press)

				if FFlagAppChatSignalsReplyStore and v23 then
					v23.setReplyingTo(joined.messageId)
					return
				end

				local v43

				if FFlagAppChatMessageModelOnDemand then
					v43 = v26()
				else
					v43 = v24
				end

				v27(v43)
			end
		end
	end

	local isPending = joined.isPending
	local unitTestTouchEnabled = joined.unitTestTouchEnabled
	local mouseEnabled = UserInputService.MouseEnabled
	local touchEnabled = UserInputService.TouchEnabled
	local v45

	if FFlagAppChatSignalsReplyStore then
		v45 = v23
	end

	local v46

	if not FFlagAppChatSignalsReplyStore then
		v46 = v24
	end

	local v47

	if FFlagAppChatSignalsReplyStore then
		v47 = joined.messageId
	end

	local v43 = {
		isPending,
		unitTestTouchEnabled,
		mouseEnabled,
		touchEnabled,
		v42,
		setState2,
		setState3,
		setState,
		v12,
		v32,
		v27,
		v13,
		v3,
		v45,
		v46,
		v47,
		nil,
		nil,
		nil,
		nil,
		nil
	}
	local v48

	if FFlagAppChatMessageModelOnDemand and not FFlagAppChatSignalsReplyStore then
		v48 = v26
	end

	local v49

	if FFlagAppChatMessageModelOnDemand then
		v49 = v19
	end

	local closeKeyboard

	if FFlagAppChatMessageModelOnDemand then
		closeKeyboard = joined.closeKeyboard
	end

	local v50

	if FFlagAppChatEnableReactions then
		v50 = v14
	end

	local v51

	if FFlagAppChatEnableReactions then
		v51 = v4
	end

	v43[17], v43[18], v43[19], v43[20], v43[21] = v48, v49, closeKeyboard, v50, v51
	v11 = useCallback3(fn3, v43)

	if ref5 then
		ref5.current = v11
	end

	local v52 = React.useCallback(function(p2, p3)
		if UserInputService.TouchEnabled and v31 then
			v31.onInputBegan(p2, p3)

			MessageFtuxTooltipDismissSignal.dismiss(MessageFtuxTooltipVariant.Replies)
		end

		v42(React.Event.InputBegan, p3, ChatMessageContainerConstants.INPUT_BEGAN_DELAY_MILLISEC)
	end, { v42, v31 })

	local v53 = React.useCallback(function(_)
		v11(React.Event.InputEnded)
	end, { v11 })

	local v54 = React.useCallback(function(_)
		v11(React.Event.MouseEnter)
	end, { v11 })

	local v55 = React.useCallback(function(_)
		v11(React.Event.MouseLeave)
	end, { v11 })

	local v56 = React.useCallback(function(_)
		v11(React.Event.TouchTap)
	end, { v11 })

	local v57 = React.useCallback(function(_)
		v11(React.Event.MouseButton1Down)
	end, { v11 })

	local senderTargetId = joined.repliesTo and joined.repliesTo.senderTargetId

	local function getDisplayNameText(senderName: string, repliedToName: string)
		local senderIsLocalUser = v28 == joined.senderUserId
		local senderRepliedToSelf = joined.senderUserId == joined.repliesTo.senderTargetId
		local senderRepliedToLocalUser = v28 == joined.repliesTo.senderTargetId

		if not senderTargetId then
			return senderName
		end

		local conversationType = v22 and v22.conversationType

		if
			conversationType == Conversation.Type.ONE_TO_ONE_CONVERSATION
			or conversationType == Conversation.Type.MULTI_USER_CONVERSATION
		then
			return getReplyLabelDescriptor({
				senderIsLocalUser = senderIsLocalUser,
				senderRepliedToSelf = senderRepliedToSelf,
				senderRepliedToLocalUser = senderRepliedToLocalUser,
				isGroup = conversationType == Conversation.Type.MULTI_USER_CONVERSATION,
				senderName = senderName,
				repliedToName = repliedToName
			})
		end

		return joined.unknownUserKey
	end

	local senderTargetIds = { joined.senderUserId }

	if senderTargetId then
		table.insert(senderTargetIds, joined.repliesTo.senderTargetId)
	end

	local v58 = nil
	local v59 = nil

	if FFlagAppChatUseUserProfileHydration then
		v59 = useProfileNames(senderTargetIds)
	else
		v58 = UserProfiles.Hooks.useUserProfilesFetch({
			userIds = senderTargetIds,
			query = UserProfiles.Queries.userProfilesCombinedNameAndUsernameByUserIds
		})
	end

	local v60, displayName2

	if FFlagAppChatUseUserProfileHydration then
		local combinedNameFromProfileNames = getCombinedNameFromProfileNames(v59, joined.senderUserId)
		local v62

		if senderTargetId then
			v62 = getCombinedNameFromProfileNames(v59, joined.repliesTo.senderTargetId)
		end

		if v59 == nil or v59.status == DataStatus.Ready then
			v60 = false
		else
			v60 = combinedNameFromProfileNames == nil or senderTargetId and v62 == nil
		end

		if not v60 then
			if senderTargetId then
				displayName2 = getDisplayNameText(
					combinedNameFromProfileNames or joined.unknownUserKey,
					v62 or joined.unknownUserKey
				)
			else
				displayName2 = combinedNameFromProfileNames or joined.unknownUserKey
			end
		end
	elseif v58.data then
		v60 = false
		displayName2 = UserProfiles.Selectors.getCombinedNameFromId(v58.data, joined.senderUserId)
			or joined.unknownUserKey

		if senderTargetId then
			displayName2 = getDisplayNameText(
				displayName2,
				UserProfiles.Selectors.getCombinedNameFromId(v58.data, joined.repliesTo.senderTargetId) or joined.unknownUserKey
			)
		end
	else
		v60 = true
	end

	local displayName = useLocalization(senderTargetId and { displayName = displayName2 } or {}).displayName
		or displayName2

	local v62 = React.useCallback(function()
		local vector2_3 = Vector2.new(
			math.max(1, joined.messageMaxWidth - ChatMessageContainerConstants.TAIL_WIDTH),
			1e999
		)
		local textSize = GetTextSize(
			displayName,
			v7.Font.BaseSize * v7.Font.Footer.RelativeSize,
			v9.Typography.CaptionSmall.Font,
			vector2_3,
			{ addTemporaryPadding = false }
		)

		return UDim2.new(0, textSize.X, 0, textSize.Y)
	end, {
		v7.Font.BaseSize * v7.Font.Footer.RelativeSize,
		v7.Font.Footer.Font,
		joined.messageMaxWidth - ChatMessageContainerConstants.TAIL_WIDTH,
		displayName,
		v9.Typography.CaptionSmall.Font
	})
	local v63

	if joined.showDateTime then
		v63 = 0
	else
		local v64

		if joined.isNewSender or senderTargetId then
			v64 = ChatMessageContainerConstants.CHAT_MESSAGE_MAX_SPACE
		else
			v64 = ChatMessageContainerConstants.CHAT_MESSAGE_MIN_SPACE
		end

		v63 = v64 + joined.messageTypePaddingOffset
	end

	local left = v8.left
	local v64 = left + v9.Size.Size_700
	local left2 = joined.isIncoming and Enum.HorizontalAlignment.Left or Enum.HorizontalAlignment.Right

	local state5, setState4 = React.useState(false)
	local v65 = React.useCallback(function()
		if getFFlagDebugAppChat() then
			setState4(function(p2): boolean
				return not p2
			end)
		end
	end, { setState4 })

	local notice = state5 or joined.moderated or joined.filteredForReceivers or v3
	local text

	if state5 then
		text = joined.messageId
	elseif v3 then
		text = joined.messageHiddenNoticeText
	else
		text = joined.moderated and joined.messageModeratedNoticeText or joined.messageDefaultNoticeText
	end

	local icons = React.useMemo(function()
		return React.createElement(Foundation.Icon, {
			name = Foundation.Enums.IconName.TriangleExclamation,
			size = Foundation.Enums.IconSize.Large,
			style = v9.Color.System.Alert,
			LayoutOrder = joined.isIncoming and 0 or 3
		})
	end, { v9, v7, joined.isIncoming })

	if not (joined.failed or joined.moderated) then
		if v20 then
			local createElement = React.createElement
			local v69 = {
				LayoutOrder = joined.isIncoming and 2 or 1,
				isIncoming = joined.isIncoming,
				handleEvent = v11,
				emitImpressionTelemetryEvent = emitImpressionTelemetryEvent,
				showReactionButton = 0
			}
			local showReactionButton

			if FFlagAppChatEnableReactions then
				showReactionButton = v4
			end

			v69.showReactionButton = showReactionButton
			icons = createElement(Options, v69)
		else
			icons = nil
		end
	end

	local isIncoming = joined.isIncoming
	local style

	if v31 and v31.swipeProgress then
		style = v31.swipeProgress:map(function(p2: number)
			local transparency = 1 - math.pow(p2, 3)
			return { Color3 = v9.Color.Content.Default.Color3, Transparency = transparency }
		end)
	else
		style = nil
	end

	local position

	if v31 and v31.swipeOffset then
		position = v31.swipeOffset:map(function(p2: number)
			if v10.direction ~= SwipeDirection.Right then
				p2 = -p2
			end

			return UDim2.new(0, p2, 0, 0)
		end)
	else
		position = nil
	end

	local position2

	if v31 and v31.swipeProgress then
		position2 = v31.swipeProgress:map(function(p2: number)
			return v10.messagePosition + UDim2.new(0, p2 * v10.iconOffset, 0, 0)
		end)
	else
		position2 = nil
	end

	local function renderMessage()
		local createElement = React.createElement
		local v73 = {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			AutomaticSize = Enum.AutomaticSize.Y,
			LayoutOrder = 2,
			Size = UDim2.new(1, 0, 0, 0),
			Position = position,
			[React.Event.MouseEnter] = v54,
			[React.Event.MouseLeave] = v55
		}
		local v74 = {
			Padding = React.createElement("UIPadding", {
				PaddingTop = UDim.new(0, v63),
				PaddingLeft = UDim.new(0, joined.thumbnail and left or v64),
				PaddingRight = UDim.new(0, v8.right - 0)
			}),
			Layout = React.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalAlignment = left2
			}),
			AvatarContainer = 0,
			MessageWithDisplayName = 0
		}
		local avatarContainer

		if joined.thumbnail then
			avatarContainer = React.createElement(Foundation.View, {
				tag = {
					["col auto-x size-0-full"] = true,
					["align-y-top"] = false,
					["align-y-bottom"] = FFlagAppChatAlignAvatarToMessageGroupBottom
				},
				LayoutOrder = 1,
				padding = v4 and v5 and { bottom = UDim.new(0, v9.Size.Size_600) } or nil
			}, {
				Avatar = React.createElement(Foundation.View, { tag = "size-700-700" }, {
					AvatarCircle = React.createElement(userTile, {
						userId = joined.senderUserId,
						layoutMode = LayoutMode.compact,
						userPresenceType = UserPresence.None,
						layoutOrder = 1,
						onActivated = onActivated
					})
				})
			})
		end

		v74.AvatarContainer = avatarContainer

		local createElement2 = React.createElement
		local v77 = {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			LayoutOrder = 2,
			AutomaticSize = Enum.AutomaticSize.Y,
			Size = UDim2.new(1, joined.isIncoming and -v64 or 0, 0, 0)
		}

		local createElement3 = React.createElement
		local v79 = {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = left2,
			SortOrder = 0
		}
		local sortOrder

		if FFlagAppChatEnableReactions then
			sortOrder = Enum.SortOrder.LayoutOrder
		end

		v79.SortOrder = sortOrder
		local children = {
			Layout = createElement3("UIListLayout", v79),
			Padding = React.createElement("UIPadding", {
				PaddingLeft = UDim.new(0, joined.isIncoming and v9.Size.Size_200 or 0)
			}),
			DisplayNameContainer = 0,
			MessageWithIcons = 0,
			MessageReactionChip = 0
		}

		local displayNameContainer = shouldShowName

		if displayNameContainer then
			local createElement4 = React.createElement
			local v83 = {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Size = UDim2.new(0, joined.messageMaxWidth - ChatMessageContainerConstants.TAIL_WIDTH, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				LayoutOrder = 1
			}

			local createElement5 = React.createElement
			local v86 = {
				PaddingLeft = UDim.new(0, ChatMessageContainerConstants.GROUPED_MESSAGE_DISPLAY_NAME_LEFT_PADDING),
				PaddingRight = 0,
				PaddingBottom = 0
			}
			local paddingRight

			if isIncoming then
				paddingRight = UDim.new(0, 0)
			else
				paddingRight = UDim.new(0, ChatMessageContainerConstants.TAIL_WIDTH)
			end

			v86.PaddingRight = paddingRight
			local paddingBottom

			if senderTargetId then
				paddingBottom = UDim.new(0, ChatMessageContainerConstants.REPLIED_DISPLAY_NAME_BOTTOM_PADDING)
			else
				paddingBottom = UDim.new(0, ChatMessageContainerConstants.GROUPED_MESSAGE_DISPLAY_NAME_BOTTOM_PADDING)
			end

			v86.PaddingBottom = paddingBottom
			local v84 = {
				Padding = createElement5("UIPadding", v86),
				DisplayName = 0,
				ShimmerName = 0
			}
			local displayName3

			if not v60 then
				local createElement6 = React.createElement
				local v91 = {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					FontFace = normalizeFontFace(v9.Typography.CaptionSmall.Font),
					Size = v62(),
					AnchorPoint = 0,
					Position = 0,
					Text = 0,
					TextColor3 = 0,
					TextSize = 0,
					TextTransparency = 0,
					TextXAlignment = 0,
					TextYAlignment = 0
				}
				local anchorPoint

				if isIncoming then
					anchorPoint = Vector2.new(0, 0)
				else
					anchorPoint = Vector2.new(1, 0)
				end

				v91.AnchorPoint = anchorPoint
				local position3

				if isIncoming then
					position3 = UDim2.fromScale(0, 0)
				else
					position3 = UDim2.fromScale(1, 0)
				end

				v91.Position = position3
				v91.Text = displayName
				v91.TextColor3 = v7.Theme.TextDefault.Color
				v91.TextSize = v7.Font.BaseSize * v7.Font.Footer.RelativeSize
				v91.TextTransparency = v7.Theme.TextDefault.Transparency
				local textXAlignment

				if isIncoming then
					textXAlignment = Enum.TextXAlignment.Left
				else
					textXAlignment = Enum.TextXAlignment.Right
				end

				v91.TextXAlignment = textXAlignment

				v91.TextYAlignment = Enum.TextYAlignment.Top
				displayName3 = createElement6("TextLabel", v91)
			end

			v84.DisplayName = displayName3
			local shimmerName

			if v60 then
				local createElement6 = React.createElement
				local anchorPoint

				if isIncoming then
					anchorPoint = Vector2.new(0, 0)
				else
					anchorPoint = Vector2.new(1, 0)
				end

				local position3

				if isIncoming then
					position3 = UDim2.fromScale(0, 0)
				else
					position3 = UDim2.fromScale(1, 0)
				end

				shimmerName = createElement6(Skeleton, {
					AnchorPoint = anchorPoint,
					Position = position3,
					Size = UDim2.new(
						0,
						ChatMessageContainerConstants.SHIMMER_WIDTH,
						0,
						ChatMessageContainerConstants.SHIMMER_HEIGHT
					),
					LayoutOrder = 2
				})
			end

			v84.ShimmerName = shimmerName
			displayNameContainer = createElement4("Frame", v83, v84)
		end

		children.DisplayNameContainer = displayNameContainer

		local createElement4 = React.createElement
		local v83 = {}
		v83.BackgroundTransparency = 1
		v83.BorderSizePixel = 0
		v83.LayoutOrder = 2
		v83.AutomaticSize = Enum.AutomaticSize.Y
		local size

		if FFlagAppChatConsoleFocusFixes then
			size = UDim2.new(1, 0, 0, 0)
		else
			size = UDim2.new(1, joined.isIncoming and -v64 or 0, 0, 0)
		end

		v83.Size = size
		local selectable

		if FFlagAppChatConsoleFocusFixes then
			selectable = not v3
		end

		v83.Selectable = selectable
		local ref7

		if FFlagAppChatConsoleFocusFixes then
			ref7 = v17
		end

		v83.ref = ref7
		local selectionGained = React.Event.SelectionGained
		local v87

		if FFlagAppChatConsoleFocusFixes then
			v87 = v18
		end

		v83[selectionGained] = v87
		local v88 = {
			Layout = React.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalAlignment = left2,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				Padding = UDim.new(0, 10),
				ItemLineAlignment = Enum.ItemLineAlignment.Center
			}),
			PickerBubbleSpace = 0,
			Message = 0,
			MessageFtuxTooltip = 0
		}
		local pickerBubbleSpace

		if state then
			pickerBubbleSpace = React.createElement("UISizeConstraint", {
				MinSize = Vector2.new(0, state)
			})
		end

		v88.PickerBubbleSpace = pickerBubbleSpace

		local renderMessage2 = joined.renderMessage
		local v90 = {
			LayoutOrder = joined.isIncoming and 1 or 2,
			[React.Event.InputBegan] = v52,
			[React.Event.InputEnded] = v53,
			[React.Event.TouchTap] = v56,
			[React.Event.MouseButton1Down] = v57
		}
		local ref8

		if FFlagAppChatEnableReactions then
			ref8 = ref6
		end

		v90.ref = ref8
		local visible

		if FFlagAppChatEnableReactions then
			visible = not v15
		end

		v90.Visible = visible
		local v93 = { isPressed = state2, Icons = icons, bubbleRef = nil, ref = nil }
		local bubbleRef

		if FFlagAppChatConsoleFocusFixes then
			bubbleRef = ref2
		end

		v93.bubbleRef = bubbleRef
		v93.ref = ref
		v88.Message = renderMessage2(v90, v93)
		local messageFtuxTooltip2

		if joined.isLastIncomingChatMessage and not v3 then
			messageFtuxTooltip2 = React.createElement(messageFtuxTooltip, {
				variant = MessageFtuxTooltipVariant.Replies,
				messageRef = ref,
				isReversed = joined.isIncoming
			})
		end

		v88.MessageFtuxTooltip = messageFtuxTooltip2
		children.MessageWithIcons = createElement4("Frame", v83, v88)
		local messageReactionChip

		if v4 then
			messageReactionChip = React.createElement(MessageReactionChip, {
				conversationId = joined.conversationId,
				messageId = joined.messageId,
				isIncoming = joined.isIncoming,
				layoutOrder = 3,
				isHidden = v15
			})
		end

		children.MessageReactionChip = messageReactionChip
		v74.MessageWithDisplayName = createElement2("Frame", v77, children)
		local element = createElement("Frame", v73, v74)

		if v3 then
			return element
		end

		return React.createElement(
			Foundation.View,
			{ tag = "size-full-0 auto-y", ClipsDescendants = false, LayoutOrder = 2, ZIndex = 2 },
			{
				ReplyIconFilled = React.createElement(Foundation.Icon, {
					name = v10.iconName,
					size = Foundation.Enums.IconSize.Medium,
					variant = Foundation.Enums.IconVariant.Filled,
					AnchorPoint = v10.iconAnchorPoint,
					Position = position2,
					style = style,
					ZIndex = 1
				}),
				Content = element
			}
		)
	end

	React.useEffect(function()
		if defineFastFlag and joined.isLastIncomingChatMessage then
			IXPService:LogFlagLinkedUserLayerExposure(defineFastString)
		end
	end, { joined.isLastIncomingChatMessage })
	local createElement = React.createElement
	local v72 = {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		["AutomaticSize"] = Enum.AutomaticSize.Y,
		Size = UDim2.new(1, 0, 0, 0),
		Text = getFFlagDebugAppChat() and "" or nil
	}
	local activated = React.Event.Activated

	if not getFFlagDebugAppChat() then
		v65 = nil
	end

	v72[activated] = v65
	local v73 = {
		Layout = React.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = left2,
			SortOrder = Enum.SortOrder.LayoutOrder
		}),
		DateTime = joined.showDateTime and React.createElement(SystemMessage, {
			LayoutOrder = 1,
			Text = joined.sent:GetLongRelativeTime(),
			maxWidth = ChatMessageContainerConstants.DATETIME_MAX_WIDTH
		}),
		MessageWithAvatar = renderMessage(),
		Notice = 0,
		debug = 0
	}

	if notice then
		local createElement2 = React.createElement
		local v74 = {
			Font = joined.Font,
			HorizontalAlignment = left2,
			LayoutOrder = 3,
			Text = text,
			TextColor3 = 0,
			TextTransparency = 0,
			TextXAlignment = 0,
			TextSize = 0,
			margin = 0,
			maxWidth = 0,
			width = 0
		}
		local textColor

		if v3 then
			textColor = v9.Color.Content.Muted.Color3
		else
			textColor = joined.moderated and v7.Theme.Alert.Color or v7.Theme.UIDefault.Color
		end

		v74.TextColor3 = textColor
		local textTransparency

		if v3 then
			textTransparency = v9.Color.Content.Muted.Transparency
		else
			textTransparency = joined.moderated and v7.Theme.Alert.Transparency or v7.Theme.UIDefault.Transparency
		end

		v74.TextTransparency = textTransparency

		v74.TextXAlignment = joined.isIncoming and Enum.TextXAlignment.Left or Enum.TextXAlignment.Right
		v74.TextSize = v9.Typography.CaptionSmall.FontSize

		v74.margin = {
			top = v9.Padding.Small,
			left = joined.isIncoming and v64 + ChatMessageContainerConstants.NOTICE_HORIZONTAL_PADDING or 0,
			right = joined.isIncoming and 0 or v8.right or 0,
			bottom = 0
		}

		v74.maxWidth = joined.parentWidth
		v74.width = UDim.new(1, joined.isIncoming and -v64 or 0)
		notice = createElement2(NoticeText, v74)
	end

	v73.Notice = notice

	v73.debug = joined.debugElement or nil
	return createElement(v2, v72, v73)
end

return ChatMessageContainer
