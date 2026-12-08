local HttpService = game:GetService("HttpService")

local AppCommonLib = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppCommonLib")
local AppChatNetworking = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChatNetworking")
local AppNavBar = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppNavBar")
local visibilityControl = AppNavBar.VisibilityControl
local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Cryo")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Foundation")
local Components = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/FriendsLanding/Components")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")
local RoactRodux = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/RoactRodux")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SharedFlags")
local useThemeBackground = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/ThemeBackground").useThemeBackground
local UIBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/UIBlox")
local useDispatch = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/RoactUtils").Hooks.RoactRodux.useDispatch
local useEffectOnMount = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/RoactUtils").Hooks.useEffectOnMount
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Localization").Hooks.useLocalization
local useLocalUserId = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/RobloxAppHooks").useLocalUserId
local useNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Navigation").useNavigation
local usePrevious = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/RoactUtils").Hooks.usePrevious
local useSelector = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/RoactUtils").Hooks.RoactRodux.useSelector
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/RobloxAppEnums").AppPage

local ChatLoadingContainer = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatLanding/ChatLoading/ChatLoadingContainer")
local ChatLandingTelemetryEvents = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatLanding/ChatLandingTelemetryEvents")
local ConversationGroupsEntryContainer = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatLanding/ConversationGroupsEntryContainer")
local ConversationListWithTopBar = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatLanding/ConversationListWithTopBar")
local v5 = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatLanding/Logger"):new("ChatLandingContainer")
local NoConversationsLanding = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatLanding/NoConversationsLanding")
local mapDispatchToProps = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatLanding/mapDispatchToProps")

local ChatConversationTelemetryLayer = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Telemetry/Layers/ChatConversationTelemetryLayer")
local ChatLandingTelemetryState = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Contexts/TelemetryState/ChatLandingTelemetryState")
local compose = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/SocialLibraries").RoduxTools.compose
local ConversationChannels = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Models/ConversationChannels")
local createConversation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Conversations/Thunks/createConversation")
local CreateConversationError = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Analytics/Enums/CreateConversationError")
local EmptyStateType = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Analytics/Enums/EmptyStateType")
local EnumScreens = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/EnumScreens")
local EventNames = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Analytics/EventNames")
local fetchConversationsByPage = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Conversations/Thunks/fetchConversationsByPage")
local getConversationTitle = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Conversations/getConversationTitle")
local getOtherParticipants = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Conversations/getOtherParticipants")
local parseCreateConversationErrors = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Conversations/Thunks/parseCreateConversationErrors")
local roactPaginator = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/SocialLibraries").RoactPaginator
local useAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Analytics/useAnalytics")
local useChatPlacementContext = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Contexts/ChatPlacementContext").useChatPlacementContext
local useGetConversations = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useGetConversations")
local useAreConversationsFetching = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useAreConversationsFetching")
local useChatIsVisible = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useChatIsVisible")
local useHasConversations = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useHasConversations")
local useAppChatIsWideMode = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useAppChatIsWideMode")
local useIsAppLoaded = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useIsAppLoaded")
local useIsChatEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useIsChatEnabled")
local useChatSettingsRetrievalStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useChatSettingsRetrievalStatus")
local useIsExternalNavigationAvailable = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useIsExternalNavigationAvailable")
local useIsGroupChatEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useIsGroupChatEnabled")
local useIsInExperience = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useIsInExperience")
local useIsOldestConversationFetched = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useIsOldestConversationFetched")
local useIsUserPending = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useIsUserPending")
local useIsChatEnabledFromReason = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useIsChatEnabledFromReason")
local module44 = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Analytics/useAnalytics")
local useTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Telemetry/useTelemetry")
local getConversationIds = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Utils/getConversationIds")

local FFlagAppChatPerfTracking = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatPerfTracking")
local FFlagAppChatMessageTTIMilestones = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatMessageTTIMilestones")
local SignalsMigrationConfig = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/SignalsMigrationConfig")
local AppChatPerfTracker = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Telemetry/AppChatPerfTracker")
local FFlagAppChatConsoleFocusFixes = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatConsoleFocusFixes")
local FFlagAppChatServerSideConversationSearch = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatServerSideConversationSearch")
local FFlagAppChatSearchSendPlacement = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatSearchSendPlacement")
local FFlagAppChatSkipSearchWhenChatDisabled = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatSkipSearchWhenChatDisabled")

local useCallback = React.useCallback
local useEffect = React.useEffect

local isVRAppBuild = AppCommonLib.IsVRAppBuild

local useTokens = Foundation.Hooks.useTokens
local useStyle = UIBlox.Core.Style.useStyle
local useTextSizeOffset = UIBlox.Core.Style.useTextSizeOffset

local noFriendsView = Components.NoFriendsView

local fFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local fFlagEnableScrollAwayContentScrollableFix = SharedFlags.FFlagEnableScrollAwayContentScrollableFix
local fFlagSignalsNavP3hMisc = SharedFlags.FFlagSignalsNavP3hMisc
local fFlagSignalsNavDeferProjection = SharedFlags.FFlagSignalsNavDeferProjection
local useSignalsEffect

if fFlagSignalsNavDeferProjection then
	useSignalsEffect = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/RobloxAppHooks").useSignalsEffect
else
	useSignalsEffect = nil
end

local isChatVisible = if fFlagSignalsNavDeferProjection then require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Utils/getIsChatVisibleNow").isChatVisible else nil

local getFFlagChatTabHideGroupsLinkOnVR = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/getFFlagChatTabHideGroupsLinkOnVR")
local GetTopBarStore = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Stores/GetTopBarStore")
local partyPageCarouselExperimentation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SocialExperiments").PartyPageCarouselExperimentation
local squadQuickStartExperimentation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SocialExperiments").SquadQuickStartExperimentation
local useCanAccessParty = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Squads/useCanAccessParty")
local useConversationList = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useConversationList")
local useConversationSearchListProps = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useConversationSearchListProps")
local useChatSearchSession = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Hooks/useChatSearchSession")
local FFlagAppChatSearchSessionTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatSearchSessionTelemetry")
local FFlagAppChatVisibleIsInConversation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatVisibleIsInConversation")
local getIsInConversationForTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatLanding/Utils/getIsInConversationForTelemetry")
local FFlagAppChatConversationLoadRetry = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatConversationLoadRetry")
local RoduxNetworking = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Http/RoduxNetworking")

local shouldReadConversationListFromSignalsStore = SignalsMigrationConfig.shouldReadConversationListFromSignalsStore

local placeId = if game.PlaceId > 0 then tostring(game.PlaceId) else nil
local gameId = if game.GameId > 0 then tostring(game.GameId) else nil

local v6 = {
	topBarHeight = 0,
	isShowingFilterBox = false,
	navigateToSquadLobby = function() end
}

local function areConversationIdsEqual(list, list2): boolean
	if #list ~= #list2 then
		return false
	end

	for k, item in list do
		if item ~= list2[k] then
			return false
		end
	end

	return true
end

local function finishChatLandingTTIIfReady(p2, p3)
	if p2 and AppChatPerfTracker.isActive(AppChatPerfTracker.Events.ChatLandingTTI) then
		AppChatPerfTracker.finish(AppChatPerfTracker.Events.ChatLandingTTI, { numElementsRendered = p3 })
	end
end

local function encodeConversationIds(p2)
	local success, result = pcall(function()
		return HttpService:JSONEncode(p2)
	end)

	if success then
		return result
	end

	return "[]"
end

