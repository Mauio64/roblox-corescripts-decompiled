local FFlagBuildExperienceModelPicker = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceModelPicker")
local prepareBuildModelSelectionTarget = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/prepareBuildModelSelectionTarget")
local GetBuildModelSelectionStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetBuildModelSelectionStore")

local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local Navigation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Navigation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local RoactNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/RoactNavigation")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SharedFlags")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization").Hooks.useLocalization
local LocalizationStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/LocalizationStrings")

local fullscreenPageWithSafeArea = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/AppBlox").FullscreenPageWithSafeArea
local loading = Foundation.Loading
local overlayProvider = Foundation.OverlayProvider
local view = Foundation.View
local CreatorAgentChat = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/DataHydration/CreatorAgentChat")
local useNavigationFocus = Navigation.useNavigationFocus

local iconName = Foundation.Enums.IconName
local iconSize = Foundation.Enums.IconSize
local button = Foundation.Button
local buttonVariant = Foundation.Enums.ButtonVariant
local fillBehavior = Foundation.Enums.FillBehavior
local inputSize = Foundation.Enums.InputSize
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SignalsReact")
local localUserIdStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/LocalUserIdStore").LocalUserIdStore
local BuildPageHeader = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/BuildPageHeader/BuildPageHeader")
local BuildChatPage = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/BuildChatPage/BuildChatPage")
local ChatSheet = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/ChatSheet/ChatSheet")
local fFlagBuildExperienceLibrary = SharedFlags.FFlagBuildExperienceLibrary
local openLibrary = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/openLibrary")
local SearchPageContainer = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/SearchPage/SearchPageContainer")
local SearchEmptyState = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/SearchEmptyState/SearchEmptyState")
local SubagentStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/SubagentStatus")
local MyCreationsTab = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/MyCreationsTab/MyCreationsTab")
local ExperienceResultsList = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/MyCreationsTab/ExperienceResultsList")

local ExperienceResultsLoadingSkeleton = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/MyCreationsTab/ExperienceResultsLoadingSkeleton")
local useMyCreationsResults = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/MyCreationsTab/useMyCreationsResults")
local BuildOverflowMenuScreens = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/BuildPillMenu/BuildOverflowMenuScreens")
local FFlagBuildExperienceMonetizationNativeUI = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceMonetizationNativeUI")
local OverflowMenuPageShell = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/BuildPillMenu/OverflowMenuPageShell")
local PrivateInvitesPickerHost = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/PrivateInvitesPicker/PrivateInvitesPickerHost")
local CreatorCreditPageContainer = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/CreatorCreditSheet/CreatorCreditPageContainer")

local CreatorCreditBalanceChipContainer = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/CreatorCreditSheet/CreatorCreditBalanceChip/CreatorCreditBalanceChipContainer")
local AdsStatsView = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Ads/AdsStatsView")
local useAdsStatsPageViewModel = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Ads/useAdsStatsPageViewModel")
local AdsManagerMenuButton = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Ads/AdsManagerMenuButton")
local AdCampaignCreatedToast = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Ads/AdCampaignCreatedToast")

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local useSessionSummary = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/useSessionSummary")
local useScrollPerformanceTracker = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/useScrollPerformanceTracker")

local v5 = { 0.5, 1 }
local FFlagBuildAdUpsell = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildAdUpsell")
local FFlagBuildInspirationTab = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildInspirationTab")
local FFlagEnableBuildAdPromotion = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagEnableBuildAdPromotion")

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetBuildOverflowMenuStore/createBuildOverflowMenuStore")
local GetBuildExperienceRefreshStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetBuildExperienceRefreshStore")
local GetSearchQueryStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetSearchQueryStore")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetSearchQueryStore/createSearchQueryStore")
local BuildNavigationParams = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/BuildNavigationParams")
local resumeBuildChat = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/resumeBuildChat")
local useBuildPageLayout = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/useBuildPageLayout")
local useManageBuildNavBarVisibility = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/useManageBuildNavBarVisibility")
local useOnScreenKeyboardVisible = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/useOnScreenKeyboardVisible")
local FFlagBuildPublishNavigationSheet = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildPublishNavigationSheet")
local FFlagBuildPublishSheetReturnOnBack = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildPublishSheetReturnOnBack")
local FFlagBuildExperiencePrivateInvites = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperiencePrivateInvites")
local FFlagBuildExperienceEventContextTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceEventContextTelemetry")

local FFlagBuildExperienceMyCreationsLongPressMenu = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceMyCreationsLongPressMenu")
local FFlagBuildExperiencePreviewsTab = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperiencePreviewsTab")
local FFlagBuildUpdatedSearchUXForGA = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildUpdatedSearchUXForGA")

local v6 = if FFlagBuildExperiencePreviewsTab then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetBuildHomeTabStore") else nil

local useThemeBackground = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/ThemeBackground").useThemeBackground
local FFlagBuildWithGroups = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildWithGroups")

local v7 = if FFlagBuildExperiencePreviewsTab then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/BuildHomeTabs/BuildHomeTabsContainer") else nil

local BUILD_HOME_TAB = if FFlagBuildInspirationTab then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetBuildHomeTabStore/createBuildHomeTabStore").BUILD_HOME_TAB else nil

local v8 = if FFlagBuildInspirationTab then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/BuildInspirationConstants") else nil

local v9 = if FFlagBuildInspirationTab then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/BuildInspirationSeeMorePage") else nil

local v10 = if FFlagBuildInspirationTab then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/registerBuildSduiActions") else nil

