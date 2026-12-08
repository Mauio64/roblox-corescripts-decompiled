local HttpService = game:GetService("HttpService")

local AppChat = script:FindFirstAncestor("AppChat")
local parent = AppChat.Parent

local AppCommonLib = require(parent.AppCommonLib)
local AppChatNetworking = require(parent.AppChatNetworking)
local AppNavBar = require(parent.AppNavBar)
local VisibilityControl = AppNavBar.VisibilityControl
local Cryo = require(parent.Cryo)
local Foundation = require(parent.Foundation)
local Components = require(parent.FriendsLanding.Components)
local React = require(parent.React)
local RoactRodux = require(parent.RoactRodux)
local SharedFlags = require(parent.SharedFlags)
local ThemeBackground = require(parent.ThemeBackground)
local useThemeBackground = ThemeBackground.useThemeBackground
local UIBlox = require(parent.UIBlox)
local RoactUtils = require(parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local RoactUtils2 = require(parent.RoactUtils)
local useEffectOnMount = RoactUtils2.Hooks.useEffectOnMount
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useLocalUserId = RobloxAppHooks.useLocalUserId
local Navigation = require(parent.Navigation)
local useNavigation = Navigation.useNavigation
local RoactUtils3 = require(parent.RoactUtils)
local usePrevious = RoactUtils3.Hooks.usePrevious
local RoactUtils4 = require(parent.RoactUtils)
local useSelector = RoactUtils4.Hooks.RoactRodux.useSelector
local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage

local ChatLoadingContainer = require(script.Parent.ChatLoading.ChatLoadingContainer)
local ChatLandingTelemetryEvents = require(script.Parent.ChatLandingTelemetryEvents)
local ConversationGroupsEntryContainer = require(script.Parent.ConversationGroupsEntryContainer)
local ConversationListWithTopBar = require(script.Parent.ConversationListWithTopBar)
local Logger = require(script.Parent.Logger)
local v = Logger:new(script.Name)
local NoConversationsLanding = require(script.Parent.NoConversationsLanding)
local mapDispatchToProps = require(script.Parent.mapDispatchToProps)

local ChatLandingTelemetryLayer = require(AppChat.Telemetry.Layers.ChatLandingTelemetryLayer)
local ChatLandingTelemetryState = require(AppChat.Contexts.TelemetryState.ChatLandingTelemetryState)
local SocialLibraries = require(AppChat.SocialLibraries)
local compose = SocialLibraries.RoduxTools.compose
local ConversationChannels = require(AppChat.Models.ConversationChannels)
local createConversation = require(AppChat.Conversations.Thunks.createConversation)
local CreateConversationError = require(AppChat.Analytics.Enums.CreateConversationError)
local EmptyStateType = require(AppChat.Analytics.Enums.EmptyStateType)
local EnumScreens = require(AppChat.EnumScreens)
local EventNames = require(AppChat.Analytics.EventNames)
local fetchConversationsByPage = require(AppChat.Conversations.Thunks.fetchConversationsByPage)
local getConversationTitle = require(AppChat.Conversations.getConversationTitle)
local getOtherParticipants = require(AppChat.Conversations.getOtherParticipants)
local parseCreateConversationErrors = require(AppChat.Conversations.Thunks.parseCreateConversationErrors)
local SocialLibraries2 = require(AppChat.SocialLibraries)
local RoactPaginator = SocialLibraries2.RoactPaginator
local useAnalytics = require(AppChat.Analytics.useAnalytics)
local ChatPlacementContext = require(AppChat.Contexts.ChatPlacementContext)
local useChatPlacementContext = ChatPlacementContext.useChatPlacementContext
local useGetConversations = require(AppChat.Hooks.useGetConversations)
local useAreConversationsFetching = require(AppChat.Hooks.useAreConversationsFetching)
local useChatIsVisible = require(AppChat.Hooks.useChatIsVisible)
local useHasConversations = require(AppChat.Hooks.useHasConversations)
local useAppChatIsWideMode = require(AppChat.Hooks.useAppChatIsWideMode)
local useIsAppLoaded = require(AppChat.Hooks.useIsAppLoaded)
local useIsChatEnabled = require(AppChat.Hooks.useIsChatEnabled)
local useChatSettingsRetrievalStatus = require(AppChat.Hooks.useChatSettingsRetrievalStatus)
local useIsExternalNavigationAvailable = require(AppChat.Hooks.useIsExternalNavigationAvailable)
local useIsGroupChatEnabled = require(AppChat.Hooks.useIsGroupChatEnabled)
local useIsInExperience = require(AppChat.Hooks.useIsInExperience)
local useIsOldestConversationFetched = require(AppChat.Hooks.useIsOldestConversationFetched)
local useIsUserPending = require(AppChat.Hooks.useIsUserPending)
local useIsChatEnabledFromReason = require(AppChat.Hooks.useIsChatEnabledFromReason)
local useAnalytics2 = require(AppChat.Analytics.useAnalytics)
local useTelemetry = require(AppChat.Telemetry.useTelemetry)
local getConversationIds = require(AppChat.Utils.getConversationIds)

local FFlagAppChatPerfTracking = require(AppChat.Flags.FFlagAppChatPerfTracking)
local FFlagAppChatMessageTTIMilestones = require(AppChat.Flags.FFlagAppChatMessageTTIMilestones)
local SignalsMigrationConfig = require(AppChat.Flags.SignalsMigrationConfig)
local AppChatPerfTracker = require(AppChat.Telemetry.AppChatPerfTracker)
local FFlagAppChatConsoleFocusFixes = require(AppChat.Flags.FFlagAppChatConsoleFocusFixes)
local FFlagAppChatServerSideConversationSearch = require(AppChat.Flags.FFlagAppChatServerSideConversationSearch)
local FFlagAppChatSearchSendPlacement = require(AppChat.Flags.FFlagAppChatSearchSendPlacement)
local FFlagAppChatSkipSearchWhenChatDisabled = require(AppChat.Flags.FFlagAppChatSkipSearchWhenChatDisabled)

local useCallback = React.useCallback
local useEffect = React.useEffect

local IsVRAppBuild = AppCommonLib.IsVRAppBuild

local useTokens = Foundation.Hooks.useTokens
local useStyle = UIBlox.Core.Style.useStyle
local useTextSizeOffset = UIBlox.Core.Style.useTextSizeOffset

local NoFriendsView = Components.NoFriendsView

local FFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local FFlagEnableScrollAwayContentScrollableFix = SharedFlags.FFlagEnableScrollAwayContentScrollableFix
local FFlagSignalsNavP3hMisc = SharedFlags.FFlagSignalsNavP3hMisc
local FFlagSignalsNavDeferProjection = SharedFlags.FFlagSignalsNavDeferProjection
local useSignalsEffect

if FFlagSignalsNavDeferProjection then
	local RobloxAppHooks2 = require(parent.RobloxAppHooks)
	useSignalsEffect = RobloxAppHooks2.useSignalsEffect
else
	useSignalsEffect = nil
end

local isChatVisible

if FFlagSignalsNavDeferProjection then
	local getIsChatVisibleNow = require(AppChat.Utils.getIsChatVisibleNow)
	isChatVisible = getIsChatVisibleNow.isChatVisible
else
	isChatVisible = nil
end

local getFFlagChatTabHideGroupsLinkOnVR = require(AppChat.Flags.getFFlagChatTabHideGroupsLinkOnVR)
local GetTopBarStore = require(AppChat.Stores.GetTopBarStore)
local SocialExperiments = require(parent.SocialExperiments)
local PartyPageCarouselExperimentation = SocialExperiments.PartyPageCarouselExperimentation
local SocialExperiments2 = require(parent.SocialExperiments)
local SquadQuickStartExperimentation = SocialExperiments2.SquadQuickStartExperimentation
local useCanAccessParty = require(parent.Squads.useCanAccessParty)
local useConversationList = require(AppChat.Hooks.useConversationList)
local useConversationSearchListProps = require(AppChat.Hooks.useConversationSearchListProps)
local useChatSearchSession = require(AppChat.Hooks.useChatSearchSession)
local FFlagAppChatSearchSessionTelemetry = require(AppChat.Flags.FFlagAppChatSearchSessionTelemetry)
local FFlagAppChatVisibleIsInConversation = require(AppChat.Flags.FFlagAppChatVisibleIsInConversation)
local getIsInConversationForTelemetry = require(script.Parent.Utils.getIsInConversationForTelemetry)
local FFlagAppChatConversationLoadRetry = require(AppChat.Flags.FFlagAppChatConversationLoadRetry)
local RoduxNetworking = require(AppChat.Http.RoduxNetworking)

local shouldReadConversationListFromSignalsStore = SignalsMigrationConfig.shouldReadConversationListFromSignalsStore
local placeId

if game.PlaceId > 0 then
	placeId = tostring(game.PlaceId)
else
	placeId = nil
end

local gameId

if game.GameId > 0 then
	gameId = tostring(game.GameId)
else
	gameId = nil
end

local v2 = {
	topBarHeight = 0,
	isShowingFilterBox = false,
	navigateToSquadLobby = function() end
}

local function areConversationIdsEqual(conversationIds, conversationIds2): boolean -- 1 equivalent call inferred from this helper
	if #conversationIds ~= #conversationIds2 then
		return false
	end

	for k, item in conversationIds do
		if item ~= conversationIds2[k] then
			return false
		end
	end

	return true
end

local function finishChatLandingTTIIfReady(isInteractive: boolean, numElementsRendered: number) -- 1 equivalent call inferred from this helper
	if isInteractive and AppChatPerfTracker.isActive(AppChatPerfTracker.Events.ChatLandingTTI) then
		AppChatPerfTracker.finish(AppChatPerfTracker.Events.ChatLandingTTI, {
			numElementsRendered = numElementsRendered
		})
	end
end

local function encodeConversationIds(conversationIds) -- 2 equivalent calls inferred from this helper
	local success, result = pcall(function()
		return HttpService:JSONEncode(conversationIds)
	end)
	return if success then result else "[]"
end

function ChatLandingContainer(p)
	local joined = Cryo.Dictionary.join(v2, p)

	local v3 = useAnalytics()
	local v4 = useChatPlacementContext()
	local v5 = useDispatch()
	local v6 = useIsChatEnabled()
	local v7 = useIsGroupChatEnabled()
	local privacySettingsEnabled = useIsChatEnabledFromReason("privacySettingsEnabled")
	local globalRulesEnabled = useIsChatEnabledFromReason("globalRulesEnabled")
	local thirdPartyPrivacySettingsEnabled = useIsChatEnabledFromReason("thirdPartyPrivacySettingsEnabled")
	local isInExperience = useIsInExperience()
	local isWideMode = useAppChatIsWideMode(isInExperience)

	if FFlagAppChatPerfTracking and FFlagAppChatMessageTTIMilestones and AppChatPerfTracker.Hooks then
		local v8 = AppChatPerfTracker.getEventName(AppChatPerfTracker.Events.ChatLandingTTI) or ""

		AppChatPerfTracker.Hooks.useTTIRenderAndMountedTracking(v8)
	end

	local appLoaded = useIsAppLoaded()
	local conversationsIsFetching = useAreConversationsFetching()
	local v8 = useHasConversations()
	local oldestConversationIsFetched = useIsOldestConversationFetched()
	local localUserId = useLocalUserId()
	local v9 = useNavigation()
	local v10 = useThemeBackground() ~= nil
	local v11 = useStyle()
	local v12 = useTextSizeOffset()
	local v13 = useAnalytics2()
	local v14

	if FFlagAppChatConsoleFocusFixes then
		v14 = useTokens()
	end

	local v15

	if FFlagAppChatConsoleFocusFixes then
		v15 = v14.Size.Size_1600 + 2 * v12
	else
		v15 = 64 + 2 * v12
	end

	local screenProps = v9.getScreenProps("navigateToLuaAppPages", {})

	local v16 = useGetConversations()
	local v17, v18

	if shouldReadConversationListFromSignalsStore then
		local v19 = useConversationList(true)
		v17 = v19.items
		v18 = v19.listStatus
	else
		v17 = {}
		v18 = {}
	end

	local v19

	if shouldReadConversationListFromSignalsStore then
		v19 = v17
	else
		v19 = v16
	end

	if shouldReadConversationListFromSignalsStore then
		conversationsIsFetching = v18.isFetchingConversations == true
	end

	if shouldReadConversationListFromSignalsStore then
		v8 = #v17 > 0
	end

	if shouldReadConversationListFromSignalsStore then
		oldestConversationIsFetched = v18.oldestConversationIsFetched == true
	end

	local v20, v21

	if FFlagAppChatConversationLoadRetry then
		if shouldReadConversationListFromSignalsStore then
			local isFetchingNextPage = v18.isFetchingNextPage == true

			if v18.isFetchingConversations == true then
				v20 = not isFetchingNextPage
			else
				v20 = false
			end

			if v18.error == nil or v18.hasFetchedInitialPage == true then
				v21 = false
			else
				v21 = not v20
			end
		else
			local v22 = useSelector(function(p2)
				return AppChatNetworking.rodux.GetUserConversations.getStatus(p2)
			end)

			v20 = v22 == RoduxNetworking.Enum.NetworkStatus.Fetching
			v21 = v22 == RoduxNetworking.Enum.NetworkStatus.Failed
		end
	else
		v21 = false
		v20 = false
	end

	local v22, v23

	if FFlagAppChatServerSideConversationSearch then
		local v24 = joined.isShowingFilterBox == true

		if FFlagAppChatSkipSearchWhenChatDisabled then
			v24 = v24 and v6
		end

		local filterText = joined.filterText

		local navigateToConversation = joined.navigateToConversation
		local v25

		if FFlagAppChatSearchSendPlacement then
			v25 = v4.chatPlacement
		end

		v22, v23 = useConversationSearchListProps(filterText, v24, localUserId, v7, navigateToConversation, v25)
	else
		v22 = false
		v23 = {}
	end

	if FFlagAppChatSearchSessionTelemetry then
		local v24

		if joined.isShowingFilterBox == true and joined.filterText ~= nil then
			v24 = joined.filterText:match("%S") ~= nil
		else
			v24 = false
		end

		if FFlagAppChatServerSideConversationSearch and FFlagAppChatSkipSearchWhenChatDisabled then
			v24 = v24 and v6
		end

		useChatSearchSession(v24, FFlagAppChatServerSideConversationSearch)
	end

	if shouldReadConversationListFromSignalsStore then
		useEffect(function()
			if #v16 == 0 and #v17 == 0 then
				return
			end

			local conversationIds = getConversationIds(v16)
			local conversationIds2 = getConversationIds(v17)

			if not areConversationIdsEqual(conversationIds, conversationIds2) then -- inferred equivalent call
				v:warning(
					"Conversation list parity mismatch. Rodux ids: {}, Signals ids: {}",
					encodeConversationIds(conversationIds), -- inferred equivalent call
					encodeConversationIds(conversationIds2) -- inferred equivalent call
				)
			end
		end, { v16, v17 })
	end

	local v24 = usePrevious(v6)
	useEffect(function()
		v:debug("Comparing previousIsChatEnabled ({}) --> isChatEnabled ({})", v24, v6)

		if v24 ~= nil and v24 ~= v6 and v6 then
			v:info("Chat has become enabled, fetching conversations")
			v5(fetchConversationsByPage())
		end
	end, { v5, v6, v24 })

	local useMemo = React.useMemo
	local function fn()
		local count = 0
		local count2 = 0
		local result = {}

		for _, joined2 in v19 do
			if shouldReadConversationListFromSignalsStore and joined2.otherParticipants == nil then
				joined2 = Cryo.Dictionary.join(joined2, {
					otherParticipants = getOtherParticipants(joined2, localUserId)
				})
			end

			if useIsUserPending(joined2) then
				count += 1
			end

			if joined2.moderationType == ConversationChannels.ModerationType.TrustedComms then
				count2 += 1
			end

			local conversationTitle = getConversationTitle(joined2)

			if v7 or joined2.conversationType ~= "MultiUserConversation" then
				table.insert(result, Cryo.Dictionary.join(joined2, { title = conversationTitle }))
			end
		end

		return result, count, count2
	end

	local v25

	if shouldReadConversationListFromSignalsStore then
		v25 = localUserId
	end

	local itemList, pendingConversationCount, unfilteredConversationCount = useMemo(fn, { v19, v7, v25 })

	local v26 = useTelemetry(ChatLandingTelemetryLayer.Context)
	local v27 = v26.emit

	if shouldReadConversationListFromSignalsStore then
		local ref = React.useRef(v26.emit)
		ref.current = v26.emit
		v27 = function(...)
			ref.current(...)
		end
	end

	local v28 = ChatLandingTelemetryState.useSetState()

	useEffect(function()
		v28(function(p2)
			return Cryo.Dictionary.join(p2, {
				chatLandingListCount = #itemList,
				pendingConversationCount = pendingConversationCount,
				unfilteredConversationCount = unfilteredConversationCount
			})
		end)
	end, {
		#itemList,
		pendingConversationCount,
		unfilteredConversationCount,
		v28
	})

	useEffectOnMount(function()
		v26.emit(ChatLandingTelemetryEvents.ScreenRendered, { isChatEnabled = v6 })
	end)

	local v29 = useLocalization({
		chatUnavailableWithUser = "Feature.Chat.Message.ChatUnavailableWithUser",
		networkErrorText = "Feature.Toast.NetworkingError.SomethingIsWrong",
		conversationLoadError = FFlagAppChatConversationLoadRetry and "CommonUI.Messages.Response.PageError" or nil,
		refresh = FFlagAppChatConversationLoadRetry and "CommonUI.Controls.Action.Refresh" or nil
	})

	local navigateToQuickStartSquadInviteFriends = useCallback(function()
		if PartyPageCarouselExperimentation.getPartyPageCarouselEnabled() then
			local guid = HttpService:GenerateGUID(false)

			v3.fireAnalyticsEvent(EventNames.ChatLandingPartyQuickStartButtonClicked, {
				clickLocation = v4.chatPlacement,
				partyAttemptId = guid,
				placeId = placeId,
				universeId = gameId
			})

			v9.navigate(EnumScreens.QuickStartSquadInviteFriends, { uuid = guid })
		end
	end, { v3, v4, v9, placeId, gameId })

	local navigateToConversationFromUserId = useCallback(function(p2)
		if PartyPageCarouselExperimentation.getPartyPageCarouselEnabled() then
			v5(createConversation("one_to_one", { p2 }, v13, "navigateToConversationFromSocialCarousel")):andThen(function(p3)
				if FFlagAppChatPerfTracking then
					AppChatPerfTracker.start(AppChatPerfTracker.Events.ChatConversationTTI, {
						conversationId = p3.id
					})
				end

				v9.navigate(EnumScreens.ChatConversation, { conversationId = p3.id })
			end):catch(function(p3)
				local toastTitle

				if parseCreateConversationErrors(p3) == "participant_chat_disabled" then
					toastTitle = v29.chatUnavailableWithUser
				else
					toastTitle = v29.networkErrorText
				end

				v9.navigate(EnumScreens.RoactChatToast, {
					toastProps = {
						toastContent = { toastTitle = toastTitle }
					}
				})

				if v13 then
					v13.fireAnalyticsEvent(EventNames.NewConversationCreated, {
						createConversationResult = CreateConversationError.FetchConversationError
					})
				end
			end)
		end
	end, { v5, v29, parseCreateConversationErrors, v9, v13 })

	local empty = Cryo.isEmpty(itemList)
	local isChatLoading = useChatSettingsRetrievalStatus() ~= "Done"
		or empty and conversationsIsFetching
		or empty and v8

	local v30 = false
	local v31 = false
	local v32 = false
	local v49 = useIsExternalNavigationAvailable({
		EnumScreens.AddFriends,
		EnumScreens.PrivacySettings,
		EnumScreens.Groups
	})

	local v50 = FFlagAppIaScrollAway and not isInExperience and AppNavBar.getScrollAwayEnabled()

	local canAccessParty = useCanAccessParty()
	local isPartyQuickStartEnabled = SquadQuickStartExperimentation.getPartyQuickStartChangesEnabled()
		and canAccessParty

	local v53 = isChatLoading

	if FFlagAppChatConversationLoadRetry and v6 and not v22 and empty then
		v53 = v53 or v20
	end

	local v54

	if v53 then
		local createElement = React.createElement
		local v55 = {
			topBarHeight = joined.topBarHeight,
			pageHeaderText = joined.pageHeaderText,
			cellHeight = v15,
			cellWidth = 375,
			topPadding = 0,
			pageBackgroundTransparency = 0
		}
		local topPadding

		if FFlagAppIaScrollAway and v50 then
			topPadding = joined.topBarHeight
		end

		v55.topPadding = topPadding
		v55.pageBackgroundTransparency = v10 and 1 or nil
		v54 = createElement(ChatLoadingContainer, v55)
		v30 = true
	elseif
		FFlagAppChatConversationLoadRetry
		and v6
		and not v22
		and empty
		and appLoaded
		and not conversationsIsFetching
		and v21
	then
		v54 = React.createElement(Foundation.Empty, {
			text = v29.conversationLoadError,
			button = { text = v29.refresh, onActivated = joined.onRetryConversations }
		})
		v30 = true
	elseif v6 and (v22 or not empty or not appLoaded or conversationsIsFetching) then
		local formatted = `conversationListWithTopBar{joined.filterText}`

		v30 = true
		v31 = true
		v32 = true

		local createElement = React.createElement

		local join = Cryo.Dictionary.join
		local filterText

		if joined.isShowingFilterBox then
			filterText = joined.filterText or nil
		end

		local v55 = {
			filterText = filterText,
			key = formatted,
			itemList = itemList,
			appLoaded = appLoaded,
			localUserId = localUserId,
			conversationsIsFetching = conversationsIsFetching,
			oldestConversationIsFetched = oldestConversationIsFetched,
			entryHeight = v15,
			isInExperience = isInExperience,
			isWideMode = isWideMode,
			navigateToConversationFromUserId = 0,
			navigateToQuickStartSquadInviteFriends = 0,
			showGroupsLink = 0,
			canvasTopPadding = 0,
			pageBackgroundTransparency = 0,
			canAccessParty = 0,
			isPartyQuickStartEnabled = 0
		}

		if not PartyPageCarouselExperimentation.getPartyPageCarouselEnabled() then
			navigateToConversationFromUserId = nil
		end

		v55.navigateToConversationFromUserId = navigateToConversationFromUserId

		if not PartyPageCarouselExperimentation.getPartyPageCarouselEnabled() then
			navigateToQuickStartSquadInviteFriends = nil
		end

		v55.navigateToQuickStartSquadInviteFriends = navigateToQuickStartSquadInviteFriends

		v55.showGroupsLink = v49[EnumScreens.Groups]
		local canvasTopPadding

		if FFlagAppIaScrollAway and v50 then
			canvasTopPadding = joined.topBarHeight
		end

		v55.canvasTopPadding = canvasTopPadding
		v55.pageBackgroundTransparency = v10 and 1 or nil
		v55.canAccessParty = canAccessParty
		v55.isPartyQuickStartEnabled = isPartyQuickStartEnabled
		v54 = createElement(ConversationListWithTopBar, join(joined, v55, v23))
	elseif v6 then
		v54 = React.createElement("Frame", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundColor3 = v11.Theme.BackgroundDefault.Color,
			BackgroundTransparency = v10 and 1 or v11.Tokens.Color.None.Transparency,
			BorderSizePixel = 0
		}, {
			NoFriendsView = React.createElement(NoFriendsView, {
				pageRenderReport = function()
					v26.emit(ChatLandingTelemetryEvents.ChatEmptyStateScreenRendered, {
						emptyStateType = EmptyStateType.NoFriendsView
					})
				end,
				openAddFriendsPage = function()
					v26.emit(ChatLandingTelemetryEvents.ChatAddFriendsBtnClicked, {})
					screenProps[AppPage.CoHubAddConnections]()
				end,
				noFriendsHeaderKey = "Feature.Chat.Label.AddFriends",
				noFriendsTextLabelKey = "Feature.Chat.Text.NoFriends",
				addFriendsBtnLabelKey = "Feature.Chat.Label.AddFriends",
				addFriendsBtnEnabled = v49[EnumScreens.AddFriends]
			})
		})
		v30 = true
	else
		v54 = React.createElement(NoConversationsLanding, {
			chatEnabled = v6,
			privacySettingsEnabled = privacySettingsEnabled,
			globalRulesEnabled = globalRulesEnabled,
			thirdPartyPrivacySettingsEnabled = thirdPartyPrivacySettingsEnabled,
			canNavigateToPrivacySettings = v49[EnumScreens.PrivacySettings],
			canNavigateToAddFriends = v49[EnumScreens.AddFriends],
			onCallToAction = function(p2)
				if p2 == "privacy" then
					joined.navigateToPrivacy()
				elseif p2 == "friends" then
					v26.emit(ChatLandingTelemetryEvents.ChatAddFriendsBtnClicked, {})
					screenProps[AppPage.CoHubAddConnections]()
				end
			end,
			fireRenderEvent = function(p2)
				local emptyStateType

				if p2 == "friends" then
					emptyStateType = EmptyStateType.NoFriendsView
				elseif p2 == "privacy" then
					emptyStateType = EmptyStateType.ChatSettingsDisabledView
				elseif p2 == "regional" then
					emptyStateType = EmptyStateType.ChatUnavailableRegionView
				else
					emptyStateType = EmptyStateType.EmptyConversationList
				end

				v26.emit(ChatLandingTelemetryEvents.ChatEmptyStateScreenRendered, {
					emptyStateType = emptyStateType
				})
			end
		})
	end

	if FFlagAppIaScrollAway and FFlagEnableScrollAwayContentScrollableFix then
		useEffect(function()
			if not v50 then
				return
			end

			VisibilityControl.setContentScrollable(v32)
		end, { v32, v50 })
	end

	local v55 = getFFlagChatTabHideGroupsLinkOnVR() and IsVRAppBuild() and true or v30

	useEffect(function()
		if isInExperience then
			GetTopBarStore(false).setScreenTopBar(EnumScreens.ChatLanding, {
				rightHidden = not v31
			})
		end
	end, { v31, isInExperience })

	if not v55 and v49[EnumScreens.Groups] then
		local createElement = React.createElement
		local fragment = React.Fragment
		local uiPadding

		if FFlagAppIaScrollAway and v50 then
			uiPadding = React.createElement("UIPadding", {
				PaddingTop = UDim.new(0, joined.topBarHeight)
			})
		end

		v54 = createElement(fragment, nil, {
			UIPadding = uiPadding,
			groupsLink = React.createElement(ConversationGroupsEntryContainer, { entryHeight = v15 }),
			chatFrame = React.createElement("Frame", {
				Size = UDim2.new(1, 0, 1, -v15),
				Position = UDim2.new(0, 0, 0, v15),
				BackgroundTransparency = 1,
				BorderSizePixel = 0
			}, { chatContainer = v54 })
		})
	end

	local v56 = useChatIsVisible()

	React.useEffect(function()
		if v56 then
			local appChatVisible = ChatLandingTelemetryEvents.AppChatVisible
			local v58 = { isChatEnabled = v6, isChatLoading = isChatLoading, isInConversation = 0 }
			local isInConversation

			if FFlagAppChatVisibleIsInConversation then
				isInConversation = getIsInConversationForTelemetry(v9)
			end

			v58.isInConversation = isInConversation
			v27(appChatVisible, v58)
		end
	end, { v56, v6, isChatLoading })

	if FFlagAppChatPerfTracking then
		React.useEffect(function()
			if not v56 then
				return
			end

			local v57 = not v53 and v6
			v:debug(
				"TTI Ready Check (ChatLanding): isLoading={}, isChatEnabled={}, itemCount={}, ready={}",
				v53,
				v6,
				#itemList,
				v57
			)

			if v57 and AppChatPerfTracker.isActive(AppChatPerfTracker.Events.ChatLandingTTI) then
				AppChatPerfTracker.finish(AppChatPerfTracker.Events.ChatLandingTTI, {
					numElementsRendered = #itemList
				})
			end
		end, {
			v56,
			v53,
			v6,
			#itemList
		})

		if FFlagSignalsNavDeferProjection then
			local current2 = {
				isInteractive = not v53 and v6,
				numElementsRendered = #itemList
			}
			local ref = React.useRef(current2)

			if v56 then
				ref.current = current2
			end

			useSignalsEffect(isChatVisible, function(flag: boolean)
				if flag then
					local current = ref.current
					finishChatLandingTTIIfReady(current.isInteractive, current.numElementsRendered) -- inferred equivalent call
				end
			end)
		end
	end

	local ref = React.useRef({ isChatEnabled = v6, isChatLoading = isChatLoading })

	React.useEffect(function()
		ref.current = { isChatEnabled = v6, isChatLoading = isChatLoading }
	end, { v6, isChatLoading })

	useEffect(function()
		return function()
			if v56 then
				v27(ChatLandingTelemetryEvents.AppChatClosed, ref.current)
			end
		end
	end, { v56 })

	if not FFlagSignalsNavP3hMisc then
		return v54
	end

	local ref2 = React.useRef(nil)

	if v56 or ref2.current == nil then
		ref2.current = v54
	end

	return ref2.current
