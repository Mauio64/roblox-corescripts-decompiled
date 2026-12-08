local IXPService = game:GetService("IXPService")
local UserInputService = game:GetService("UserInputService")

local setTimeout = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/LuauPolyfill").setTimeout
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")
local ReactFocusNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/ReactFocusNavigation")
local useStyle = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/UIBlox").Core.Style.useStyle
local useNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Navigation").useNavigation
local useGetConversationFromId = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useGetConversationFromId")
local Options = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/MessageInteraction/Options")
local OptionsEnum = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/MessageInteraction/OptionsEnum")
local ChatMessageContainerConstants = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/ChatMessageContainerConstants")
local EnumScreens = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/EnumScreens")
local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Cryo")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Foundation")
local skeleton = Foundation.Skeleton
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local getTextSize = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Style").GetTextSize

local useLocalUserId = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/RobloxAppHooks").useLocalUserId
local Conversation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Models/Conversation")
local getReplyLabelDescriptor = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Utils/getReplyLabelDescriptor")
require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Analytics/EventNames")

local useChatPagePadding = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Contexts/ChatPagePadding/useChatPagePadding")

local Logger = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/Logger")
local NoticeText = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/NoticeText")
local SystemMessage = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/SystemMessage")
local UserProfiles = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/UserProfiles")
local dataStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/DataHydration").DataStatus
local useProfileNames = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useProfileNames")
local getCombinedNameFromProfileNames = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Users/getCombinedNameFromProfileNames")
local FFlagAppChatUseUserProfileHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatUseUserProfileHydration")
local ChatConversationTelemetryEvents = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/ChatConversationTelemetryEvents")
local ChatDetailsTelemetryLayer = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Telemetry/Layers/ChatDetailsTelemetryLayer")
local MessageFtuxTooltipDismissSignal = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/MessageFtuxTooltip/MessageFtuxTooltipDismissSignal")
local module23 = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/MessageFtuxTooltip")
local messageFtuxTooltip = module23.MessageFtuxTooltip
local messageFtuxTooltipVariant = module23.MessageFtuxTooltipVariant
local messageFtuxTooltipDismissSignal = module23.MessageFtuxTooltipDismissSignal
local SwipeDirection = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Enums/SwipeDirection")

local getFFlagDebugAppChat = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/getFFlagDebugAppChat")
local GetReplyingToStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetReplyingToStore")

local useReplyingToMessageDispatch = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/MessageInteraction/ReplyingContext/useReplyingToMessageDispatch")
local FFlagAppChatSignalsReplyStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatSignalsReplyStore")
local FFlagAppChatMessageModelOnDemand = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatMessageModelOnDemand")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Localization").Hooks.useLocalization
local useTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Telemetry/useTelemetry")
local createTelemetryEmitter = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Telemetry/createTelemetryEmitter")
local useTriggerFeedback = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/InteractionFeedback").useTriggerFeedback
local hapticFeedbackContext = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Utils/HapticFeedback").HapticFeedbackContext
local hapticFeedbackType = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Utils/HapticFeedback").HapticFeedbackType
local useSwipeGesture = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useSwipeGesture")

local userTile = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/UserTile").UserTile
local layoutMode = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/UserTile").LayoutMode
local userPresence = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Foundation").Enums.UserPresence

local FFlagAppChatEnableMessageContextMenu = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatEnableMessageContextMenu")
local FFlagAppChatConsoleFocusFixes = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatConsoleFocusFixes")
local FFlagAppChatAlignAvatarToMessageGroupBottom = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatAlignAvatarToMessageGroupBottom")
local useDescendantSelected = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/Hooks/useDescendantSelected").useDescendantSelected
local module36 = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/MessageReactions/MessageReactionChip")
local useMessageHasReactions = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/MessageReactions/useMessageHasReactions")
local GetMessageReactionPickerStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetMessageReactionPickerStore")
local ReactionTelemetryConstants = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/MessageReactions/ReactionTelemetryConstants")
local useIsInExperience = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useIsInExperience")
local fFlagAppChatEnableReactions = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SharedFlags").FFlagAppChatEnableReactions

local defineFastFlag = game:DefineFastFlag("AppChatEnableRepliesUIIxpEnabled2", false)

local defineFastString = game:DefineFastString("AppChatEnableRepliesUIIxpLayer1", "Party.ConversationPage")
local defineFastInt = game:DefineFastInt("AppChatMessageLongPressDistanceThreshold", 25)
local MessageModel = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Models/MessageModel")
local defineFastFlag2 = game:DefineFastFlag("AppChatUseSymmetricSwipe", false)
local defineFastInt2 = game:DefineFastInt("AppChatReplyIconSwipeOffset", 25)
local shouldReadMessageListFromSignalsStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/SignalsMigrationConfig").shouldReadMessageListFromSignalsStore
	or FFlagAppChatSignalsReplyStore