local fFlagEnableBuildTabOverride = SharedFlags.FFlagEnableBuildTabOverride
local FFlagBuildExperienceHomeTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceHomeTelemetry")
local fFlagBuildExperienceAnalytics = SharedFlags.FFlagBuildExperienceAnalytics
local fFlagBuildExperienceHideNavBarOnSubPages = SharedFlags.FFlagBuildExperienceHideNavBarOnSubPages
local FFlagBuildExperienceChatOpenTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceChatOpenTelemetry")
local FFlagBuildExperienceChatOpenId = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceChatOpenId")
local FFlagBuildExperiencePageImpressions = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperiencePageImpressions")
local useBuildPageImpression = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/useBuildPageImpression")
local getCreatorCreditUsageImpressionParameters = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/getCreatorCreditUsageImpressionParameters")
local FFlagBuildExperienceAdsAndRobuxTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceAdsAndRobuxTelemetry")
local GetAdsCampaignDeepLinkStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetAdsCampaignDeepLinkStore")
local sendBuildExperienceEvent = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/sendBuildExperienceEvent")
local v11 = FFlagBuildAdUpsell or FFlagBuildExperienceMonetizationNativeUI
local v12 = not fFlagEnableBuildTabOverride
local BuildEligibilityDialog = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/BuildEligibilityDialog")
local useBuildPageEligibility = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/useBuildPageEligibility")
local BuildComingSoonView = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/BuildComingSoon/BuildComingSoonView")
local UniversalAppPolicy = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/UniversalAppPolicy")
local FFlagBuildComingSoon = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildComingSoon")

local v13 = if FFlagBuildPublishNavigationSheet then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/PublishSheet/PublishSheetController") else nil

local useTTINavigationTracking = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/TTINavigationTracking").useTTINavigationTracking

local v14 = {
	BuildHome = BuildNavigationParams.BUILD_HOME_SCREEN,
	BuildChat = BuildNavigationParams.BUILD_CHAT_SCREEN,
	BuildSearch = "BuildSearch",
	BuildAgents = "BuildAgents",
	BuildAgentDetails = "BuildAgentDetails",
	BuildCreatorCredit = "BuildCreatorCredit",
	BuildGetUsers = "BuildGetUsers",
	BuildInspirationSeeMore = 0
}

local v15 = if FFlagBuildInspirationTab then v8.SeeMoreScreen else nil
v14.BuildInspirationSeeMore = v15

local function shouldShowSearchEmptyState(p2, p3)
	return p2 == "" or (p2 ~= p3.query or p3.isSettledNoResults)
end

local function findGroup(p2, p3)
	if p2 == nil or p3 == nil then
		return nil
	end

	for k, group in p2.groups do
		if group.name == p3 then
			return group
		end
	end

	return nil
end

local function useLiveSubagentTaskState(navigation)
	local target = BuildNavigationParams.getTarget(navigation)
	assert(target ~= nil, "Agent pages require a build target")
	local creatorAgentChatStore = CreatorAgentChat.getCreatorAgentChatStore()

	local v16 = if FFlagBuildExperienceModelPicker then SignalsReact.useSignalState(localUserIdStore.getCurrentUserId) else nil

	return useSessionSummary((React.useMemo(function()
		return creatorAgentChatStore.getSessionForProject(
			target.universeId,
			target.placeId,
			target.sessionId
		)
	end, {
		creatorAgentChatStore,
		target.universeId,
		target.placeId,
		target.sessionId,
		v16
	}))).subagentTaskState or BuildNavigationParams.getSubagentTaskState(navigation)
end

local function useOpenBuildChat(navigation, p2)
	local function fn(state, p3)
		if FFlagBuildExperienceModelPicker then
			state = prepareBuildModelSelectionTarget(state)
		end

		if FFlagBuildExperienceChatOpenId then
			state = table.clone(state)
			local HttpService = game:GetService("HttpService")
			state.chatOpenId = HttpService:GenerateGUID(false)
		end

		if FFlagBuildExperienceChatOpenTelemetry then
			local v18 = {
				universeId = state.universeId,
				placeId = state.placeId,
				conversationId = 0,
				chatOpenId = 0
			}
			local v19 = if FFlagBuildExperienceEventContextTelemetry then state.sessionId else nil
			v18.conversationId = v19
			v18.chatOpenId = state.chatOpenId
			local v20 = {
				isNewGame = tostring(state.isNewGameTarget == true),
				context = 0
			}
			local v21 = if FFlagBuildExperienceEventContextTelemetry then p3 or p2 else nil
			v20.context = v21
			sendBuildExperienceEvent("CHAT_OPEN", v18, v20)
		end

		navigation.navigate(v14.BuildChat, { target = state })
	end

	return React.useCallback(fn, { navigation, if FFlagBuildExperienceEventContextTelemetry then p2 else nil })
end

local function useHomeConfigurationPages(navigation)
	local state, setState = React.useState(nil)
	local state2, setState2 = React.useState(false)
	local v16 = React.useCallback(function()
		setState2(false)
	end, {})
	local v17 = React.useCallback(function(p2, p3)
		navigation.navigate(p2, { target = p3 })
	end, { navigation })
	return {
		onOpenConfigurationPage = React.useCallback(function(p2, p3)
			if FFlagBuildPublishNavigationSheet and p2 == "publish" then
				setState(p3)
				setState2(true)
			else
				local v18 = BuildOverflowMenuScreens.SCREEN_BY_PAGE[p2]

				if v18 == nil then
					return
				end

				navigation.navigate(v18, { target = p3 })
			end
		end, { navigation }),
		publishSheetTarget = state,
		isPublishSheetOpen = state2,
		onClosePublishSheet = v16,
		navigateToPublishSubPage = v17
	}
