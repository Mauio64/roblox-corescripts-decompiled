local HttpService = game:GetService("HttpService")
local IXPService = game:GetService("IXPService")

local Logger = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/Logger")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")
local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Cryo")
local RoactNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/RoactNavigation")
local universalAppPolicy = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/UniversalAppPolicy").UniversalAppPolicy
local ChatConversation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/ChatConversation")
local PendingStateConversationPage = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/PendingState/PendingStateConversationPage")

local RoactChatAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/LegacyAnalytics/RoactChatAnalytics")
local useAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/LegacyAnalytics/useAnalytics")

local selectMessagesPure = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/Messages/Selectors/selectMessagesPure")
local ConversationChannels = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Models/ConversationChannels")
local Conversation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Models/Conversation")
local GenericDialogType = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatDetails/Dialogs/GenericDialogType")

local AppChatNetworking = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChatNetworking")
local mapDispatchToProps = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/mapDispatchToProps")
local useGetConversationFromId = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useGetConversationFromId")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Localization").Hooks.useLocalization
local useEffect = React.useEffect
local useLocalUserId = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/RobloxAppHooks").useLocalUserId
local useDispatch = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/RoactUtils").Hooks.RoactRodux.useDispatch
local useMapDispatch = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useMapDispatch")
local useGetUserFromId = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useGetUserFromId")
local useGetUsersTyping = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useGetUsersTyping")
local useSignalState = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SignalsReact").useSignalState
local GetReplyingToStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetReplyingToStore")
local GetConversationMessageViewModelStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetConversationMessageViewModelStore")
local useReplyingToMessage = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/MessageInteraction/ReplyingContext/useReplyingToMessage")

local useReplyingToMessageDispatch = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/MessageInteraction/ReplyingContext/useReplyingToMessageDispatch")
local FFlagAppChatSignalsReplyStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatSignalsReplyStore")
local FFlagAppChatUseUserProfileHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatUseUserProfileHydration")
local UserProfiles = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/UserProfiles")
local dataStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/DataHydration").DataStatus
local useProfileNames = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useProfileNames")
local getCombinedNameFromProfileNames = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Users/getCombinedNameFromProfileNames")

local getConversationTitle = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Conversations/getConversationTitle")
local getOtherParticipants = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Conversations/getOtherParticipants")
local useRecipientIds = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useRecipientIds")
local useIsUserPending = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useIsUserPending")
local useChatIsVisible = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useChatIsVisible")
local useSelector = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/RoactUtils").Hooks.RoactRodux.useSelector
local useIsExternalNavigationAvailable = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useIsExternalNavigationAvailable")
local useIsInExperience = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useIsInExperience")
local useIsChatUserMessagesEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useIsChatUserMessagesEnabled")
local chatInputBoxDisabledPressedSignal = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/InterventionShared").Signals.chatInputBoxDisabledPressedSignal
local RoduxNetworking = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Http/RoduxNetworking")
local useChatTimeoutDetails = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useChatTimeoutDetails")
local useChatTimeoutDetailsFromHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useChatTimeoutDetailsFromHydration")
local ChatDetailsTelemetryLayer = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Telemetry/Layers/ChatDetailsTelemetryLayer")
local ChatConversationTelemetryState = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Contexts/TelemetryState/ChatConversationTelemetryState")
local useTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Telemetry/useTelemetry")
local ChatConversationTelemetryEvents = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/ChatConversationTelemetryEvents")
local useIsChatEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useIsChatEnabled")
local interventionTreatmentShownSignal = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/InterventionShared").Signals.interventionTreatmentShownSignal
local useSignal = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/RoactUtils").Hooks.useSignal
local constants = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/InterventionShared").Utils.Constants
local getAllRemainingOlderMessages = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/Messages/Thunks/getAllRemainingOlderMessages")
local getOlderMessages = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/Messages/NetworkRequests/getOlderMessages")
local useCallbackWithDynamicConversationId = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useCallbackWithDynamicConversationId")
local useShouldShowConversationOverlay = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useShouldShowConversationOverlay")
local useKeybind = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/App/Hooks/useKeybind")
local EnumScreens = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/EnumScreens")
local EnumMessageTypes = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/EnumMessageTypes")
local EnumCustomEntryTypes = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/EnumCustomEntryTypes")
local FFlagAppChatPerfTracking = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatPerfTracking")
local FFlagAppChatMessageTTIMilestones = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatMessageTTIMilestones")
local AppChatPerfTracker = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Telemetry/AppChatPerfTracker")

local getFFlagEnableAppChatInExperience = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SharedFlags").GetFFlagEnableAppChatInExperience
local fFlagTCUpsellModalEnabled_DEV = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SharedFlags").FFlagTCUpsellModalEnabled_DEV
local fFlagDebugEnableTCDoubleOptIn_DEV = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SharedFlags").FFlagDebugEnableTCDoubleOptIn_DEV
local fFlagAppChatShowOSAOnPageEntry = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SharedFlags").FFlagAppChatShowOSAOnPageEntry
local fFlagAppChatReactiveFeatureRestrictions = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SharedFlags").FFlagAppChatReactiveFeatureRestrictions
local fFlagAppChatUniversalFeatureRestriction = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SharedFlags").FFlagAppChatUniversalFeatureRestriction