function LUAUWEAVE_MODULE_GLOBALS_hJi_ChatLandingContainer(p2)
	local joined = Cryo.Dictionary.join(v6, p2)

	local v7 = useAnalytics()
	local v8 = useChatPlacementContext()
	local v9 = useDispatch()
	local v10 = useIsChatEnabled()
	local v11 = useIsGroupChatEnabled()
	local v12 = useIsChatEnabledFromReason("privacySettingsEnabled")
	local v13 = useIsChatEnabledFromReason("globalRulesEnabled")
	local v14 = useIsChatEnabledFromReason("thirdPartyPrivacySettingsEnabled")
	local v15 = useIsInExperience()
	local v16 = useAppChatIsWideMode(v15)

	if FFlagAppChatPerfTracking and FFlagAppChatMessageTTIMilestones and AppChatPerfTracker.Hooks then
		local v17 = AppChatPerfTracker.getEventName(AppChatPerfTracker.Events.ChatLandingTTI) or ""

		AppChatPerfTracker.Hooks.useTTIRenderAndMountedTracking(v17)
	end

	local v17 = useIsAppLoaded()
	local v18 = useAreConversationsFetching()
	local v19 = useHasConversations()
	local v20 = useIsOldestConversationFetched()
	local v21 = useLocalUserId()
	local v22 = useNavigation()
	local v23 = useThemeBackground() ~= nil
	local v24 = useStyle()
	local v25 = useTextSizeOffset()
	local v26 = module44()
	local v27 = if FFlagAppChatConsoleFocusFixes then useTokens() else nil

	local v28 = if FFlagAppChatConsoleFocusFixes then v27.Size.Size_1600 + 2 * v25 else 64 + 2 * v25

	local screenProps = v22.getScreenProps("navigateToLuaAppPages", {})

	local v29 = useGetConversations()
	local v30, v31

	if shouldReadConversationListFromSignalsStore then
		local v32 = useConversationList(true)
		v30 = v32.items
		v31 = v32.listStatus
	else
		v30 = {}
		v31 = {}
	end

	local v32 = if shouldReadConversationListFromSignalsStore then v30 else v29

	if shouldReadConversationListFromSignalsStore then
		v18 = v31.isFetchingConversations == true
	end

	if shouldReadConversationListFromSignalsStore then
		v19 = #v30 > 0
	end

	if shouldReadConversationListFromSignalsStore then
		v20 = v31.oldestConversationIsFetched == true
	end

	local v33, v34

	if FFlagAppChatConversationLoadRetry then
		if shouldReadConversationListFromSignalsStore then
			local isFetchingNextPage = v31.isFetchingNextPage == true
			v33 = v31.isFetchingConversations == true and not isFetchingNextPage
			v34 = not (v31.error == nil or v31.hasFetchedInitialPage == true) and not v33
		else
			local v35 = useSelector(function(p3)
				return AppChatNetworking.rodux.GetUserConversations.getStatus(p3)
			end)

			v33 = v35 == RoduxNetworking.Enum.NetworkStatus.Fetching
			v34 = v35 == RoduxNetworking.Enum.NetworkStatus.Failed
		end
	else
		v34 = false
		v33 = false
	end

	local v35, v36

	if FFlagAppChatServerSideConversationSearch then
		local v37 = joined.isShowingFilterBox == true

		if FFlagAppChatSkipSearchWhenChatDisabled then
			v37 = v37 and v10
		end

		local filterText = joined.filterText

		local navigateToConversation = joined.navigateToConversation
		local v39 = if FFlagAppChatSearchSendPlacement then v8.chatPlacement else nil
		v35, v36 = useConversationSearchListProps(filterText, v37, v21, v11, navigateToConversation, v39)
	else
		v35 = false
		v36 = {}
	end

	if FFlagAppChatSearchSessionTelemetry then
		local v37

		if joined.isShowingFilterBox == true and joined.filterText ~= nil then
			v37 = joined.filterText:match("%S") ~= nil
		else
			v37 = false
		end

		if FFlagAppChatServerSideConversationSearch and FFlagAppChatSkipSearchWhenChatDisabled then
			v37 = v37 and v10
		end

		useChatSearchSession(v37, FFlagAppChatServerSideConversationSearch)
	end

	if shouldReadConversationListFromSignalsStore then
		useEffect(function()
			if #v29 == 0 and #v30 == 0 then
				return
			end

			local v37 = getConversationIds(v29)
			local v38 = getConversationIds(v30)
			local v39

			if #v37 == #v38 then
				local flag = true

				for k, v40 in v37 do
					if v40 ~= v38[k] then
						v39 = false
						flag = false
						break
					end
				end

				if flag then
					v39 = true
				end
			else
				v39 = false
			end

			if not v39 then
				local success, result = pcall(function()
					return HttpService:JSONEncode(v37)
				end)
				local success2, result2 = pcall(function()
					return HttpService:JSONEncode(v38)
				end)

				v5:warning(
					"Conversation list parity mismatch. Rodux ids: {}, Signals ids: {}",
					not success and "[]" or result,
					not success2 and "[]" or result2
				)
			end
		end, { v29, v30 })
	end

	local v37 = usePrevious(v10)
	useEffect(function()
		v5:debug("Comparing previousIsChatEnabled ({}) --> isChatEnabled ({})", v37, v10)

		if v37 ~= nil and v37 ~= v10 and v10 then
			v5:info("Chat has become enabled, fetching conversations")
			v9(fetchConversationsByPage())
		end
	end, { v9, v10, v37 })

	local function fn()
		local count = 0
		local count2 = 0
		local result = {}

		for k, joined2 in v32 do
			if shouldReadConversationListFromSignalsStore and joined2.otherParticipants == nil then
				joined2 = Cryo.Dictionary.join(joined2, {
					otherParticipants = getOtherParticipants(joined2, v21)
				})
			end

			if useIsUserPending(joined2) then
				count += 1
			end

			if joined2.moderationType == ConversationChannels.ModerationType.TrustedComms then
				count2 += 1
			end

			local v38 = getConversationTitle(joined2)

			if v11 or joined2.conversationType ~= "MultiUserConversation" then
				table.insert(result, Cryo.Dictionary.join(joined2, { title = v38 }))
			end
		end

		return result, count, count2
	end

	local v40, v41, v42 = React.useMemo(fn, {
		v32,
		v11,
		if shouldReadConversationListFromSignalsStore then v21 else nil
	})

	local v43 = useTelemetry(ChatConversationTelemetryLayer.Context)
	local v44 = v43.emit

	if shouldReadConversationListFromSignalsStore then
		local ref = React.useRef(v43.emit)
		ref.current = v43.emit
		v44 = function(...)
			ref.current(...)
		end
	end

	local v45 = ChatLandingTelemetryState.useSetState()

	useEffect(function()
		v45(function(p3)
			return Cryo.Dictionary.join(p3, {
				chatLandingListCount = #v40,
				pendingConversationCount = v41,
				unfilteredConversationCount = v42
			})
		end)
	end, {
		#v40,
		v41,
		v42,
		v45
	})

	useEffectOnMount(function()
		v43.emit(ChatLandingTelemetryEvents.ScreenRendered, { isChatEnabled = v10 })
	end)

	local v46 = useLocalization({
		chatUnavailableWithUser = "Feature.Chat.Message.ChatUnavailableWithUser",
		networkErrorText = "Feature.Toast.NetworkingError.SomethingIsWrong",
		conversationLoadError = FFlagAppChatConversationLoadRetry and "CommonUI.Messages.Response.PageError" or nil,
		refresh = FFlagAppChatConversationLoadRetry and "CommonUI.Controls.Action.Refresh" or nil
	})

	local v47 = useCallback(function()
		if partyPageCarouselExperimentation.getPartyPageCarouselEnabled() then
			local guid = HttpService:GenerateGUID(false)

			v7.fireAnalyticsEvent(EventNames.ChatLandingPartyQuickStartButtonClicked, {
				clickLocation = v8.chatPlacement,
				partyAttemptId = guid,
				placeId = placeId,
				universeId = gameId
			})

			v22.navigate(EnumScreens.QuickStartSquadInviteFriends, { uuid = guid })
		end
	end, { v7, v8, v22, placeId, gameId })

	local v48 = useCallback(function(p3)
		if partyPageCarouselExperimentation.getPartyPageCarouselEnabled() then
			v9(createConversation("one_to_one", { p3 }, v26, "navigateToConversationFromSocialCarousel")):andThen(function(p4)
				if FFlagAppChatPerfTracking then
					AppChatPerfTracker.start(AppChatPerfTracker.Events.ChatConversationTTI, {
						conversationId = p4.id
					})
				end

				v22.navigate(EnumScreens.ChatConversation, { conversationId = p4.id })
			end):catch(function(p4)
				local v49 = if parseCreateConversationErrors(p4) == "participant_chat_disabled" then v46.chatUnavailableWithUser else v46.networkErrorText

				v22.navigate(EnumScreens.RoactChatToast, {
					toastProps = {
						toastContent = { toastTitle = v49 }
					}
				})

				if v26 then
					v26.fireAnalyticsEvent(EventNames.NewConversationCreated, {
						createConversationResult = CreateConversationError.FetchConversationError
					})
				end
			end)
		end
	end, { v9, v46, parseCreateConversationErrors, v22, v26 })

	local empty = Cryo.isEmpty(v40)
	local v49 = useChatSettingsRetrievalStatus() ~= "Done" or empty and v18 or empty and v19

	local v50 = false
	local v51 = false
	local v52 = false
	local v53 = useIsExternalNavigationAvailable({ EnumScreens.AddFriends, EnumScreens.PrivacySettings, EnumScreens.Groups })

	local v54 = fFlagAppIaScrollAway and not v15 and AppNavBar.getScrollAwayEnabled()

	local v55 = useCanAccessParty()
	local v56 = squadQuickStartExperimentation.getPartyQuickStartChangesEnabled() and v55

	local v57 = v49

	if FFlagAppChatConversationLoadRetry and v10 and not v35 and empty then
		v57 = v57 or v33
	end

	local v58

	if v57 then
		local createElement = React.createElement
		local v60 = {
			topBarHeight = joined.topBarHeight,
			pageHeaderText = joined.pageHeaderText,
			cellHeight = v28,
			cellWidth = 375,
			topPadding = 0,
			pageBackgroundTransparency = 0
		}

		local v61 = if fFlagAppIaScrollAway and v54 then joined.topBarHeight else nil
		v60.topPadding = v61
		v60.pageBackgroundTransparency = v23 and 1 or nil
		v58 = createElement(ChatLoadingContainer, v60)
		v50 = true
	elseif FFlagAppChatConversationLoadRetry and v10 and not v35 and empty and v17 and not v18 and v34 then
		v58 = React.createElement(Foundation.Empty, {
			text = v46.conversationLoadError,
			button = { text = v46.refresh, onActivated = joined.onRetryConversations }
		})
		v50 = true
	elseif v10 and (v35 or not empty or not v17 or v18) then
		local formatted = `conversationListWithTopBar{joined.filterText}`

		v50 = true
		v51 = true
		v52 = true

		local createElement = React.createElement

		local join = Cryo.Dictionary.join
		local v61 = if joined.isShowingFilterBox then joined.filterText or nil else nil
		local v60 = {
			filterText = v61,
			key = formatted,
			itemList = v40,
			appLoaded = v17,
			localUserId = v21,
			conversationsIsFetching = v18,
			oldestConversationIsFetched = v20,
			entryHeight = v28,
			isInExperience = v15,
			isWideMode = v16,
			navigateToConversationFromUserId = 0,
			navigateToQuickStartSquadInviteFriends = 0,
			showGroupsLink = 0,
			canvasTopPadding = 0,
			pageBackgroundTransparency = 0,
			canAccessParty = 0,
			isPartyQuickStartEnabled = 0
		}

		if not partyPageCarouselExperimentation.getPartyPageCarouselEnabled() then
			v48 = nil
		end

		v60.navigateToConversationFromUserId = v48

		if not partyPageCarouselExperimentation.getPartyPageCarouselEnabled() then
			v47 = nil
		end

		v60.navigateToQuickStartSquadInviteFriends = v47

		v60.showGroupsLink = v53[EnumScreens.Groups]
		local v62 = if fFlagAppIaScrollAway and v54 then joined.topBarHeight else nil
		v60.canvasTopPadding = v62
		v60.pageBackgroundTransparency = v23 and 1 or nil
		v60.canAccessParty = v55
		v60.isPartyQuickStartEnabled = v56
		v58 = createElement(ConversationListWithTopBar, join(joined, v60, v36))
	elseif v10 then
		v58 = React.createElement("Frame", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundColor3 = v24.Theme.BackgroundDefault.Color,
			BackgroundTransparency = v23 and 1 or v24.Tokens.Color.None.Transparency,
			BorderSizePixel = 0
		}, {
			NoFriendsView = React.createElement(noFriendsView, {
				pageRenderReport = function()
					v43.emit(ChatLandingTelemetryEvents.ChatEmptyStateScreenRendered, {
						emptyStateType = EmptyStateType.NoFriendsView
					})
				end,
				openAddFriendsPage = function()
					v43.emit(ChatLandingTelemetryEvents.ChatAddFriendsBtnClicked, {})
					screenProps[appPage.CoHubAddConnections]()
				end,
				noFriendsHeaderKey = "Feature.Chat.Label.AddFriends",
				noFriendsTextLabelKey = "Feature.Chat.Text.NoFriends",
				addFriendsBtnLabelKey = "Feature.Chat.Label.AddFriends",
				addFriendsBtnEnabled = v53[EnumScreens.AddFriends]
			})
		})
		v50 = true
	else
		v58 = React.createElement(NoConversationsLanding, {
			chatEnabled = v10,
			privacySettingsEnabled = v12,
			globalRulesEnabled = v13,
			thirdPartyPrivacySettingsEnabled = v14,
			canNavigateToPrivacySettings = v53[EnumScreens.PrivacySettings],
			canNavigateToAddFriends = v53[EnumScreens.AddFriends],
			onCallToAction = function(p3)
				if p3 == "privacy" then
					joined.navigateToPrivacy()
				elseif p3 == "friends" then
					v43.emit(ChatLandingTelemetryEvents.ChatAddFriendsBtnClicked, {})
					screenProps[appPage.CoHubAddConnections]()
				end
			end,
			fireRenderEvent = function(p3)
				local v59

				if p3 == "friends" then
					v59 = EmptyStateType.NoFriendsView
				elseif p3 == "privacy" then
					v59 = EmptyStateType.ChatSettingsDisabledView
				elseif p3 == "regional" then
					v59 = EmptyStateType.ChatUnavailableRegionView
				else
					v59 = EmptyStateType.EmptyConversationList
				end

				v43.emit(ChatLandingTelemetryEvents.ChatEmptyStateScreenRendered, { emptyStateType = v59 })
			end
		})
	end

	if fFlagAppIaScrollAway and fFlagEnableScrollAwayContentScrollableFix then
		useEffect(function()
			if not v54 then
				return
			end

			visibilityControl.setContentScrollable(v52)
		end, { v52, v54 })
	end

	local v59 = getFFlagChatTabHideGroupsLinkOnVR() and isVRAppBuild() and true or v50

	useEffect(function()
		if v15 then
			GetTopBarStore(false).setScreenTopBar(EnumScreens.ChatLanding, {
				rightHidden = not v51
			})
		end
	end, { v51, v15 })

	if not v59 and v53[EnumScreens.Groups] then
		local createElement = React.createElement
		local fragment = React.Fragment

		local v61 = if fFlagAppIaScrollAway and v54 then React.createElement("UIPadding", {
			PaddingTop = UDim.new(0, joined.topBarHeight)
		}) else nil
		v58 = createElement(fragment, nil, {
			UIPadding = v61,
			groupsLink = React.createElement(ConversationGroupsEntryContainer, { entryHeight = v28 }),
			chatFrame = React.createElement("Frame", {
				Size = UDim2.new(1, 0, 1, -v28),
				Position = UDim2.new(0, 0, 0, v28),
				BackgroundTransparency = 1,
				BorderSizePixel = 0
			}, { chatContainer = v58 })
		})
	end

	local v60 = useChatIsVisible()

	React.useEffect(function()
		if v60 then
			local appChatVisible = ChatLandingTelemetryEvents.AppChatVisible
			local v62 = {
				isChatEnabled = v10,
				isChatLoading = v49,
				isInConversation = 0
			}

			local v63 = if FFlagAppChatVisibleIsInConversation then getIsInConversationForTelemetry(v22) else nil
			v62.isInConversation = v63
			v44(appChatVisible, v62)
		end
	end, { v60, v10, v49 })

	if FFlagAppChatPerfTracking then
		React.useEffect(function()
			if not v60 then
				return
			end

			local v61 = not v57 and v10
			v5:debug(
				"TTI Ready Check (ChatLanding): isLoading={}, isChatEnabled={}, itemCount={}, ready={}",
				v57,
				v10,
				#v40,
				v61
			)

			if v61 and AppChatPerfTracker.isActive(AppChatPerfTracker.Events.ChatLandingTTI) then
				AppChatPerfTracker.finish(AppChatPerfTracker.Events.ChatLandingTTI, {
					numElementsRendered = #v40
				})
			end
		end, {
			v60,
			v57,
			v10,
			#v40
		})

		if fFlagSignalsNavDeferProjection then
			local v61 = {
				isInteractive = not v57 and v10,
				numElementsRendered = #v40
			}
			local ref = React.useRef(v61)

			if v60 then
				ref.current = v61
			end

			useSignalsEffect(isChatVisible, function(p3)
				if p3 then
					local current = ref.current
					local isInteractive = current.isInteractive
					local numElementsRendered = current.numElementsRendered

					if isInteractive and AppChatPerfTracker.isActive(AppChatPerfTracker.Events.ChatLandingTTI) then
						AppChatPerfTracker.finish(AppChatPerfTracker.Events.ChatLandingTTI, {
							numElementsRendered = numElementsRendered
						})
					end
				end
			end)
		end
	end

	local ref = React.useRef({ isChatEnabled = v10, isChatLoading = v49 })

	React.useEffect(function()
		ref.current = { isChatEnabled = v10, isChatLoading = v49 }
	end, { v10, v49 })

	useEffect(function()
		return function()
			if v60 then
				v44(ChatLandingTelemetryEvents.AppChatClosed, ref.current)
			end
		end
	end, { v60 })

	if not fFlagSignalsNavP3hMisc then
		return v58
	end

	local ref2 = React.useRef(nil)

	if v60 or ref2.current == nil then
		ref2.current = v58
	end

	return ref2.current