end

local function BuildMonetizationScreen(p2)
	local navigation = p2.navigation
	local target = BuildNavigationParams.getTarget(navigation)
	local state, setState = React.useState(false)
	local v16 = target ~= nil
	local v17 = React.useCallback(function()
		if v16 then
			setState(true)
		end
	end, { v16 })
	local v18 = React.useCallback(function()
		setState(false)
	end, {})

	React.useEffect(function()
		if not state then
			return
		end

		local v19 = navigation.addListener(RoactNavigation.Events.WillBlur, v18)
		return function()
			v19.remove()
		end
	end, { state, navigation, v18 })

	local createElement = React.createElement
	local fragment = React.Fragment
	local v20 = {
		Page = React.createElement(BuildOverflowMenuScreens.BuildMonetizationScreen, {
			navigation = navigation,
			onComposerActivated = v17
		}),
		Chat = 0
	}

	local v21 = if state and target ~= nil then React.createElement(ChatSheet, {
		autoFocusComposer = true,
		defaultSnapPointIndex = 1,
		isOpen = true,
		onClose = v18,
		placeId = target.placeId,
		sessionId = target.sessionId,
		snapPoints = v5,
		universeId = target.universeId
	}) else nil
	v20.Chat = v21
	return createElement(fragment, nil, v20)
end

local function BuildHomeScreen(p2)
	local screenProps = p2.screenProps or {}
	local navigation = p2.navigation
	local v16 = useBuildPageLayout()
	local v17 = useNavigationFocus()
	local tokens = v16.tokens
	local fallbackExperienceName = useLocalization({
		fallbackExperienceName = LocalizationStrings.BUILD_ASSISTANT_FALLBACK_NAME
	}).fallbackExperienceName

	local v18 = useOpenBuildChat(navigation, FFlagBuildExperienceEventContextTelemetry and "my_creations" or nil)

	local v19 = if FFlagBuildExperienceMyCreationsLongPressMenu then useHomeConfigurationPages(navigation) else nil

	local publishSheetTarget = if v19 ~= nil then v19.publishSheetTarget else nil
	local v20 = useThemeBackground() ~= nil

	local useEffect = React.useEffect
	local function fn()
		if FFlagBuildAdUpsell then
			local v21 = GetAdsCampaignDeepLinkStore(false)

			if screenProps.resumeRequestId then
				local universeId = if screenProps.adsCampaignIntent then screenProps.universeId else nil

				if v21.begin(screenProps.resumeRequestId, universeId) and universeId ~= nil then
					sendBuildExperienceEvent("AD_CAMPAIGN_DEEP_LINK_RECEIVED", {
						universeId = screenProps.universeId
					}, {
						requestId = screenProps.resumeRequestId
					})
				end
			else
				local request = v21.getRequest(false)

				if request ~= nil then
					v21.finish(request.id)
				end
			end
		end

		local v22 = {
			universeId = screenProps.universeId,
			sessionId = screenProps.sessionId,
			creatorAgentChatStore = screenProps.creatorAgentChatStore,
			configurationStore = screenProps.configurationStore,
			fallbackExperienceName = fallbackExperienceName,
			onOpenChat = 0
		}
		local v23

		if FFlagBuildExperienceEventContextTelemetry then
			v23 = function(p3)
				v18(p3, "deep_link")
			end
		else
			v23 = v18
		end

		v22.onOpenChat = v23
		return resumeBuildChat(v22)
	end

	local universeId = screenProps.universeId
	local sessionId = screenProps.sessionId
	local resumeRequestId = screenProps.resumeRequestId
	local v22 = if FFlagBuildAdUpsell then screenProps.adsCampaignIntent else nil
	useEffect(fn, {
		v18,
		universeId,
		sessionId,
		resumeRequestId,
		v22,
		screenProps.creatorAgentChatStore,
		screenProps.configurationStore,
		fallbackExperienceName
	})

	local searchQueryStore = screenProps.searchQueryStore or GetSearchQueryStore()

	local v23 = if FFlagBuildUpdatedSearchUXForGA and FFlagBuildExperiencePreviewsTab then v6().useTab() == "Games" else nil

	local v24 = React.useCallback(function()
		local v25 = searchQueryStore

		if FFlagBuildExperienceHomeTelemetry then
			sendBuildExperienceEvent("SEARCH_OPEN", {}, { context = "home_header" })
		end

		v25.beginSearch()

		if not FFlagBuildUpdatedSearchUXForGA then
			navigation.navigate(v14.BuildSearch, { searchQueryStore = v25 })
		end
	end, { navigation, searchQueryStore })
	local v25, v26

	if FFlagBuildInspirationTab then
		v25 = v6().useTab() == BUILD_HOME_TAB.Games

		v26 = React.useCallback(function(p3)
			navigation.navigate(v14.BuildInspirationSeeMore, { sort = p3 })
		end, { navigation })
	else
		v25 = true
	end

	local createElement = React.createElement
	local v28 = {
		LayoutOrder = 3,
		creatorAgentChatStore = screenProps.creatorAgentChatStore,
		configurationStore = screenProps.configurationStore,
		searchStore = screenProps.searchStore,
		searchQueryStore = screenProps.searchQueryStore,
		isActiveTab = 0,
		isFocused = 0,
		autoOpenNewGame = 0,
		onOpenChat = 0,
		onOpenConfigurationPage = 0
	}

	if not (FFlagBuildUpdatedSearchUXForGA and FFlagBuildExperiencePreviewsTab) then
		v23 = nil
	end

	v28.isActiveTab = v23

	v28.isFocused = v17

	if screenProps.universeId == nil then
		if screenProps.sessionId ~= nil then
			v25 = false
		end
	else
		v25 = false
	end

	v28.autoOpenNewGame = v25
	v28.onOpenChat = v18
	local v29 = if v19 ~= nil then v19.onOpenConfigurationPage else nil
	v28.onOpenConfigurationPage = v29
	local v30 = createElement(MyCreationsTab, v28)

	local createElement2 = React.createElement
	local v32 = {
		BackgroundColor3 = tokens.Color.Surface.Surface_0.Color3,
		BackgroundTransparency = v20 and 1 or tokens.Color.Surface.Surface_0.Transparency,
		includeBottomBar = v16.shouldIncludeBottomBar,
		includeStatusBar = true
	}

	local createElement3 = React.createElement

	local children = {
		Header = React.createElement(BuildPageHeader, {
			LayoutOrder = 1,
			height = v16.topBarHeight,
			isFocused = if FFlagBuildUpdatedSearchUXForGA then v17 else nil,
			searchQueryStore = searchQueryStore,
			onOpenSearch = v24
		}),
		Content = 0
	}

	local createElement5 = React.createElement

	if FFlagBuildExperiencePreviewsTab then
		v30 = React.createElement(v7, {
			LayoutOrder = 3,
			gamesContent = v30,
			isFocused = v17,
			searchStore = screenProps.searchStore,
			searchQueryStore = searchQueryStore,
			onOpenChat = if FFlagBuildInspirationTab then v18 else nil,
			onOpenInspirationSeeMore = v26
		})
	end

	children.Content = createElement5(
		view,
		{
			LayoutOrder = 2,
			ZIndex = 4,
			tag = "col align-x-center fill gap-small size-full-0"
		},
		{ SearchBarContainer = nil, MyCreations = v30 }
	)
	local v33 = {
		Page = createElement3(view, {
			tag = {
				["col align-x-center size-full"] = true,
				["bg-surface-0"] = not v20
			}
		}, children),
		PublishSheet = 0
	}
	local v42

	if FFlagBuildPublishNavigationSheet and v19 ~= nil and publishSheetTarget ~= nil and publishSheetTarget.universeId ~= nil then
		v42 = React.createElement(v13, {
			isOpen = v19.isPublishSheetOpen,
			target = publishSheetTarget,
			onClose = v19.onClosePublishSheet,
			navigateToSubPage = v19.navigateToPublishSubPage,
			isCovered = if FFlagBuildPublishSheetReturnOnBack then not v17 else nil
		})
	end

	v33.PublishSheet = v42
	return createElement2(fullscreenPageWithSafeArea, v32, v33)