local FIntAppChatGetAllMessagesDepth = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FIntAppChatGetAllMessagesDepth")

local fFlagAppChatNavigateBackIfOSAUnacknowledged = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SharedFlags").FFlagAppChatNavigateBackIfOSAUnacknowledged
local shouldShowOSAForConversation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Utils/shouldShowOSAForConversation")
local SignalsMigrationConfig = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/SignalsMigrationConfig")
local useMessageItemList = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useMessageItemList").useMessageItemList
local shouldShowU13ChatOptInForConversation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Utils/shouldShowU13ChatOptInForConversation")
local navigateWithOsaGate = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Utils").navigateWithOsaGate
local FFlagAppChatConversationLoadingSkeleton = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatConversationLoadingSkeleton")
local FFlagAppChatUseDataHydrationForChatTimeouts = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatUseDataHydrationForChatTimeouts")

local isSyntheticSystemMessageId = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatConversation/Utils/isSyntheticSystemMessageId")
local seedConversationTopModalFromRequest = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Sdui/seedConversationTopModalFromRequest")

local defineFastFlag = game:DefineFastFlag("AppChatConversationPageSyntheticSystemMessageIxpEnabled", false)

local defineFastString = game:DefineFastString(
	"AppChatConversationPageSyntheticSystemMessageIxpLayer",
	"Party.ConversationPage"
)

local function isOverlayNavigation(p2)
	return p2 and p2.action and p2.action.params and p2.action.params.isOverlay or false
end

local v5 = {
	topBarHeight = 0,
	wideMode = false,
	chatInputPlaceholderKey = "Feature.Chat.Label.ChatInputPlaceholder",
	replyChatInputPlaceholderKey = "Feature.Chat.Label.ReplyChatInputPlaceholder",
	replyToYourselfChatInputPlaceholderKey = "Feature.Chat.Label.ReplyToYourselfChatInputPlaceholder",
	messageDefaultNoticeKey = "Feature.Chat.Message.Default",
	messageModeratedNoticeKey = "Feature.Chat.Message.MessageContentModerated",
	newTextKey = "Feature.Chat.Label.New",
	schedulePartyTextKey = "Feature.Squads.Action.ScheduleParty",
	messageHiddenNoticeKey = "Feature.Chat.Label.MessageNotAvailable",
	networkErrorTextKey = "Feature.Toast.NetworkingError.SomethingIsWrong",
	notImplementedMessageTypeKey = "Feature.Chat.Label.NotImplementedMessageType",
	viewProfileOnAvatarPressed = true,
	unknownUserTextKey = "Feature.Chat.Label.UnknownUser",
	oneUserTyping = {
		"Feature.Chat.Message.OneUserTyping",
		DISPLAY_NAME = ""
	},
	twoUsersTyping = {
		"Feature.Chat.Message.TwoUsersTyping",
		DISPLAY_NAME_1 = "",
		DISPLAY_NAME_2 = ""
	},
	severalUsersTyping = "Feature.Chat.Message.SeveralUsersTyping",
	pendingStateBodyKey = "Feature.Chat.Message.ChatIsUnfiltered",
	connectUnavailableWithUserKey = "Feature.Chat.RobloxConnectUnavailableWithUser",
	chatUnavailableWithUserKey = "Feature.Chat.Message.ChatUnavailableWithUser",
	getReadingMessagesIsEnabled = function() end,
	updateConversationTitle = function(p2) end,
	navigateToScreen = function() end,
	inputBarDisabledKey = "Feature.Chat.Label.ChatDisabled",
	navigateToChatLanding = function() end,
	releaseInputBarFocus = function() end,
	navigateToSquadLobby = function() end,
	navigateToConversationOverlay = function() end,
	getCanAccessParty = true
}

local function isNameSettled(p2, p3): boolean
	return p2 ~= nil and (p2.status ~= dataStatus.NotReady or getCombinedNameFromProfileNames(p2, p3) ~= nil)
end

local function getOsaState(data, p2, p3, p4)
	local fetchedOldestMessage = data and data.fetchedOldestMessage

	local v6 = not data or data.conversationType ~= Conversation.Type.MULTI_USER_CONVERSATION

	local v7 = data
		and v6
		and (data.source == "friends" or data.osaAcknowledgementStatus == Conversation.OsaAcknowledgementStatus.Unacknowledged or data.osaAcknowledgementStatus == Conversation.OsaAcknowledgementStatus.Acknowledged)

	local v8 = data and data.osaAcknowledgementStatus == Conversation.OsaAcknowledgementStatus.Unacknowledged
	local v9 = data and data.source == "friends"
	local v10 = v7 and v8 and not v9
	local v11 = v7 and (fetchedOldestMessage or v9)
	local v12, v13

	if FFlagAppChatConversationLoadingSkeleton then
		v12 = v10 or v11
		local v14 = if v12 then getOtherParticipants(data, p2)[1] else nil

		if v14 == nil then
			v13 = true
		elseif FFlagAppChatUseUserProfileHydration then
			v13 = not (p4 == nil) and (p4.status ~= dataStatus.NotReady or getCombinedNameFromProfileNames(p4, v14) ~= nil)

			if not v13 then
				if p3 == nil or p3.error == nil then
					if p3 == nil or p3.data == nil then
						v13 = false
					else
						v13 = UserProfiles.Selectors.getCombinedNameFromId(p3.data, v14) ~= nil
					end
				else
					v13 = true
				end
			end
		elseif p3 == nil or p3.error == nil then
			if p3 == nil or p3.data == nil then
				v13 = false
			else
				v13 = UserProfiles.Selectors.getCombinedNameFromId(p3.data, v14) ~= nil
			end
		else
			v13 = true
		end
	end

	return {
		shouldShowOsaCardInConversation = v7,
		fetchedOldestMessage = fetchedOldestMessage,
		shouldShowOsaCardOnInitialLoad = v10,
		shouldShowOsaCardNow = v11,
		isFriendsConversation = v9,
		willShowOsaCard = v12,
		isOsaCardReady = v13
	}