local v5

if shouldReadMessageListFromSignalsStore then
	v5 = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetConversationMessageViewModelStore")
else
	v5 = nil
end

local udim = UDim2.new(0, 0, 0.5, 0)
local udim2 = UDim2.new(1, 0, 0.5, 0)
local vector2 = Vector2.new(0, 0.5)
local vector2_2 = Vector2.new(1, 0.5)

local v6 = {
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

local v7 = getFFlagDebugAppChat() and "TextButton" or "Frame"
function LUAUWEAVE_MODULE_GLOBALS_hQj_ChatMessageContainer(p2)
	local joined = Cryo.Dictionary.join(v6, p2)

	local v8 = if joined.visibility then joined.visibility == MessageModel.VisibilityTypes.Hidden else false

	local v9 = if fFlagAppChatEnableReactions then not useIsInExperience() else false
	local v10 = if fFlagAppChatEnableReactions then useMessageHasReactions(joined.messageId) else false

	local useCallback = React.useCallback
	local function fn()
		if joined.viewProfileOnAvatarPressed then
			joined.openViewProfile(joined.senderUserId)
		end
	end
	local senderUserId = joined.senderUserId

	local openViewProfile = if FFlagAppChatConsoleFocusFixes then joined.openViewProfile else nil
	local v12 = if FFlagAppChatConsoleFocusFixes then joined.viewProfileOnAvatarPressed else nil
	local v13 = useCallback(fn, { senderUserId, openViewProfile, v12 })

	local v14 = useStyle()
	local shouldShowName = joined.shouldShowName
	local v15 = useChatPagePadding()

	local v16 = Foundation.Hooks.useTokens()

	local v17 = React.useMemo(function()
		if not defineFastFlag2 then
			return {
				direction = SwipeDirection.Right,
				iconName = Foundation.Enums.IconName.ArrowThickToRight,
				messagePosition = udim,
				iconOffset = defineFastInt2,
				iconAnchorPoint = vector2
			}
		end

		local v19 = if joined.isIncoming then SwipeDirection.Right else SwipeDirection.Left
		local v20 = if joined.isIncoming then Foundation.Enums.IconName.ArrowThickToRight else Foundation.Enums.IconName.ArrowThickToLeft
		local v21 = if joined.isIncoming then udim else udim2
		local v22 = if joined.isIncoming then defineFastInt2 else -defineFastInt2
		local v23 = if joined.isIncoming then vector2 else vector2_2
		return {
			direction = v19,
			iconName = v20,
			messagePosition = v21,
			iconOffset = v22,
			iconAnchorPoint = v23
		}
	end, { joined.isIncoming })

	local v18 = nil
	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)
	local ref3 = React.useRef(Vector2.zero)
	local v19

	if FFlagAppChatMessageModelOnDemand then
		local v20 = React.useContext(ChatDetailsTelemetryLayer.Context)
		v19 = React.useMemo(function()
			return createTelemetryEmitter(v20)
		end, { v20 })
	else
		v19 = useTelemetry(ChatDetailsTelemetryLayer.Context)
	end

	local v20 = useTriggerFeedback()
	local ref4, ref5, ref6, state, v21

	if fFlagAppChatEnableReactions then
		ref4 = React.useRef(false)

		ref5 = React.useRef(nil)
		ref6 = React.useRef(nil)
		local setState
		state, setState = React.useState(nil)

		local ref7 = React.useRef(joined.renderMessage)
		ref7.current = joined.renderMessage
		v21 = React.useCallback(function(p3)
			local current = if ref6 then ref6.current else nil

			if current == nil then
				return
			end

			v20(hapticFeedbackContext.Default, hapticFeedbackType.Press)
			GetMessageReactionPickerStore(false).openPicker({
				conversationId = joined.conversationId,
				messageId = joined.messageId,
				isIncoming = joined.isIncoming,
				openSource = p3,
				bubble = current,
				renderBubble = function()
					return ref7.current(nil, nil)
				end,
				onShownEnded = function()
					setState(nil)
				end
			})

			setState(current.AbsoluteSize.Y)
		end, { joined.conversationId, joined.messageId, joined.isIncoming, v20 })

		React.useEffect(function()
			local messageId = joined.messageId
			return function()
				GetMessageReactionPickerStore(false).closePickerForMessage(messageId)
			end
		end, { joined.messageId })

		React.useEffect(function()
			if v8 then
				GetMessageReactionPickerStore(false).closePickerForMessage(joined.messageId)
			end
		end, { v8, joined.messageId })
	else
		state = nil
		ref4 = nil
		ref5 = nil
		v21 = nil
		ref6 = nil
	end

	local v22 = state ~= nil

	if ref4 then
		ref4.current = v22
	end

	local state2, setState = React.useState(false)
	local state3, setState2 = React.useState(false)
	local state4, setState3 = React.useState(false)
	local v24, v25

	if FFlagAppChatConsoleFocusFixes then
		v24, v25 = useDescendantSelected()
	else
		v24 = nil
		v25 = nil
	end

	local v26

	if FFlagAppChatConsoleFocusFixes then
		local v27 = ReactFocusNavigation.useFocusGuiObject()

		v26 = React.useCallback(function()
			local current = ref2.current

			if current then
				v27(current)
			end
		end, { ref2, v27 })
	else
		v26 = nil
	end

	React.useEffect(function()
		local dismissedConnection = MessageFtuxTooltipDismissSignal.dismissed:connect(function()
			setState3(false)
		end)
		return function()
			dismissedConnection:disconnect()
		end
	end)

	local v27 = React.useMemo(function()
		local v28 = {
			conversationId = joined.conversationId,
			targetMessageSenderId = joined.senderUserId,
			targetMessageId = joined.messageId,
			targetMessageSentAt = 0,
			targetMessageLength = 0,
			targetMessageVisibility = 0
		}
		local v29 = if joined.sent then joined.sent.dateTime else nil
		v28.targetMessageSentAt = v29
		v28.targetMessageLength = joined.content and #joined.content or nil
		v28.targetMessageVisibility = joined.visibility
		return v28
	end, {
		joined.conversationId,
		joined.senderUserId,
		joined.messageId,
		joined.sent,
		joined.content,
		joined.visibility
	})
	local v28

	if FFlagAppChatConsoleFocusFixes then
		v28 = React.useMemo(function()
			return not v8 and (state3 or v24)
		end, { state3, v8, v24 })
	else
		v28 = React.useMemo(function()
			return not v8 and state3
		end, { state3, v8 })
	end

	React.useEffect(function()
		if v28 and joined.isLastIncomingChatMessage then
			messageFtuxTooltipDismissSignal.dismiss(messageFtuxTooltipVariant.Replies)
		end
	end, { v28, joined.isLastIncomingChatMessage })
	local v29 = React.useCallback(function()
		v19.emit(ChatConversationTelemetryEvents.ConversationMessageReplyIconImpression, v27)
	end, { v19, v27 })
	local v30 = useNavigation()
	local v31 = useGetConversationFromId(joined.conversationId)

	local v32 = if FFlagAppChatSignalsReplyStore then GetReplyingToStore(false) else nil
	local v33 = nil
	local v34 = nil

	if FFlagAppChatMessageModelOnDemand and shouldReadMessageListFromSignalsStore and v5 then
		v34 = v5(false).conversationMessageStore.messages[joined.messageId]
	elseif shouldReadMessageListFromSignalsStore and v5 then
		local message = v5(false).conversationMessageStore.messages[joined.messageId]

		v33 = if message then MessageModel.fromChannelsApi(message, joined.conversationId) else nil
	elseif v31 and v31.messages then
		v33 = v31.messages:Get(joined.messageId)
	end

	local v35

	if FFlagAppChatMessageModelOnDemand then
		v35 = React.useCallback(function()
			if v34 then
				return MessageModel.fromChannelsApi(v34, joined.conversationId)
			end

			return v33
		end, { v34, v33, joined.conversationId })
	else
		v35 = nil
	end

	local v36 = useReplyingToMessageDispatch()
	local v37 = useLocalUserId()

	local v38 = React.useCallback(function()
		if not v8 then
			v20(hapticFeedbackContext.Default, hapticFeedbackType.Press)
		end
	end, { v8, v20 })

	local useCallback2 = React.useCallback
	local function fn2()
		if ref4 and ref4.current then
			return
		end

		v19.emit(ChatConversationTelemetryEvents.ConversationMessageSwiped, v27)

		if not v8 then
			if FFlagAppChatSignalsReplyStore and v32 then
				v32.setReplyingTo(joined.messageId)
				return
			end

			local v40 = if FFlagAppChatMessageModelOnDemand then v35() else v33
			v36(v40)
		end
	end

	local v42 = if FFlagAppChatSignalsReplyStore then v32 else nil
	local messageId = if FFlagAppChatSignalsReplyStore then joined.messageId else nil
	local v45 = useSwipeGesture({
		onSwipeThresholdReached = v38,
		onSwipeComplete = useCallback2(fn2, {
			v36,
			v33,
			v19,
			v27,
			v8,
			v42,
			messageId,
			if FFlagAppChatMessageModelOnDemand then v35 else nil
		}),
		direction = v17.direction
	})

	local v46 = React.useCallback(function()
		v30.navigate(EnumScreens.MessageContextMenu, {
			messageId = joined.messageId,
			conversationId = joined.conversationId,
			inputBoxRef = joined.inputBoxRef
		})
	end, { v30.navigate, joined.messageId, joined.conversationId, joined.inputBoxRef })

	local v47 = React.useCallback(function(p3, p4, p5)
		if p4 then
			ref3.current = Vector2.new(p4.Position.X, p4.Position.Y)
		end

		setTimeout(function()
			local v48

			if p4 then
				local current = ref3.current
				v48 = (Vector2.new(p4.Position.X, p4.Position.Y) - current).Magnitude
			else
				v48 = 0
			end

			if
				p4
				and (p4.UserInputState == Enum.UserInputState.Begin or p4.UserInputState == Enum.UserInputState.Change)
				and v48 < defineFastInt
			then
				local v49 = if ref5 and ref5.current then ref5.current else v18

				v49(p3, p4)
			end
		end, p5)
	end, { v18 })

	local useCallback3 = React.useCallback
	local function fn3(p3, p4, p5)
		if joined.isPending then
			return
		end

		if UserInputService.MouseEnabled then
			if p3 == React.Event.MouseEnter then
				setState2(true)
			end

			if p3 == React.Event.MouseLeave then
				setState2(false)
			end

			if p3 == React.Event.MouseButton1Down then
				joined.closeKeyboard()
			end
		end

		if
			UserInputService.GamepadEnabled
			or UserInputService.TouchEnabled
			or joined.unitTestTouchEnabled
		then
			if p3 == React.Event.TouchLongPress then
				v19.emit(ChatConversationTelemetryEvents.ConversationMessageLongPressed, v27)

				if not v8 then
					setState3(true)

					local v48 = fFlagAppChatEnableReactions and v9

					if v48 then
						v48 = not (p4 == nil) and p4.UserInputType == Enum.UserInputType.Touch
					end

					if FFlagAppChatEnableMessageContextMenu and not v48 then
						v46()
					end

					if v48 and v21 then
						v21(ReactionTelemetryConstants.OpenSource.LongPress)
					end

					v47(React.Event.InputEnded, p4, ChatMessageContainerConstants.PEEK_VIEW_ANIMATION_MILLISEC)
				end
			end

			if p3 == React.Event.InputBegan and p4 then
				v19.emit(ChatConversationTelemetryEvents.ConversationMessagePressed, v27)

				if not (v8 or state4) then
					MessageFtuxTooltipDismissSignal.dismiss()
				end

				v47(React.Event.TouchLongPress, p4, ChatMessageContainerConstants.LONG_PRESS_DELAY_MILLISEC)
			end

			if p3 == React.Event.TouchTap then
				joined.closeKeyboard()
			end
		end

		if p3 == React.Event.Activated then
			MessageFtuxTooltipDismissSignal.dismiss()

			if p5 == OptionsEnum.MessageContextMenu then
				if ChatConversationTelemetryEvents.ConversationMessageOpenMenuIconClicked then
					v19.emit(ChatConversationTelemetryEvents.ConversationMessageOpenMenuIconClicked, v27)
				end

				v46()
			end

			if p5 == OptionsEnum.Reaction and v21 then
				v21(ReactionTelemetryConstants.OpenSource.ReactionButton)
			end

			if p5 == OptionsEnum.Reply then
				v19.emit(ChatConversationTelemetryEvents.ConversationMessageReplyIconClicked, v27)

				v20(hapticFeedbackContext.Default, hapticFeedbackType.Press)

				if FFlagAppChatSignalsReplyStore and v32 then
					v32.setReplyingTo(joined.messageId)
					return
				end

				local v49 = if FFlagAppChatMessageModelOnDemand then v35() else v33
				v36(v49)
			end
		end
	end

	local isPending = joined.isPending
	local unitTestTouchEnabled = joined.unitTestTouchEnabled
	local mouseEnabled = UserInputService.MouseEnabled
	local touchEnabled = UserInputService.TouchEnabled
	local v50 = if FFlagAppChatSignalsReplyStore then v32 else nil
	local v51 = if not FFlagAppChatSignalsReplyStore then v33 else nil
	local v52 = if FFlagAppChatSignalsReplyStore then joined.messageId else nil
	local v48 = {
		isPending,
		unitTestTouchEnabled,
		mouseEnabled,
		touchEnabled,
		v47,
		setState2,
		setState3,
		setState,
		v19,
		v46,
		v36,
		v20,
		v8,
		v50,
		v51,
		v52,
		nil,
		nil,
		nil,
		nil,
		nil
	}
	local v53 = if FFlagAppChatMessageModelOnDemand and not FFlagAppChatSignalsReplyStore then v35 else nil
	local v54 = if FFlagAppChatMessageModelOnDemand then v27 else nil
	local closeKeyboard = if FFlagAppChatMessageModelOnDemand then joined.closeKeyboard else nil
	local v55 = if fFlagAppChatEnableReactions then v21 else nil
	v48[17], v48[18], v48[19], v48[20], v48[21] = v53, v54, closeKeyboard, v55, if fFlagAppChatEnableReactions then v9 else nil
	v18 = useCallback3(fn3, v48)

	if ref5 then
		ref5.current = v18
	end

	local v57 = React.useCallback(function(p3, p4)
		if UserInputService.TouchEnabled and v45 then
			v45.onInputBegan(p3, p4)

			messageFtuxTooltipDismissSignal.dismiss(messageFtuxTooltipVariant.Replies)
		end

		v47(React.Event.InputBegan, p4, ChatMessageContainerConstants.INPUT_BEGAN_DELAY_MILLISEC)
	end, { v47, v45 })

	local v58 = React.useCallback(function(p3)
		v18(React.Event.InputEnded)
	end, { v18 })

	local v59 = React.useCallback(function(p3)
		v18(React.Event.MouseEnter)
	end, { v18 })

	local v60 = React.useCallback(function(p3)
		v18(React.Event.MouseLeave)
	end, { v18 })

	local v61 = React.useCallback(function(p3)
		v18(React.Event.TouchTap)
	end, { v18 })

	local v62 = React.useCallback(function(p3)
		v18(React.Event.MouseButton1Down)
	end, { v18 })

	local senderTargetId = joined.repliesTo and joined.repliesTo.senderTargetId

	local function getDisplayNameText(p3, p4)
		local v63 = v37 == joined.senderUserId
		local v64 = joined.senderUserId == joined.repliesTo.senderTargetId
		local v65 = v37 == joined.repliesTo.senderTargetId

		if not senderTargetId then
			return p3
		end

		local conversationType = v31 and v31.conversationType

		if
			conversationType == Conversation.Type.ONE_TO_ONE_CONVERSATION
			or conversationType == Conversation.Type.MULTI_USER_CONVERSATION
		then
			return getReplyLabelDescriptor({
				senderIsLocalUser = v63,
				senderRepliedToSelf = v64,
				senderRepliedToLocalUser = v65,
				isGroup = conversationType == Conversation.Type.MULTI_USER_CONVERSATION,
				senderName = p3,
				repliedToName = p4
			})
		end

		return joined.unknownUserKey
	end

	local senderTargetIds = { joined.senderUserId }

	if senderTargetId then
		table.insert(senderTargetIds, joined.repliesTo.senderTargetId)
	end

	local v63 = nil
	local v64 = nil

	if FFlagAppChatUseUserProfileHydration then
		v64 = useProfileNames(senderTargetIds)
	else
		v63 = UserProfiles.Hooks.useUserProfilesFetch({
			userIds = senderTargetIds,
			query = UserProfiles.Queries.userProfilesCombinedNameAndUsernameByUserIds
		})
	end

	local v65, v66

	if FFlagAppChatUseUserProfileHydration then
		local v67 = getCombinedNameFromProfileNames(v64, joined.senderUserId)

		local v68 = if senderTargetId then getCombinedNameFromProfileNames(v64, joined.repliesTo.senderTargetId) else nil

		if v64 == nil or v64.status == dataStatus.Ready then
			v65 = false
		else
			v65 = v67 == nil or senderTargetId and v68 == nil
		end

		if not v65 then
			if senderTargetId then
				v66 = getDisplayNameText(v67 or joined.unknownUserKey, v68 or joined.unknownUserKey)
			else
				v66 = v67 or joined.unknownUserKey
			end
		end
	elseif v63.data then
		v65 = false
		v66 = UserProfiles.Selectors.getCombinedNameFromId(v63.data, joined.senderUserId)
			or joined.unknownUserKey

		if senderTargetId then
			v66 = getDisplayNameText(
				v66,
				UserProfiles.Selectors.getCombinedNameFromId(v63.data, joined.repliesTo.senderTargetId) or joined.unknownUserKey
			)
		end
	else
		v65 = true
	end

	local displayName = useLocalization(senderTargetId and { displayName = v66 } or {}).displayName or v66

	local v67 = React.useCallback(function()
		local vector2_3 = Vector2.new(math.max(1, joined.messageMaxWidth - ChatMessageContainerConstants.TAIL_WIDTH), 1e999)
		local textSize = getTextSize(
			displayName,
			v14.Font.BaseSize * v14.Font.Footer.RelativeSize,
			v16.Typography.CaptionSmall.Font,
			vector2_3,
			{ addTemporaryPadding = false }
		)

		return UDim2.new(0, textSize.X, 0, textSize.Y)
	end, {
		v14.Font.BaseSize * v14.Font.Footer.RelativeSize,
		v14.Font.Footer.Font,
		joined.messageMaxWidth - ChatMessageContainerConstants.TAIL_WIDTH,
		displayName,
		v16.Typography.CaptionSmall.Font
	})
	local v68

	if joined.showDateTime then
		v68 = 0
	else
		v68 = (if joined.isNewSender or senderTargetId then ChatMessageContainerConstants.CHAT_MESSAGE_MAX_SPACE else ChatMessageContainerConstants.CHAT_MESSAGE_MIN_SPACE) + joined.messageTypePaddingOffset
	end

	local left = v15.left
	local v69 = left + v16.Size.Size_700
	local left2 = joined.isIncoming and Enum.HorizontalAlignment.Left or Enum.HorizontalAlignment.Right

	local state5, setState4 = React.useState(false)
	local v70 = React.useCallback(function()
		if getFFlagDebugAppChat() then
			setState4(function(p3): boolean
				return not p3
			end)
		end
	end, { setState4 })

	local v71 = state5 or joined.moderated or joined.filteredForReceivers or v8
	local v72

	if state5 then
		v72 = joined.messageId
	elseif v8 then
		v72 = joined.messageHiddenNoticeText
	else
		v72 = joined.moderated and joined.messageModeratedNoticeText or joined.messageDefaultNoticeText
	end

	local v73 = React.useMemo(function()
		return React.createElement(Foundation.Icon, {
			name = Foundation.Enums.IconName.TriangleExclamation,
			size = Foundation.Enums.IconSize.Large,
			style = v16.Color.System.Alert,
			LayoutOrder = joined.isIncoming and 0 or 3
		})
	end, { v16, v14, joined.isIncoming })

	if not (joined.failed or joined.moderated) then
		if v28 then
			v73 = React.createElement(Options, {
				LayoutOrder = joined.isIncoming and 2 or 1,
				isIncoming = joined.isIncoming,
				handleEvent = v18,
				emitImpressionTelemetryEvent = v29,
				showReactionButton = if fFlagAppChatEnableReactions then v9 else nil
			})
		else
			v73 = nil
		end
	end

	local isIncoming = joined.isIncoming
	local v74

	if v45 and v45.swipeProgress then
		v74 = v45.swipeProgress:map(function(p3)
			local v75 = 1 - math.pow(p3, 3)
			return { Color3 = v16.Color.Content.Default.Color3, Transparency = v75 }
		end)
	else
		v74 = nil
	end

	local v75

	if v45 and v45.swipeOffset then
		v75 = v45.swipeOffset:map(function(p3)
			if v17.direction ~= SwipeDirection.Right then
				p3 = -p3
			end

			return UDim2.new(0, p3, 0, 0)
		end)
	else
		v75 = nil
	end

	local v76

	if v45 and v45.swipeProgress then
		v76 = v45.swipeProgress:map(function(p3)
			return v17.messagePosition + UDim2.new(0, p3 * v17.iconOffset, 0, 0)
		end)
	else
		v76 = nil
	end

	local function renderMessage()
		local createElement = React.createElement
		local v78 = {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			AutomaticSize = Enum.AutomaticSize.Y,
			LayoutOrder = 2,
			Size = UDim2.new(1, 0, 0, 0),
			Position = v75,
			[React.Event.MouseEnter] = v59,
			[React.Event.MouseLeave] = v60
		}
		local v79 = {
			Padding = React.createElement("UIPadding", {
				PaddingTop = UDim.new(0, v68),
				PaddingLeft = UDim.new(0, joined.thumbnail and left or v69),
				PaddingRight = UDim.new(0, v15.right - 0)
			}),
			Layout = React.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalAlignment = left2
			}),
			AvatarContainer = 0,
			MessageWithDisplayName = 0
		}

		local v80 = if joined.thumbnail then React.createElement(Foundation.View, {
			tag = {
				["col auto-x size-0-full"] = true,
				["align-y-top"] = false,
				["align-y-bottom"] = FFlagAppChatAlignAvatarToMessageGroupBottom
			},
			LayoutOrder = 1,
			padding = v9 and v10 and { bottom = UDim.new(0, v16.Size.Size_600) } or nil
		}, {
			Avatar = React.createElement(Foundation.View, { tag = "size-700-700" }, {
				AvatarCircle = React.createElement(userTile, {
					userId = joined.senderUserId,
					layoutMode = layoutMode.compact,
					userPresenceType = userPresence.None,
					layoutOrder = 1,
					onActivated = v13
				})
			})
		}) else nil
		v79.AvatarContainer = v80

		local createElement2 = React.createElement
		local v82 = {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			LayoutOrder = 2,
			AutomaticSize = Enum.AutomaticSize.Y,
			Size = UDim2.new(1, joined.isIncoming and -v69 or 0, 0, 0)
		}

		local createElement3 = React.createElement
		local v84 = {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = left2,
			SortOrder = 0
		}

		local v85 = if fFlagAppChatEnableReactions then Enum.SortOrder.LayoutOrder else nil
		v84.SortOrder = v85
		local children = {
			Layout = createElement3("UIListLayout", v84),
			Padding = React.createElement("UIPadding", {
				PaddingLeft = UDim.new(0, joined.isIncoming and v16.Size.Size_200 or 0)
			}),
			DisplayNameContainer = 0,
			MessageWithIcons = 0,
			MessageReactionChip = 0
		}

		local v86 = shouldShowName

		if v86 then
			local createElement4 = React.createElement
			local v88 = {
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				Size = UDim2.new(0, joined.messageMaxWidth - ChatMessageContainerConstants.TAIL_WIDTH, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				LayoutOrder = 1
			}

			local createElement5 = React.createElement
			local v91 = {
				PaddingLeft = UDim.new(0, ChatMessageContainerConstants.GROUPED_MESSAGE_DISPLAY_NAME_LEFT_PADDING),
				PaddingRight = 0,
				PaddingBottom = 0
			}

			local v92 = if isIncoming then UDim.new(0, 0) else UDim.new(0, ChatMessageContainerConstants.TAIL_WIDTH)
			v91.PaddingRight = v92

			local v93 = if senderTargetId then UDim.new(0, ChatMessageContainerConstants.REPLIED_DISPLAY_NAME_BOTTOM_PADDING) else UDim.new(
				0,
				ChatMessageContainerConstants.GROUPED_MESSAGE_DISPLAY_NAME_BOTTOM_PADDING
			)
			v91.PaddingBottom = v93
			local v89 = {
				Padding = createElement5("UIPadding", v91),
				DisplayName = 0,
				ShimmerName = 0
			}
			local v94

			if not v65 then
				local createElement6 = React.createElement
				local v96 = {
					BackgroundTransparency = 1,
					BorderSizePixel = 0,
					FontFace = normalizeFontFace(v16.Typography.CaptionSmall.Font),
					Size = v67(),
					AnchorPoint = 0,
					Position = 0,
					Text = 0,
					TextColor3 = 0,
					TextSize = 0,
					TextTransparency = 0,
					TextXAlignment = 0,
					TextYAlignment = 0
				}
				local v97 = if isIncoming then Vector2.new(0, 0) else Vector2.new(1, 0)
				v96.AnchorPoint = v97
				local v98 = if isIncoming then UDim2.fromScale(0, 0) else UDim2.fromScale(1, 0)
				v96.Position = v98
				v96.Text = displayName
				v96.TextColor3 = v14.Theme.TextDefault.Color
				v96.TextSize = v14.Font.BaseSize * v14.Font.Footer.RelativeSize
				v96.TextTransparency = v14.Theme.TextDefault.Transparency

				local v99 = if isIncoming then Enum.TextXAlignment.Left else Enum.TextXAlignment.Right
				v96.TextXAlignment = v99

				v96.TextYAlignment = Enum.TextYAlignment.Top
				v94 = createElement6("TextLabel", v96)
			end

			v89.DisplayName = v94
			local v95

			if v65 then
				local createElement6 = React.createElement
				local v98 = if isIncoming then Vector2.new(0, 0) else Vector2.new(1, 0)
				local v99 = if isIncoming then UDim2.fromScale(0, 0) else UDim2.fromScale(1, 0)
				v95 = createElement6(skeleton, {
					AnchorPoint = v98,
					Position = v99,
					Size = UDim2.new(0, ChatMessageContainerConstants.SHIMMER_WIDTH, 0, ChatMessageContainerConstants.SHIMMER_HEIGHT),
					LayoutOrder = 2
				})
			end

			v89.ShimmerName = v95
			v86 = createElement4("Frame", v88, v89)
		end

		children.DisplayNameContainer = v86

		local createElement4 = React.createElement
		local v88 = {}
		v88.BackgroundTransparency = 1
		v88.BorderSizePixel = 0
		v88.LayoutOrder = 2
		v88.AutomaticSize = Enum.AutomaticSize.Y

		local v89 = if FFlagAppChatConsoleFocusFixes then UDim2.new(1, 0, 0, 0) else UDim2.new(1, joined.isIncoming and -v69 or 0, 0, 0)
		v88.Size = v89

		v88.Selectable = if FFlagAppChatConsoleFocusFixes then not v8 else nil
		v88.ref = if FFlagAppChatConsoleFocusFixes then v25 else nil
		local selectionGained = React.Event.SelectionGained
		v88[selectionGained] = if FFlagAppChatConsoleFocusFixes then v26 else nil
		local v93 = {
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

		local v94 = if state then React.createElement("UISizeConstraint", {
			MinSize = Vector2.new(0, state)
		}) else nil
		v93.PickerBubbleSpace = v94

		v93.Message = joined.renderMessage({
			LayoutOrder = joined.isIncoming and 1 or 2,
			[React.Event.InputBegan] = v57,
			[React.Event.InputEnded] = v58,
			[React.Event.TouchTap] = v61,
			[React.Event.MouseButton1Down] = v62,
			ref = if fFlagAppChatEnableReactions then ref6 else nil,
			Visible = if fFlagAppChatEnableReactions then not v22 else nil
		}, {
			isPressed = state2,
			Icons = v73,
			bubbleRef = if FFlagAppChatConsoleFocusFixes then ref2 else nil,
			ref = ref
		})

		local v100 = if joined.isLastIncomingChatMessage and not v8 then React.createElement(messageFtuxTooltip, {
			variant = messageFtuxTooltipVariant.Replies,
			messageRef = ref,
			isReversed = joined.isIncoming
		}) else nil
		v93.MessageFtuxTooltip = v100
		children.MessageWithIcons = createElement4("Frame", v88, v93)

		local v101 = if v9 then React.createElement(module36, {
			conversationId = joined.conversationId,
			messageId = joined.messageId,
			isIncoming = joined.isIncoming,
			layoutOrder = 3,
			isHidden = v22
		}) else nil
		children.MessageReactionChip = v101
		v79.MessageWithDisplayName = createElement2("Frame", v82, children)
		local element = createElement("Frame", v78, v79)

		if v8 then
			return element
		end

		return React.createElement(
			Foundation.View,
			{
				tag = "size-full-0 auto-y",
				ClipsDescendants = false,
				LayoutOrder = 2,
				ZIndex = 2
			},
			{
				ReplyIconFilled = React.createElement(Foundation.Icon, {
					name = v17.iconName,
					size = Foundation.Enums.IconSize.Medium,
					variant = Foundation.Enums.IconVariant.Filled,
					AnchorPoint = v17.iconAnchorPoint,
					Position = v76,
					style = v74,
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
	local v78 = {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		["AutomaticSize"] = Enum.AutomaticSize.Y,
		Size = UDim2.new(1, 0, 0, 0),
		Text = getFFlagDebugAppChat() and "" or nil
	}
	local activated = React.Event.Activated

	if not getFFlagDebugAppChat() then
		v70 = nil
	end

	v78[activated] = v70
	local v79 = {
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

	if v71 then
		local createElement2 = React.createElement
		local v81 = {
			Font = joined.Font,
			HorizontalAlignment = left2,
			LayoutOrder = 3,
			Text = v72,
			TextColor3 = 0,
			TextTransparency = 0,
			TextXAlignment = 0,
			TextSize = 0,
			margin = 0,
			maxWidth = 0,
			width = 0
		}

		local v82 = if v8 then v16.Color.Content.Muted.Color3 else joined.moderated and v14.Theme.Alert.Color or v14.Theme.UIDefault.Color
		v81.TextColor3 = v82

		local v83 = if v8 then v16.Color.Content.Muted.Transparency else joined.moderated and v14.Theme.Alert.Transparency or v14.Theme.UIDefault.Transparency
		v81.TextTransparency = v83

		v81.TextXAlignment = joined.isIncoming and Enum.TextXAlignment.Left or Enum.TextXAlignment.Right
		v81.TextSize = v16.Typography.CaptionSmall.FontSize

		v81.margin = {
			top = v16.Padding.Small,
			left = joined.isIncoming and v69 + ChatMessageContainerConstants.NOTICE_HORIZONTAL_PADDING or 0,
			right = joined.isIncoming and 0 or v15.right or 0,
			bottom = 0
		}

		v81.maxWidth = joined.parentWidth
		v81.width = UDim.new(1, joined.isIncoming and -v69 or 0)
		v71 = createElement2(NoticeText, v81)
	end

	v79.Notice = v71

	v79.debug = joined.debugElement or nil
	return createElement(v7, v78, v79)
end

return LUAUWEAVE_MODULE_GLOBALS_hQj_ChatMessageContainer