end

local function BuildHomeOrComingSoonScreen(p2)
	if UniversalAppPolicy.useAppPolicy(function(p3)
		return p3.getCanViewBuildComingSoon()
	end) then
		return React.createElement(BuildComingSoonView)
	end

	return React.createElement(BuildHomeScreen, p2)
end

local function BuildSearchResults(props)
	local v16 = props.searchQueryStore.useDraftQuery()
	local current = props.closingSnapshot.current
	local results = if current == nil then props.results else current.results
	local v17

	if current == nil then
		v17 = v16 == "" or v16 ~= results.query or results.isSettledNoResults
	else
		v17 = current.showEmptyState
	end

	if v17 then
		return React.createElement(SearchEmptyState, { testId = "SearchPage.EmptyState" })
	end

	return React.createElement(ExperienceResultsList, {
		items = results.items,
		hasDisplayedItems = #results.displayedItems > 0,
		hasDisplayedResult = results.hasDisplayedResult,
		hasPendingSummary = results.hasPendingSummary,
		listStatus = results.listStatus,
		failedLoadMore = results.failedLoadMore,
		retryLoadMore = results.retryLoadMore,
		loadError = results.loadError,
		onOpenChat = props.onOpenChat,
		onRowOpened = results.acknowledgeGame,
		testIdPrefix = "SearchPage"
	})
end