end

function LUAUWEAVE_MODULE_GLOBALS_hNY_ChatConversationContainer(p2)
	local joined = Cryo.Dictionary.join(v5, p2)
	local v6 = useAnalytics()
	local v7 = React.useCallback(function(p3)
		v6:navigate(RoactChatAnalytics.NavigationEvents.ChatConversationProfile)
		joined.openViewProfile(p3)
	end, { joined.openViewProfile, v6 })
	local v8 = useMapDispatch(mapDispatchToProps)
	local v9 = useGetConversationFromId(joined.conversationId)

	local v10 = useRecipientIds(v9)
	local success, result = pcall(function()
		return HttpService:JSONEncode(v10)
	end)

	local v12 = nil
	local v13 = nil
	local v14 = useLocalUserId()
	local v15 = useChatIsVisible()
	local v16 = useIsChatUserMessagesEnabled()
	local v17 = useIsChatEnabled()
	local v18 = useDispatch()

	if FFlagAppChatPerfTracking and FFlagAppChatMessageTTIMilestones and AppChatPerfTracker.Hooks then
		local v19 = AppChatPerfTracker.getEventName(AppChatPerfTracker.Events.ChatConversationTTI) or ""

		AppChatPerfTracker.Hooks.useTTIRenderAndMountedTracking(v19)
	end

	useEffect(function()
		if not v17 then
			joined.navigateToChatLanding()
		end
	end, { v17, joined.navigateToChatLanding })

	if fFlagAppChatNavigateBackIfOSAUnacknowledged then
		local v19

		if joined.navigation and joined.navigation.getParam then
			v19 = joined.navigation.getParam("isNavigatedFromGroupOSAJoin", false)
		else
			v19 = false
		end

		if fFlagAppChatShowOSAOnPageEntry then
			useEffect(function()
				if joined.navigation and joined.navigation.addListener then
					local v20 = joined.navigation.addListener(RoactNavigation.Events.WillFocus, function()
						navigateWithOsaGate({
							conversationId = joined.conversationId,
							dispatch = v18,
							onAccepted = function() end,
							onDeclined = function()
								joined.navigateToChatLanding()
							end
						})
					end)
					return function()
						if v20 then
							v20:remove()
						end
					end
				end
			end, { joined.navigation, joined.conversationId, v18 })
		else
			useEffect(function()
				if not v19 and shouldShowOSAForConversation(v9) then
					joined.navigateToChatLanding()
				end
			end, { v9, joined.navigateToChatLanding, v19 })
		end
	end

	if fFlagAppChatShowOSAOnPageEntry then
		useEffect(function()
			if not v9 then
				return
			end

			local v19 = shouldShowOSAForConversation(v9)
			local v20 = shouldShowU13ChatOptInForConversation(v9)

			if v19 or v20 then
				navigateWithOsaGate({
					conversationId = joined.conversationId,
					dispatch = v18,
					onAccepted = function() end,
					onDeclined = function()
						joined.navigateToChatLanding()
					end
				})
			end
		end, { v9, joined.conversationId, v18 })
	end

	useSignal(interventionTreatmentShownSignal, React.useCallback(function(p3)
		if
			p3 == constants.TreatmentType.PartyChatNudgeDialog
			or p3 == constants.TreatmentType.PartyChatTimeoutDialog
		then
			joined.releaseInputBarFocus()
		end
	end, { joined.releaseInputBarFocus }))

	if FFlagAppChatUseUserProfileHydration then
		v13 = useProfileNames(getOtherParticipants(v9, v14))
	else
		v12 = UserProfiles.Hooks.useUserProfilesFetch({
			userIds = getOtherParticipants(v9, v14),
			query = UserProfiles.Queries.userProfilesCombinedNameAndUsernameByUserIds
		})
	end

	local v19 = getConversationTitle(v9)

	local v20 = useGetUserFromId()
	local v21 = useGetUsersTyping(joined.conversationId)

	local ref = React.useRef({
		itemList = {},
		previousMessagesState = {},
		previousSendingMessagesState = {},
		previousMessagesResult = {}
	})
	local v22

	if SignalsMigrationConfig.shouldReadMessageListFromSignalsStore then
		v22 = useMessageItemList(joined.conversationId, v20, v14, v9)
	else
		v22 = nil
	end

	local v23 = React.useMemo(function()
		if SignalsMigrationConfig.shouldReadMessageListFromSignalsStore then
			return v22
		end

		local v24 = FFlagAppChatPerfTracking
			and FFlagAppChatMessageTTIMilestones
			and AppChatPerfTracker.isActive(AppChatPerfTracker.Events.ChatConversationTTI, {
				conversationId = joined.conversationId
			})

		if v24 then
			local v25 = { conversationId = joined.conversationId }
			AppChatPerfTracker.trackMilestone(
				AppChatPerfTracker.Events.ChatConversationTTI,
				AppChatPerfTracker.Milestone.DataProcessingStarted.Name,
				v25
			)

			AppChatPerfTracker.trackSubphase(
				AppChatPerfTracker.Events.ChatConversationTTI,
				AppChatPerfTracker.Milestone.DataProcessingStarted.Name,
				AppChatPerfTracker.Milestone.DataProcessingStarted.Subphase.DataUpdate,
				v25
			)
		end

		ref.current = selectMessagesPure(
			{
				conversation = v9,
				conversationId = joined.conversationId,
				Users = v20,
				localUserId = v14
			},
			ref.current
		)

		if v24 then
			local v25 = { conversationId = joined.conversationId }
			AppChatPerfTracker.trackMilestone(
				AppChatPerfTracker.Events.ChatConversationTTI,
				AppChatPerfTracker.Milestone.DataProcessingCompleted.Name,
				v25
			)

			AppChatPerfTracker.trackSubphase(
				AppChatPerfTracker.Events.ChatConversationTTI,
				AppChatPerfTracker.Milestone.DataProcessingCompleted.Name,
				AppChatPerfTracker.Milestone.DataProcessingCompleted.Subphase.DataUpdate,
				v25
			)
		end

		return ref.current.itemList
	end, { v9, joined.conversationId, v20, v14, v22 })

	local v25 = v9
	local v26 = if FFlagAppChatUseUserProfileHydration then v13 else nil
	local v27 = getOsaState(v25, v14, v12, v26)

	local v28 = React.useMemo(function()
		local v29 = {}

		if v27.shouldShowOsaCardOnInitialLoad and not v27.fetchedOldestMessage then
			return v29
		end

		local clone = table.clone(v23)

		if v27.shouldShowOsaCardNow then
			table.insert(clone, {
				messageType = EnumMessageTypes.Custom,
				customEntryType = EnumCustomEntryTypes.OsaContextCardOneToOne,
				stable_key = EnumCustomEntryTypes.OsaContextCardOneToOne
			})
		end

		return clone
	end, {
		v23,
		v9,
		v27.shouldShowOsaCardOnInitialLoad,
		v27.shouldShowOsaCardInConversation,
		v27.shouldShowOsaCardNow,
		v27.fetchedOldestMessage
	})
	local v29

	if FFlagAppChatConversationLoadingSkeleton then
		local v30 = useSelector(function(p3)
			return AppChatNetworking.rodux.GetOlderMessages.getStatus(p3, joined.conversationId)
		end)
		local v31, v32

		if v27.isFriendsConversation then
			v31 = v27.isOsaCardReady
			v32 = v27.willShowOsaCard
		elseif v27.shouldShowOsaCardOnInitialLoad then
			v31 = v27.fetchedOldestMessage == true and v27.isOsaCardReady
			v32 = true
		else
			v31 = v30 == RoduxNetworking.Enum.NetworkStatus.Done or v27.fetchedOldestMessage == true
			v32 = v30 == RoduxNetworking.Enum.NetworkStatus.NotStarted
				or v30 == RoduxNetworking.Enum.NetworkStatus.Fetching
		end

		local ref2 = React.useRef({ conversationId = nil, hasLoadedFirstPage = false })

		if ref2.current.conversationId ~= joined.conversationId then
			ref2.current = {
				conversationId = joined.conversationId,
				hasLoadedFirstPage = false
			}
		end

		ref2.current.hasLoadedFirstPage = ref2.current.hasLoadedFirstPage or v31

		v29 = v9 and not ref2.current.hasLoadedFirstPage and v32
	else
		v29 = false
	end

	local v30

	if FFlagAppChatUseUserProfileHydration then
		v30 = getCombinedNameFromProfileNames(v13, v21[1] and v21[1].id)
	elseif v21[1] and v12.data then
		v30 = UserProfiles.Selectors.getCombinedNameFromId(v12.data, v21[1].id)
	end

	local v31

	if FFlagAppChatUseUserProfileHydration then
		v31 = getCombinedNameFromProfileNames(v13, v21[2] and v21[2].id)
	elseif v21[2] and v12.data then
		v31 = UserProfiles.Selectors.getCombinedNameFromId(v12.data, v21[2].id)
	end

	local v32 = true

	if #v21 == 1 and not v30 then
		v32 = false
	elseif #v21 == 2 and not (v30 and v31) then
		v32 = false
	end

	local v33 = getFFlagEnableAppChatInExperience() and useIsInExperience()

	local v34 = if FFlagAppChatSignalsReplyStore then GetReplyingToStore(false) else nil

	local conversationMessageStore = if FFlagAppChatSignalsReplyStore then GetConversationMessageViewModelStore(false).conversationMessageStore else nil

	local v35 = nil
	local v36 = nil
	local v37 = nil
	local v38 = nil
	local v39 = nil

	if FFlagAppChatSignalsReplyStore then
		v37 = useSignalState(v34.getMessageId)

		if v37 then
			local v40 = conversationMessageStore.messages(false)[v37]
			local sender_user_id = if v40 and v40.sender_user_id then tostring(v40.sender_user_id) else nil
			v39 = sender_user_id == v14

			if FFlagAppChatUseUserProfileHydration then
				if not v39 then
					v38 = getCombinedNameFromProfileNames(v13, sender_user_id)
				end
			elseif not (v39 or not (sender_user_id and v12.data)) then
				v38 = UserProfiles.Selectors.getCombinedNameFromId(v12.data, sender_user_id)
			end
		end
	else
		v35 = useReplyingToMessage()
		v36 = useReplyingToMessageDispatch()

		if v35 then
			v39 = v35.senderTargetId == v14

			if FFlagAppChatUseUserProfileHydration then
				if not v39 then
					v38 = getCombinedNameFromProfileNames(v13, v35.senderTargetId)
				end
			elseif not (v39 or not v12.data) then
				v38 = UserProfiles.Selectors.getCombinedNameFromId(v12.data, v35.senderTargetId)
			end
		end
	end

	local v40 = useLocalization({
		chatInputPlaceholder = joined.chatInputPlaceholderKey,
		replyChatInputPlaceholder = {
			joined.replyChatInputPlaceholderKey,
			DISPLAY_NAME = v38
		},
		replyToYourselfChatInputPlaceholder = joined.replyToYourselfChatInputPlaceholderKey,
		invalidMessageTypeText = joined.notImplementedMessageTypeKey,
		messageDefaultNoticeText = joined.messageDefaultNoticeKey,
		messageModeratedNoticeText = joined.messageModeratedNoticeKey,
		messageHiddenNoticeText = joined.messageHiddenNoticeKey,
		networkErrorText = joined.networkErrorTextKey,
		newText = joined.newTextKey,
		schedulePartyText = joined.schedulePartyTextKey,
		unknownUserText = joined.unknownUserTextKey,
		oneUserTyping = {
			"Feature.Chat.Message.OneUserTyping",
			DISPLAY_NAME = v30
		},
		twoUsersTyping = {
			"Feature.Chat.Message.TwoUsersTyping",
			DISPLAY_NAME_1 = v30,
			DISPLAY_NAME_2 = v31
		},
		severalUsersTyping = joined.severalUsersTyping,
		bottomModalText = joined.chatUnavailableWithUserKey,
		inputBarDisabledText = joined.inputBarDisabledKey
	})

	local v41 = useTelemetry(ChatDetailsTelemetryLayer.Context)
	local v42 = ChatConversationTelemetryState.useMergeState()
	local v43 = ChatConversationTelemetryState.useClearState()

	local moderationType = v9 and v9.moderationType or Cryo.None
	local userPendingStatus = v9 and v9.userPendingStatus or Cryo.None
	useEffect(function()
		v42({
			conversationId = joined.conversationId,
			moderationType = moderationType,
			userPendingStatus = userPendingStatus
		})
	end, { v42, joined.conversationId, moderationType, userPendingStatus })

	local v44 = useIsUserPending(v9 or {})
	local source = v9 and v9.source

	local v45, v46 = useCallbackWithDynamicConversationId(AppChatNetworking.rodux.GetModalSequence.API, joined.conversationId)

	useEffect(function()
		if not v46 then
			return
		end

		if v44 and source == "channels" then
			v18(AppChatNetworking.rodux.GetPendingStateModal.API(joined.conversationId, v33)):catch(function(p3)
				Logger:warning(`GetPendingStateModal error in ChatConversationContainer {tostring(p3)}`)
			end)
		end

		if not v44 then
			seedConversationTopModalFromRequest(
				v18(v45({
					modalSequence = AppChatNetworking.Constants.ModalSequence.ConversationTopModal,
					isInExperience = v33
				})),
				joined.conversationId
			):catch(function(p3)
				Logger:warning(`GetModalSequence for ConversationTopModal error in ChatConversationContainer {tostring(p3)}`)
			end)
		end
	end, { joined.conversationId, v46, v33, v44, source })
	local v47, v48 = useCallbackWithDynamicConversationId(AppChatNetworking.rodux.GetModalSequence.API, joined.conversationId)

	useEffect(function()
		if not v44 and v48 then
			v18(v47({
				modalSequence = AppChatNetworking.Constants.ModalSequence.ConversationOverlay,
				isInExperience = v33
			})):catch(function(p3)
				Logger:warning(`GetModalSequence error in ChatConversationContainer {tostring(p3)}`)
			end)
		end
	end, { v48, joined.conversationId, v44, v33, moderationType })

	if fFlagDebugEnableTCDoubleOptIn_DEV then
		useKeybind({ keyCode = Enum.KeyCode.O, modifierKey = Enum.ModifierKey.Ctrl }, function()
			Logger:debug("Ctrl + O pressed, showing new TC double opt in banner")
			v18({
				type = "DEBUG_ShowNewTopModal",
				conversationId = joined.conversationId,
				modalVariant = AppChatNetworking.Constants.ConversationTopModal.AddTrustedConnection
			})
		end, { v18, joined.conversationId })

		useKeybind({ keyCode = Enum.KeyCode.P, modifierKey = Enum.ModifierKey.Ctrl }, function()
			Logger:debug("Ctrl + P pressed, showing new TC double opt in request banner")
			v18({
				type = "DEBUG_ShowNewTopModal",
				conversationId = joined.conversationId,
				modalVariant = AppChatNetworking.Constants.ConversationTopModal.TrustedConnectionRequest
			})
		end, { v18, joined.conversationId })
	end

	if fFlagTCUpsellModalEnabled_DEV then
		useKeybind({ keyCode = Enum.KeyCode.L, modifierKey = Enum.ModifierKey.Ctrl }, function()
			Logger:debug("Ctrl + L pressed, showing new TC created overlay")
			v18({
				type = "DEBUG_ShowNewTCOverlay",
				conversationId = joined.conversationId,
				modalVariant = AppChatNetworking.Constants.ConversationOverlay.TrustedConnectionCreated
			})
		end, { v18, joined.conversationId })
	end

	local v49, v50 = useCallbackWithDynamicConversationId(AppChatNetworking.rodux.GetModalSequence.API, joined.conversationId)

	useEffect(function()
		if not v50 then
			return
		end

		v18(v49({
			modalSequence = AppChatNetworking.Constants.ModalSequence.ConversationBottomModal,
			isInExperience = v33
		})):catch(function(p3)
			Logger:warning(`GetModalSequence for ConversationBottomModal error in ChatConversationContainer {tostring(p3)}`)
		end)
	end, { joined.conversationId, v50, v33, v18, v49 })

	local v51 = useShouldShowConversationOverlay(joined.conversationId)
	useEffect(function()
		if v51 then
			joined.navigateToConversationOverlay()
		end
	end, { v51, joined.conversationId })
	local v52 = source ~= "channels"
	local v53 = useSelector(function(p3): boolean
		return (if v52 then AppChatNetworking.rodux.GetChatModerationStatuses.getStatus(p3) else AppChatNetworking.rodux.GetChatModerationStatuses.getStatus(
			p3,
			joined.conversationId
		)) == RoduxNetworking.Enum.NetworkStatus.NotStarted
	end)

	useEffect(function()
		if v53 and not FFlagAppChatUseDataHydrationForChatTimeouts then
			v18(AppChatNetworking.rodux.GetChatModerationStatuses.API(not v52 and { joined.conversationId } or nil)):catch(function(p3)
				warn("GetChatModerationStatuses error in ChatConversationContainer " .. tostring(p3))
			end)
		end
	end, { joined.conversationId, v52, v18, v53 })
	local v54

	if FFlagAppChatUseDataHydrationForChatTimeouts then
		v54 = useSignalState(useChatTimeoutDetailsFromHydration({
			conversationId = joined.conversationId,
			conversationModerationType = moderationType
		}))
	else
		v54 = useChatTimeoutDetails({
			conversationId = joined.conversationId,
			conversationModerationType = moderationType
		})
	end

	local isTimedOut = v54.isTimedOut
	local timeoutEndTimestamp = v54.timeoutEndTimestamp
	local decisionEventId = v54.decisionEventId
	local duration = v54.duration

	useEffect(function()
		v41.emit(ChatConversationTelemetryEvents.ScreenRendered, {
			loadedMessageCount = #v23
		})
	end, { joined.conversationId })

	if defineFastFlag then
		local v55 = v23[1]
		local id = if v55 then v55.id else nil
		useEffect(function()
			if isSyntheticSystemMessageId(id) then
				IXPService:LogFlagLinkedUserLayerExposure(defineFastString)
			end
		end, { joined.conversationId, id })
	end

	local v55 = React.useCallback(function(p3)
		v41.emit(ChatConversationTelemetryEvents.ScreenExit, { conversationExitType = p3 })

		v43()
	end, { v41, v43 })

	v9 = v9 or {}

	local v56 = not (v9.participantPendingStatus == ConversationChannels.UserPendingStatus.Pending) and v16

	local v58 = useIsExternalNavigationAvailable({ EnumScreens.ViewUserProfile })

	local v59 = v9.conversationType == Conversation.Type.MULTI_USER_CONVERSATION
	local v60 = useSelector(function(p3)
		return v59 and v9.initiator == p3.LocalUserId
	end)

	local function fn(p3)
		if v58[EnumScreens.ViewUserProfile] then
			v7(p3)
		else
			joined.navigateToScreen(GenericDialogType.ParticipantDialog, {
				conversationId = joined.conversationId,
				participantId = p3,
				showRemoveUserButton = not v44 and v59 and v60
			}, true)
		end
	end

	local v61 = if FFlagAppChatSignalsReplyStore then v37 else v35
	local v62

	if v61 then
		v62 = if v39 then v40.replyToYourselfChatInputPlaceholder else v40.replyChatInputPlaceholder
	else
		v62 = v40.chatInputPlaceholder
	end

	useEffect(function()
		joined.updateConversationTitle(v19)
	end, { v19, joined.updateConversationTitle })

	local v63 = React.useCallback(function()
		if not fFlagAppChatUniversalFeatureRestriction then
			chatInputBoxDisabledPressedSignal:fire({
				endTimestamp = timeoutEndTimestamp,
				decisionEventId = decisionEventId,
				duration = duration
			})

			return
		end

		local AbuseVector = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/UniversalFeatureRestrictions/AbuseVector")
		local showFeatureRestriction = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/UniversalFeatureRestrictions/showFeatureRestriction")
		local v64 = {
			onShown = joined.releaseInputBarFocus,
			onAppeal = function() end
		}

		if fFlagAppChatReactiveFeatureRestrictions then
			local partyChatTimeoutReceivedSignal = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/InterventionShared").Signals.partyChatTimeoutReceivedSignal
			function v64.onAcknowledgementSuccess()
				partyChatTimeoutReceivedSignal:fire(nil)
			end
		end

		showFeatureRestriction(AbuseVector.PartyChat, v64)
	end, { joined.releaseInputBarFocus, timeoutEndTimestamp, decisionEventId, duration })

	local state, setState = React.useState(joined.navigation and joined.navigation.isFocused and joined.navigation.isFocused())
	local v64, v65

	if FFlagAppChatPerfTracking then
		v64 = not (joined.isFocused and not joined.isFocused()) and state
		v65 = v64 and not v44
	else
		v65 = nil
	end

	local v66

	if FFlagAppChatPerfTracking then
		local ref2 = React.useRef(false)

		React.useEffect(function()
			ref2.current = not v56
		end, { joined.conversationId, v56 })

		local v67 = React.useCallback(function(p3)
			if not (AppChatPerfTracker.isActive(AppChatPerfTracker.Events.ChatConversationTTI, {
				conversationId = joined.conversationId
			}) and v65) then
				return
			end

			if ref2.current then
				AppChatPerfTracker.finish(AppChatPerfTracker.Events.ChatConversationTTI, {
					conversationId = joined.conversationId,
					numElementsRendered = #v23
				})
			else
				Logger:debug(
					"TTI: Messages ready but waiting for input bar (chatInputBarReady={}, reason={})",
					ref2.current,
					p3
				)
			end
		end, {
			joined.conversationId,
			state,
			v44,
			#v23
		})

		React.useEffect(function()
			v67("messages_ready")
		end, { v67, #v23, joined.conversationId })

		v66 = React.useCallback(function()
			ref2.current = true
			v67("input_bar_ready")
		end, { v67 })
	end

	if FFlagAppChatPerfTracking then
		local ref2 = React.useRef(nil)

		React.useEffect(function()
			Logger:debug("Perf: Resetting message perf tracking for conversation {}", joined.conversationId)

			ref2.current = nil

			local v67 = { conversationId = joined.conversationId }

			if FFlagAppChatMessageTTIMilestones then
				AppChatPerfTracker.cancel(AppChatPerfTracker.Events.MessageSendTTI, v67)
				AppChatPerfTracker.cancel(AppChatPerfTracker.Events.MessageReceiveTTI, v67)
			else
				AppChatPerfTracker.cancel(AppChatPerfTracker.Events.MessageSendToPendingRender, v67)
				AppChatPerfTracker.cancel(AppChatPerfTracker.Events.MessageSendResponseToFinalRender, v67)
				AppChatPerfTracker.cancel(AppChatPerfTracker.Events.MessageSendToFinalRender, v67)
				AppChatPerfTracker.cancel(AppChatPerfTracker.Events.MessageReceiveToRender, v67)
			end
		end, { joined.conversationId })

		React.useEffect(function()
			local v67 = v23[1]

			if not (v67 and v67.id) then
				return
			end

			local v68 = { conversationId = joined.conversationId }
			local v69 = v67.senderTargetId == v14

			if not v67.isSending and (v67.senderType == "system" or not v69) then
				if v67.id ~= ref2.current then
					ref2.current = v67.id

					if FFlagAppChatMessageTTIMilestones then
						AppChatPerfTracker.finish(AppChatPerfTracker.Events.MessageReceiveTTI, v68)
					else
						AppChatPerfTracker.finish(AppChatPerfTracker.Events.MessageReceiveToRender, v68)
					end
				end
			elseif FFlagAppChatMessageTTIMilestones then
				if AppChatPerfTracker.isActive(AppChatPerfTracker.Events.MessageReceiveTTI, v68) then
					AppChatPerfTracker.cancel(AppChatPerfTracker.Events.MessageReceiveTTI, v68)
				end
			elseif AppChatPerfTracker.isActive(AppChatPerfTracker.Events.MessageReceiveToRender, v68) then
				AppChatPerfTracker.cancel(AppChatPerfTracker.Events.MessageReceiveToRender, v68)
			end

			if not v69 then
				return
			end

			if FFlagAppChatMessageTTIMilestones then
				if v67.isSending then
					AppChatPerfTracker.trackMilestone(
						AppChatPerfTracker.Events.MessageSendTTI,
						AppChatPerfTracker.Milestone.FunctionallyReady,
						v68
					)
				else
					AppChatPerfTracker.finish(AppChatPerfTracker.Events.MessageSendTTI, v68)
				end
			else
				if v67.isSending then
					AppChatPerfTracker.finish(AppChatPerfTracker.Events.MessageSendToPendingRender, v68)
					return
				end

				AppChatPerfTracker.finish(AppChatPerfTracker.Events.MessageSendResponseToFinalRender, v68)
				AppChatPerfTracker.finish(AppChatPerfTracker.Events.MessageSendToFinalRender, v68)
			end
		end, { v23, v14, joined.conversationId })
	end

	useEffect(function()
		local v67 = joined.navigation
			and joined.navigation.addListener
			and joined.navigation.addListener(RoactNavigation.Events.WillBlur, function(p3)
				if FFlagAppChatPerfTracking then
					local isOverlay = p3
						and p3.action
						and p3.action.params
						and p3.action.params.isOverlay
						or false

					setState(isOverlay)

					if isOverlay then
						return
					end

					if AppChatPerfTracker.isActive(AppChatPerfTracker.Events.ChatConversationTTI, {
						conversationId = joined.conversationId
					}) then
						AppChatPerfTracker.cancel(AppChatPerfTracker.Events.ChatConversationTTI, {
							conversationId = joined.conversationId
						})
					end
				elseif p3 and p3.action and p3.action.params and p3.action.params.isOverlay then
					setState(true)
				else
					setState(false)
				end
			end)

		local v68 = joined.navigation
			and joined.navigation.addListener
			and joined.navigation.addListener(RoactNavigation.Events.WillFocus, function(p3)
				setState(true)
			end)

		return function()
			if v67 then
				v67.remove()
			end

			if v68 then
				v68.remove()
			end
		end
	end, { joined.navigation, joined.conversationId })

	useEffect(function()
		if v27.shouldShowOsaCardOnInitialLoad then
			v18(getAllRemainingOlderMessages(getOlderMessages, joined.conversationId, FIntAppChatGetAllMessagesDepth)):catch(function()
				joined.navigateToToast({
					toastProps = {
						toastContent = { toastTitle = v40.networkErrorText }
					}
				})
			end)
		end
	end, { v27.shouldShowOsaCardOnInitialLoad })

	local getCanAccessParty = joined.getCanAccessParty

	if FFlagAppChatPerfTracking then
		if not v64 then
			return nil
		end

		if v44 then
			return React.createElement(PendingStateConversationPage, {
				conversationId = joined.conversationId,
				topBarHeight = joined.topBarHeight,
				networkErrorText = v40.networkErrorText,
				navigateToToast = joined.navigateToToast,
				wideMode = joined.wideMode,
				onConversationUnmount = v55,
				navigateBack = joined.navigateBack
			})
		end
	else
		if not state or joined.isFocused and not joined.isFocused() then
			return nil
		end

		if v44 then
			return React.createElement(PendingStateConversationPage, {
				conversationId = joined.conversationId,
				topBarHeight = joined.topBarHeight,
				networkErrorText = v40.networkErrorText,
				navigateToToast = joined.navigateToToast,
				wideMode = joined.wideMode,
				onConversationUnmount = v55,
				navigateBack = joined.navigateBack,
				style = joined.style
			})
		end
	end

	local createElement = React.createElement

	local join = Cryo.Dictionary.join
	local v68 = {
		moreMenuEnabled = getCanAccessParty,
		conversation = v9,
		conversationTitle = v19,
		itemList = v28,
		localUserId = v14,
		openGameDetailsPage = joined.openGameDetailsPage,
		openViewProfile = fn,
		readingMessagesIsEnabled = joined.getReadingMessagesIsEnabled(),
		Users = v20,
		usersTyping = v21,
		displayNamesAvailable = v32,
		onConversationUnmount = v55,
		recipientIdsSerialized = not success and "[]" or result,
		chatIsVisible = v15,
		chatInputPlaceholder = v62,
		replyingToMessageId = 0,
		replyingToMessage = 0,
		replyingToMessageDispatch = 0,
		shouldShowChatInputBar = 0,
		shouldShowLegacyBottomModal = 0,
		shouldDisableChatInputBar = 0,
		onChatInputBarReady = 0,
		inputBarDisabledEndTimestampDisplay = 0,
		onDisabledInputBarActivated = 0,
		scrollToTopOnInitialOsaLoad = 0,
		openMessageListAtStart = 0,
		navigateToSquadLobby = 0,
		shouldHideMoreMenuButton = 0,
		isInitialMessageLoading = 0
	}

	if not FFlagAppChatSignalsReplyStore then
		v37 = nil
	end

	v68.replyingToMessageId = v37

	if FFlagAppChatSignalsReplyStore then
		v35 = nil
	end

	v68.replyingToMessage = v35

	if FFlagAppChatSignalsReplyStore then
		v36 = nil
	end

	v68.replyingToMessageDispatch = v36

	v68.shouldShowChatInputBar = v56
	v68.shouldShowLegacyBottomModal = not v56 and v16
	v68.shouldDisableChatInputBar = isTimedOut

	if not FFlagAppChatPerfTracking then
		v66 = nil
	end

	v68.onChatInputBarReady = v66
	v68.inputBarDisabledEndTimestampDisplay = timeoutEndTimestamp
	v68.onDisabledInputBarActivated = v63
	v68.scrollToTopOnInitialOsaLoad = v27.shouldShowOsaCardOnInitialLoad and v27.fetchedOldestMessage
	v68.openMessageListAtStart = v27.shouldShowOsaCardOnInitialLoad
	local v69 = if getCanAccessParty then joined.navigateToSquadLobby else nil
	v68.navigateToSquadLobby = v69
	v68.shouldHideMoreMenuButton = if getCanAccessParty then not v56 else nil

	if not FFlagAppChatConversationLoadingSkeleton then
		v29 = nil
	end

	v68.isInitialMessageLoading = v29
	return createElement(ChatConversation, join(joined, v8, v40, v68))
end

return universalAppPolicy.connect(function(p2)
	return {
		viewProfileOnAvatarPressed = p2.getChatTapConversationThumbnail(),
		getCanAccessParty = p2.getCanAccessParty()
	}
end)(LUAUWEAVE_MODULE_GLOBALS_hNY_ChatConversationContainer)