end

local function paginatorParameters()
	return { pageSize = 30 }
end

local v3 = compose(RoactRodux.connect(nil, mapDispatchToProps), RoactPaginator.connect(paginatorParameters))(ChatLandingContainer)

local function PaginatorPropsBridge(p): nil
	local v4 = p[RoactPaginator.loadNext]
	local v5 = p[RoactPaginator.loadPrevious]
	local onPaginatorReady = p.onPaginatorReady
	React.useLayoutEffect(function()
		onPaginatorReady({ [RoactPaginator.loadNext] = v4, [RoactPaginator.loadPrevious] = v5 })
	end, { v4, v5, onPaginatorReady })
	return nil
end

local v4 = compose(RoactRodux.connect(nil, mapDispatchToProps), RoactPaginator.connect(paginatorParameters))(PaginatorPropsBridge)

local v5 = RoactRodux.connect(nil, mapDispatchToProps)(ChatLandingContainer)

local function ChatLandingContainerWithRetry(p)
	local state, setState = React.useState(0)
	local ref = React.useRef({})
	local onRetryConversations = useCallback(function()
		setState(function(p2)
			return p2 + 1
		end)
	end, {})
	local onPaginatorReady = useCallback(function(current)
		ref.current = current
	end, {})
	local v6 = useCallback(function(...)
		local v6 = ref.current[RoactPaginator.loadNext]

		if v6 then
			return v6(...)
		end

		return nil
	end, {})
	local v7 = useCallback(function(...)
		local v7 = ref.current[RoactPaginator.loadPrevious]

		if v7 then
			return v7(...)
		end

		return nil
	end, {})

	return React.createElement(React.Fragment, nil, {
		Paginator = React.createElement(v4, { key = state, onPaginatorReady = onPaginatorReady }),
		Landing = React.createElement(
			v5,
			Cryo.Dictionary.join(p, {
				[RoactPaginator.loadNext] = v6,
				[RoactPaginator.loadPrevious] = v7,
				onRetryConversations = onRetryConversations
			})
		)
	})
end

if FFlagAppChatConversationLoadRetry then
	return ChatLandingContainerWithRetry
end

return v3