local function BuildSearchScreen(p2)
	local screenProps = p2.screenProps or {}
	local navigation = p2.navigation
	local v16 = useBuildPageLayout()
	local v17 = useNavigationFocus()
	local v18 = useOnScreenKeyboardVisible()
	local v19 = navigation.getParam("searchQueryStore") or screenProps.searchQueryStore or GetSearchQueryStore()
	local v20 = SignalsReact.useSignalBinding(v19.getDraftQuery)
	local v21 = useLocalization({
		searchbarPlaceholder = "Feature.Build.Label.SearchGames"
	})

	local v22 = useOpenBuildChat(navigation, FFlagBuildExperienceEventContextTelemetry and "search_results" or nil)
	local v23 = useMyCreationsResults({
		creatorAgentChatStore = screenProps.creatorAgentChatStore,
		configurationStore = screenProps.configurationStore,
		searchStore = screenProps.searchStore,
		searchQueryStore = v19,
		isFocused = v17
	})

	local ref = React.useRef(nil)
	local current = ref.current
	local mapped = v20:map(function(p3)
		local current2 = ref.current

		if current2 == nil then
			return p3
		end

		return current2.query
	end)

	local v24 = if current == nil then v23 else current.results
	local ref2 = React.useRef(nil)
	useScrollPerformanceTracker("LuaApp_Build_Search_Scroll", ref2)
	local v25 = React.useCallback(function()
		if v24.isLoadingMore then
			return React.createElement(ExperienceResultsLoadingSkeleton, {
				LayoutOrder = 1,
				index = 1,
				testIdPrefix = "SearchPage"
			})
		end

		return nil
	end, { v24.isLoadingMore })
	local v26 = React.useCallback(function()
		local draftQuery = v19.getDraftQuery()
		local v27 = ref
		local v28 = { query = draftQuery, results = v23, showEmptyState = 0 }

		local v29 = v23
		v28.showEmptyState = draftQuery == "" or draftQuery ~= v29.query or v29.isSettledNoResults
		v27.current = v28

		v19.endSearch()
		navigation.goBack()
	end, { ref, navigation, v23, v19 })

	React.useEffect(function()
		v19.beginSearch()
		return v19.endSearch
	end, { v19 })

	return React.createElement(fullscreenPageWithSafeArea, {
		BackgroundColor3 = v16.tokens.Color.Surface.Surface_0.Color3,
		BackgroundTransparency = v16.tokens.Color.Surface.Surface_0.Transparency,
		includeBottomBar = v16.shouldIncludeBottomBar and not v18,
		includeStatusBar = true
	}, {
		Page = React.createElement(SearchPageContainer, {
			ref = ref2,
			createFooter = v25,
			onBack = v26,
			onCanvasPositionChangedCallback = v24.loadMoreIfNeeded,
			onCanvasSizeChangedCallback = v24.loadMoreIfNeeded,
			refresh = v24.refresh,
			searchBarProps = {
				clear = v19.clear,
				onFocusGained = v19.beginSearch,
				placeholder = v21.searchbarPlaceholder,
				query = mapped,
				setQuery = v19.setQuery,
				shouldFocus = v17
			},
			showEmptyState = false
		}, {
			ExperienceResults = React.createElement(BuildSearchResults, {
				closingSnapshot = ref,
				onOpenChat = v22,
				results = v23,
				searchQueryStore = v19
			})
		})
	})
end

local function BuildChatScreen(p2)
	local navigation = p2.navigation
	local target = BuildNavigationParams.getTarget(navigation)

	local v16 = if fFlagBuildExperienceAnalytics then BuildNavigationParams.getInitialPrompt(navigation) else nil

	local v17 = GetBuildExperienceRefreshStore()
	local v18 = useBuildPageLayout()

	local v19 = not (v11 or FFlagBuildExperienceAdsAndRobuxTelemetry or FFlagBuildPublishSheetReturnOnBack) or useNavigationFocus()

	local v20 = useOnScreenKeyboardVisible()
	local state, setState = React.useState(false)
	local state2, setState2 = React.useState(false)

	if FFlagBuildExperienceModelPicker then
		local v21 = SignalsReact.useSignalState(localUserIdStore.getCurrentUserId)

		React.useLayoutEffect(function()
			if target ~= nil and (tonumber(v21) or 0) > 0 then
				local v22 = prepareBuildModelSelectionTarget(target)

				if v22 ~= target then
					navigation.setParams({ target = v22 })
				end
			end
		end, { v21, target, navigation })
		local modelSelectionDraftId = if target ~= nil then target.modelSelectionDraftId else nil
		React.useEffect(function()
			return function()
				if modelSelectionDraftId ~= nil then
					GetBuildModelSelectionStore(false).discardDraft(modelSelectionDraftId)
				end
			end
		end, { modelSelectionDraftId })
	end

	local v21 = React.useCallback(function()
		if FFlagBuildWithGroups and target ~= nil and target.isNewGameTarget == true and target.universeId ~= nil then
			require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetMyCreationsFilterStore")().setFilter({ games = "MyGames" })

			if FFlagBuildExperiencePreviewsTab then
				v6().setTab("Games")
			end
		end

		navigation.goBack()
	end, { navigation, target })

	local ref = if FFlagBuildPublishSheetReturnOnBack then React.useRef(nil) else nil
	local v22 = React.useCallback(function()
		setState2(false)

		if FFlagBuildPublishSheetReturnOnBack then
			local current = ref.current
			ref.current = nil

			if current ~= nil then
				current()
			end
		end
	end, {})

	local v23 = React.useCallback(function(p3, current)
		if FFlagBuildPublishNavigationSheet and p3 == "publish" then
			if FFlagBuildPublishSheetReturnOnBack then
				ref.current = current
			end

			setState2(true)
		else
			local v24 = BuildOverflowMenuScreens.SCREEN_BY_PAGE[p3]

			if v24 == nil then
				return
			end

			navigation.navigate(v24, { target = target })
		end
	end, { navigation, target })

	local v24 = React.useCallback(function()
		setState(true)
	end, {})
	local v25 = React.useCallback(function()
		setState(false)
	end, {})

	local v26 = React.useCallback(function()
		navigation.navigate(BuildOverflowMenuScreens.Screens.BuildPlaytestInviteManagement, {
			target = target
		})
	end, { navigation, target })
	local v27

	if fFlagBuildExperienceLibrary then
		v27 = React.useCallback(function(p3)
			local placeId = if target ~= nil then target.placeId else nil

			if placeId ~= nil then
				openLibrary(placeId, p3)
			end
		end, { target })
	end

	local v28 = React.useCallback(function()
		setState(false)

		if FFlagBuildExperiencePrivateInvites then
			v26()
		end
	end, { v26 })
	local v29 = React.useCallback(function()
		navigation.navigate(v14.BuildAgents, { target = target })
	end, { navigation, target })
	local v30 = React.useCallback(function(value)
		navigation.navigate(v14.BuildCreatorCredit, {
			target = target,
			entryContext = FFlagBuildExperienceAdsAndRobuxTelemetry and (value or "overflow_menu") or nil
		})
	end, { navigation, target })

	local v31 = React.useCallback(function(p3, p4)
		navigation.navigate(p3, { target = p4 })
	end, { navigation })
	local v32

	if FFlagEnableBuildAdPromotion then
		v32 = React.useCallback(function()
			navigation.navigate(v14.BuildGetUsers, { target = target })
		end, { navigation, target })
	end

	local v33 = React.useCallback(function(p3)
		navigation.setParams({ target = p3 })

		v17.bumpRefreshTick()
	end, { navigation, v17 })
	local v34

	if target ~= nil then
		v34 = React.createElement(BuildChatPage, {
			target = target,
			onOpenLibrary = v27,
			initialPrompt = v16,
			onClose = v21,
			onOpenAgentsPage = v29,
			onOpenCreatorCreditPage = v30,
			onOpenGetUsersPage = v32,
			onOpenConfigurationPage = v23,
			onOpenInvitePicker = v24,
			onOpenInviteManagement = v26,
			onNavigateToResolvedTarget = v33,
			isFocused = if v11 then v19 else nil,
			isFocusedForCardTelemetry = if FFlagBuildExperienceAdsAndRobuxTelemetry then v19 else nil
		})
	end

	local universeId = if target ~= nil then target.universeId else nil

	local createElement = React.createElement
	local fragment = React.Fragment
	local v36 = {
		Page = React.createElement(fullscreenPageWithSafeArea, {
			BackgroundColor3 = v18.tokens.Color.Surface.Surface_0.Color3,
			BackgroundTransparency = v18.tokens.Color.Surface.Surface_0.Transparency,
			includeBottomBar = v18.shouldIncludeBottomBar and not v20,
			includeStatusBar = true
		}, { Page = v34 }),
		Picker = 0,
		PublishSheet = 0
	}

	local v37 = if state and universeId ~= nil then React.createElement(PrivateInvitesPickerHost, {
		universeId = universeId,
		onClose = v25,
		onInvitesSent = v28
	}) else nil
	v36.Picker = v37
	local v38

	if FFlagBuildPublishNavigationSheet and target ~= nil and target.universeId ~= nil then
		v38 = React.createElement(v13, {
			isOpen = state2,
			target = target,
			onClose = v22,
			navigateToSubPage = v31,
			isCovered = if FFlagBuildPublishSheetReturnOnBack then not v19 else nil
		})
	end

	v36.PublishSheet = v38
	return createElement(fragment, nil, v36)