end

local function paginatorParameters()
	return { pageSize = 30 }
end

local v7 = compose(RoactRodux.connect(nil, mapDispatchToProps), roactPaginator.connect(paginatorParameters))(LUAUWEAVE_MODULE_GLOBALS_hJi_ChatLandingContainer)

local function PaginatorPropsBridge(p2): nil
	local v8 = p2[roactPaginator.loadNext]
	local v9 = p2[roactPaginator.loadPrevious]
	local onPaginatorReady = p2.onPaginatorReady
	React.useLayoutEffect(function()
		onPaginatorReady({
			[roactPaginator.loadNext] = v8,
			[roactPaginator.loadPrevious] = v9
		})
	end, { v8, v9, onPaginatorReady })
	return nil
end

local v8 = compose(RoactRodux.connect(nil, mapDispatchToProps), roactPaginator.connect(paginatorParameters))(PaginatorPropsBridge)

local v9 = RoactRodux.connect(nil, mapDispatchToProps)(LUAUWEAVE_MODULE_GLOBALS_hJi_ChatLandingContainer)

local function ChatLandingContainerWithRetry(p2)
	local state, setState = React.useState(0)
	local ref = React.useRef({})
	local v10 = useCallback(function()
		setState(function(p3)
			return p3 + 1
		end)
	end, {})
	local v11 = useCallback(function(current)
		ref.current = current
	end, {})
	local v12 = useCallback(function(...)
		local v13 = ref.current[roactPaginator.loadNext]

		if v13 then
			return v13(...)
		end

		return nil
	end, {})
	local v13 = useCallback(function(...)
		local v14 = ref.current[roactPaginator.loadPrevious]

		if v14 then
			return v14(...)
		end

		return nil
	end, {})

	return React.createElement(React.Fragment, nil, {
		Paginator = React.createElement(v8, { key = state, onPaginatorReady = v11 }),
		Landing = React.createElement(
			v9,
			Cryo.Dictionary.join(p2, {
				[roactPaginator.loadNext] = v12,
				[roactPaginator.loadPrevious] = v13,
				onRetryConversations = v10
			})
		)
	})
end

if FFlagAppChatConversationLoadRetry then
	return ChatLandingContainerWithRetry
end

return v7