end

local function BuildInspirationSeeMoreScreen(p2)
	local navigation = p2.navigation
	local v16 = useBuildPageLayout()
	local v17 = useOpenBuildChat(navigation)
	local v18 = React.useCallback(function()
		navigation.goBack()
	end, { navigation })

	return React.createElement(
		fullscreenPageWithSafeArea,
		{
			BackgroundColor3 = v16.tokens.Color.Surface.Surface_0.Color3,
			BackgroundTransparency = v16.tokens.Color.Surface.Surface_0.Transparency,
			includeBottomBar = v16.shouldIncludeBottomBar,
			includeStatusBar = true
		},
		{
			Page = React.createElement(v9, {
				sort = navigation.getParam("sort"),
				onClose = v18,
				onOpenChat = v17
			})
		}
	)
end

local function BuildAgentsScreen(p2)
	local navigation = p2.navigation
	local v16 = useBuildPageLayout()
	local v17 = useLiveSubagentTaskState(navigation)
	local agents = useLocalization({ agents = LocalizationStrings.SUBAGENT_STATUS_AGENTS }).agents

	local v18 = React.useCallback(function()
		navigation.goBack()
	end, { navigation })
	local v19 = React.useCallback(function(p3)
		navigation.navigate(v14.BuildAgentDetails, {
			target = BuildNavigationParams.getTarget(navigation),
			subagentTaskGroupName = p3.name
		})
	end, { navigation })

	local element = React.createElement(SubagentStatus.AgentsList, {
		groups = v17 == nil and {} or v17.groups,
		onAgentActivated = v19,
		testId = "BuildPage.AgentsList"
	})

	return React.createElement(
		fullscreenPageWithSafeArea,
		{
			BackgroundColor3 = v16.tokens.Color.Surface.Surface_0.Color3,
			BackgroundTransparency = v16.tokens.Color.Surface.Surface_0.Transparency,
			includeBottomBar = v16.shouldIncludeBottomBar,
			includeStatusBar = true
		},
		{
			Page = React.createElement(OverflowMenuPageShell, {
				title = agents,
				onClose = v18,
				content = element,
				scrollPerformanceIntervalName = "LuaApp_Build_Agents_Scroll",
				testId = "BuildPage.AgentsPage"
			})
		}
	)
end

local function BuildAgentDetailsScreen(p2)
	local navigation = p2.navigation
	local v16 = useBuildPageLayout()
	local v17 = useLiveSubagentTaskState(navigation)
	local subagentTaskGroupName = BuildNavigationParams.getSubagentTaskGroupName(navigation)
	local v18

	if not (v17 == nil or subagentTaskGroupName == nil) then
		for k, group in v17.groups do
			if group.name == subagentTaskGroupName then
				v18 = group
				break
			end
		end
	end

	local agents = useLocalization({ agents = LocalizationStrings.SUBAGENT_STATUS_AGENTS }).agents

	local v19 = React.useCallback(function()
		navigation.goBack()
	end, { navigation })
	local v20

	if v18 == nil then
		v20 = React.createElement(view, { tag = "size-full" })
	else
		v20 = React.createElement(SubagentStatus.AgentDetailsList, {
			group = v18,
			testId = "BuildPage.AgentDetailsList"
		})
	end

	return React.createElement(
		fullscreenPageWithSafeArea,
		{
			BackgroundColor3 = v16.tokens.Color.Surface.Surface_0.Color3,
			BackgroundTransparency = v16.tokens.Color.Surface.Surface_0.Transparency,
			includeBottomBar = v16.shouldIncludeBottomBar,
			includeStatusBar = true
		},
		{
			Page = React.createElement(OverflowMenuPageShell, {
				title = subagentTaskGroupName or agents,
				onClose = v19,
				content = v20,
				scrollPerformanceIntervalName = "LuaApp_Build_AgentDetails_Scroll",
				testId = "BuildPage.AgentDetailsPage"
			})
		}
	)
end

local function BuildCreatorCreditScreen(p2)
	local navigation = p2.navigation

	if FFlagBuildExperiencePageImpressions then
		local target = BuildNavigationParams.getTarget(navigation)

		local v19 = if FFlagBuildExperienceAdsAndRobuxTelemetry then getCreatorCreditUsageImpressionParameters(BuildNavigationParams.getUsageEntryContext(navigation)) else nil
		useBuildPageImpression("creator-credit-ai-usage", target, nil, v19)
	end

	local v16 = useBuildPageLayout()
	local pageTitle = useLocalization({ pageTitle = LocalizationStrings.CREATOR_CREDIT_PAGE_TITLE }).pageTitle

	local v17 = React.useCallback(function()
		navigation.goBack()
	end, { navigation })

	local element = React.createElement(CreatorCreditPageContainer, nil)

	return React.createElement(
		fullscreenPageWithSafeArea,
		{
			BackgroundColor3 = v16.tokens.Color.Surface.Surface_0.Color3,
			BackgroundTransparency = v16.tokens.Color.Surface.Surface_0.Transparency,
			includeBottomBar = v16.shouldIncludeBottomBar,
			includeStatusBar = true
		},
		{
			Page = React.createElement(OverflowMenuPageShell, {
				title = pageTitle,
				onClose = v17,
				content = element,
				headerTrailing = React.createElement(CreatorCreditBalanceChipContainer),
				scrollPerformanceIntervalName = "LuaApp_Build_CreatorCredit_Scroll",
				testId = "BuildPage.CreatorCreditPage"
			})
		}
	)
end

local function BuildGetUsersScreen(p2)
	local navigation = p2.navigation
	local v16 = useBuildPageLayout()
	local target = BuildNavigationParams.getTarget(navigation)
	local universeId = if target ~= nil then target.universeId else nil

	if FFlagBuildExperiencePageImpressions then
		useBuildPageImpression("get-users", target)
	end

	local pageTitle = useLocalization({ pageTitle = LocalizationStrings.ADS_STATS_PAGE_TITLE }).pageTitle

	local v17 = React.useCallback(function()
		navigation.goBack()
	end, { navigation })

	local v18 = useAdsStatsPageViewModel(universeId)
	local element = React.createElement(AdsStatsView, v18)
	local state, setState = React.useState(nil)

	local v19 = not (v18.isLoading or v18.isFailed or v18.hasCampaigns)
	local v20

	if not (v18.isLoading or v18.isFailed) then
		local createElement = React.createElement

		local v23 = {
			ToastAnchor = React.createElement(view, {
				LayoutOrder = 1,
				ref = setState,
				tag = "size-full-0",
				testId = "BuildPage.GetUsers.ToastAnchor"
			}),
			Actions = 0
		}

		local createElement2 = React.createElement

		local createElement3 = React.createElement
		local v28 = {
			text = v18.createButtonText,
			icon = 0,
			size = 0,
			variant = 0,
			fillBehavior = 0,
			width = 0,
			isLoading = 0,
			onActivated = 0,
			testId = "BuildPage.GetUsers.Create"
		}

		local v29 = if v18.createButtonIsExternal then iconName.ArrowUpRightFromSquare else nil
		v28.icon = v29
		v28.size = inputSize.Large
		v28.variant = buttonVariant.Emphasis
		v28.fillBehavior = fillBehavior.Fill
		v28.width = UDim.new(1, 0)
		v28.isLoading = v18.isPromotionCreatePending
		v28.onActivated = v18.onCreatePrimary
		v23.Actions = createElement2(
			view,
			{
				LayoutOrder = 2,
				tag = "row size-full-0 auto-y padding-y-medium",
				testId = "BuildPage.GetUsers.Actions"
			},
			{ Create = createElement3(button, v28) }
		)
		v20 = createElement(
			view,
			{ tag = "col size-full-0 auto-y", testId = "BuildPage.GetUsers.Footer" },
			v23
		)
	end

	local createElement = React.createElement
	local v22 = {
		BackgroundColor3 = v16.tokens.Color.Surface.Surface_0.Color3,
		BackgroundTransparency = v16.tokens.Color.Surface.Surface_0.Transparency,
		includeBottomBar = v16.shouldIncludeBottomBar,
		includeStatusBar = true
	}

	local v23 = {
		Page = React.createElement(OverflowMenuPageShell, {
			title = pageTitle,
			onClose = v17,
			content = element,
			footer = v20,
			disableScrolling = v19,
			headerTrailing = React.createElement(AdsManagerMenuButton, {
				universeId = universeId,
				testId = "BuildPage.GetUsersPage.AdsManagerMenu"
			}),
			scrollPerformanceIntervalName = "LuaApp_Build_GetUsers_Scroll",
			testId = "BuildPage.GetUsersPage"
		}),
		SuccessToast = 0
	}

	local v24 = if v18.showCreateSuccessToast and state ~= nil then React.createElement(overlayProvider, {
		gui = state
	}, {
		Toast = React.createElement(AdCampaignCreatedToast, {
			onClose = v18.onDismissCreateSuccessToast,
			testId = "BuildPage.GetUsers.SuccessToast",
			title = v18.createSuccessToastText
		})
	}) else nil
	v23.SuccessToast = v24
	return createElement(fullscreenPageWithSafeArea, v22, v23)
end

local buildHome = v14.BuildHome

if not FFlagBuildComingSoon then
	BuildHomeOrComingSoonScreen = BuildHomeScreen
end

local v16 = {
	{
		[buildHome] = { screen = BuildHomeOrComingSoonScreen }
	},
	{
		[v14.BuildChat] = { screen = BuildChatScreen }
	},
	{
		[BuildOverflowMenuScreens.Screens.BuildPublish] = { screen = BuildOverflowMenuScreens.BuildPublishScreen }
	},
	{
		[BuildOverflowMenuScreens.Screens.BuildSettings] = { screen = BuildOverflowMenuScreens.BuildSettingsScreen }
	},
	{
		[BuildOverflowMenuScreens.Screens.BuildAudience] = { screen = BuildOverflowMenuScreens.BuildAudienceScreen }
	},
	{
		[BuildOverflowMenuScreens.Screens.BuildPlaytestInviteManagement] = {
			screen = BuildOverflowMenuScreens.BuildPlaytestInviteManagementScreen
		}
	},
	{
		[BuildOverflowMenuScreens.Screens.BuildTitleDescription] = {
			screen = BuildOverflowMenuScreens.BuildTitleDescriptionScreen
		}
	},
	{
		[BuildOverflowMenuScreens.Screens.BuildVersionTitleDescription] = {
			screen = BuildOverflowMenuScreens.BuildVersionTitleDescriptionScreen
		}
	},
	{
		[BuildOverflowMenuScreens.Screens.BuildMediaSelection] = {
			screen = BuildOverflowMenuScreens.BuildMediaSelectionScreen
		}
	},
	{
		[v14.BuildAgents] = { screen = BuildAgentsScreen }
	},
	{
		[v14.BuildAgentDetails] = { screen = BuildAgentDetailsScreen }
	},
	{
		[v14.BuildCreatorCredit] = { screen = BuildCreatorCreditScreen }
	}
}

if FFlagBuildExperienceMonetizationNativeUI then
	local v30 = {
		[BuildOverflowMenuScreens.Screens.BuildMonetization] = { screen = BuildMonetizationScreen }
	}
	table.insert(v16, v30)
end

if fFlagBuildExperienceAnalytics then
	local v30 = {
		[BuildOverflowMenuScreens.Screens.BuildStats] = { screen = BuildOverflowMenuScreens.BuildStatsScreen }
	}
	table.insert(v16, v30)
end

if FFlagEnableBuildAdPromotion then
	local v30 = {
		[v14.BuildGetUsers] = { screen = BuildGetUsersScreen }
	}
	table.insert(v16, v30)
end

if FFlagBuildInspirationTab then
	local v30 = {
		[v14.BuildInspirationSeeMore] = { screen = BuildInspirationSeeMoreScreen }
	}
	table.insert(v16, v30)
end

local v30 = {
	[v14.BuildSearch] = { screen = BuildSearchScreen }
}
table.insert(v16, v30)

local robloxStackNavigator = RoactNavigation.createRobloxStackNavigator(v16, {
	initialRouteName = v14.BuildHome
})

local function BuildPage(p2)
	useTTINavigationTracking("NavigateTo_" .. p2.navigation.state.routeName)

	if FFlagBuildInspirationTab then
		React.useEffect(function()
			v10()
		end, {})
	end

	local param = p2.navigation.getParam("extraProps", {})
	local v31 = useBuildPageEligibility.useBuildPageEligibility(v12)

	if fFlagBuildExperienceHideNavBarOnSubPages then
		useManageBuildNavBarVisibility(p2.navigation, v14.BuildHome)
	end

	if v31.canEnterBuild then
		return React.createElement(robloxStackNavigator, {
			navigation = p2.navigation,
			screenProps = param
		})
	end

	if v31.status == useBuildPageEligibility.Status.Ineligible then
		return React.createElement(BuildEligibilityDialog, {
			variant = useBuildPageEligibility.Status.Ineligible,
			onDismiss = v31.onDialogDismiss
		})
	end

	if v31.status == useBuildPageEligibility.Status.Error then
		return React.createElement(BuildEligibilityDialog, {
			variant = useBuildPageEligibility.Status.Error,
			onDismiss = v31.onDialogDismiss
		})
	end

	if v31.status == useBuildPageEligibility.Status.Refreshing then
		return React.createElement(
			view,
			{
				tag = "col align-x-center align-y-center size-full",
				testId = "BuildPage.EligibilityLoading"
			},
			{
				Spinner = React.createElement(loading, { size = iconSize.Large })
			}
		)
	end

	return React.createElement(view, {
		tag = "size-full",
		testId = "BuildPage.EligibilityPrompting"
	})
end

local extended = React.Component:extend("BuildPageScreen")

function extended.render(p2)
	return React.createElement(BuildPage, p2.props)
end

extended.router = robloxStackNavigator.router

return extended
