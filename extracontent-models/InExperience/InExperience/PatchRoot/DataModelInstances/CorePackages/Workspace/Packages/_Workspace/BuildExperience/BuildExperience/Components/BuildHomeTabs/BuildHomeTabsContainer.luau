local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

require(parent.Foundation)
local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)
local CreatorAgentChat = require(parent.DataHydration.CreatorAgentChat)

local FFlagBuildExperienceFoundationTabs = require(BuildExperience.Flags.FFlagBuildExperienceFoundationTabs)
local FFlagBuildExperienceUnreadService = require(BuildExperience.Flags.FFlagBuildExperienceUnreadService)
local FFlagBuildExperienceHomeTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceHomeTelemetry)
local FFlagBuildInspirationTab = require(BuildExperience.Flags.FFlagBuildInspirationTab)
local FFlagBuildUpdatedSearchUXForGA = require(BuildExperience.Flags.FFlagBuildUpdatedSearchUXForGA)

local BuildHomeTabsView = require(script.Parent.BuildHomeTabsView)
require(BuildExperience.Chat.chatTypes)
local createBuildHomeTabStore = require(BuildExperience.Stores.GetBuildHomeTabStore.createBuildHomeTabStore)
require(BuildExperience.Stores.GetSearchQueryStore.createSearchQueryStore)
local GamesFilter = require(BuildExperience.Stores.GetMyCreationsFilterStore.GamesFilter)
local GetPreviewsFilterStore = require(BuildExperience.Stores.GetPreviewsFilterStore)
local MyCreationsFilterContainer = require(BuildExperience.Components.MyCreationsFilter.MyCreationsFilterContainer)
local PreviewsTabView = require(BuildExperience.Components.PreviewsTab.PreviewsTabView)
local useBuildHomeTabsFillBehavior = require(script.Parent.useBuildHomeTabsFillBehavior)
local useBuildHomeTabsViewModel = require(script.Parent.useBuildHomeTabsViewModel)
local usePreviewResults = require(BuildExperience.Components.PreviewsTab.usePreviewResults)
local usePreviewsTabViewModel = require(BuildExperience.Components.PreviewsTab.usePreviewsTabViewModel)
local BuildInspirationTab

if FFlagBuildInspirationTab then
	BuildInspirationTab = require(BuildExperience.Inspiration.BuildInspirationTab)
else
	BuildInspirationTab = nil
end

local BUILD_HOME_TAB = createBuildHomeTabStore.BUILD_HOME_TAB
local options = { GamesFilter.All, GamesFilter.GroupGames, GamesFilter.SharedGames }
local defaultFilter = { games = GamesFilter.SharedGames }

local function BuildHomeTabsContainer(props)
	local creatorGroupsStore = props.creatorGroupsStore
	local previewsFilterStore = props.previewsFilterStore or GetPreviewsFilterStore()

	local filter = previewsFilterStore.useFilter()
	local unreadSummary, entries, refreshUnread

	if FFlagBuildExperienceUnreadService then
		local unreadStore = props.unreadStore or CreatorAgentChat.getUnreadStore(false)
		local summary = unreadStore.getSummary()
		local category = unreadStore.getCategory("playtest")
		unreadSummary = SignalsReact.useSignalState(summary.data)
		local v = SignalsReact.useSignalState(summary.status)
		local v2 = SignalsReact.useSignalState(category.data)
		local v3 = SignalsReact.useSignalState(category.status)

		if v ~= "Ready" then
			unreadSummary = nil
		end

		if v3 == "Ready" and v2 ~= nil then
			entries = v2.entries
		end

		refreshUnread = React.useCallback(function()
			unreadStore.refreshCategory("playtest")
			unreadStore.refreshSummary()
		end, { unreadStore })
		local isFocused = props.isFocused ~= false
		React.useEffect(function()
			if isFocused then
				unreadStore.refreshCategory("playtest")
			end
		end, { unreadStore, isFocused })
	end

	local v = { tabStore = props.tabStore, searchQueryStore = 0, isFocused = 0, unreadSummary = 0 }
	local searchQueryStore

	if not FFlagBuildUpdatedSearchUXForGA then
		searchQueryStore = props.searchQueryStore
	end

	v.searchQueryStore = searchQueryStore
	local isFocused

	if FFlagBuildExperienceHomeTelemetry then
		isFocused = props.isFocused
	end

	v.isFocused = isFocused
	v.unreadSummary = unreadSummary
	local v2 = useBuildHomeTabsViewModel(v)

	local v3 = {
		searchStore = props.searchStore,
		creatorGroupsStore = creatorGroupsStore,
		filter = filter,
		searchQueryStore = 0,
		isActiveTab = 0,
		isFocused = 0
	}
	local searchQueryStore2

	if FFlagBuildUpdatedSearchUXForGA then
		searchQueryStore2 = props.searchQueryStore
	end

	v3.searchQueryStore = searchQueryStore2
	local isActiveTab

	if FFlagBuildUpdatedSearchUXForGA then
		isActiveTab = v2.activeTab == BUILD_HOME_TAB.Previews
	end

	v3.isActiveTab = isActiveTab

	v3.isFocused = props.isFocused
	local results = usePreviewResults(v3)
	local tabsFillBehavior

	if FFlagBuildExperienceFoundationTabs then
		tabsFillBehavior = useBuildHomeTabsFillBehavior()
	end

	local v4 = usePreviewsTabViewModel({
		results = results,
		unreadEntries = entries,
		refreshUnread = refreshUnread
	})
	local inspirationContent

	if FFlagBuildInspirationTab then
		inspirationContent = React.createElement(BuildInspirationTab, {
			isActive = v2.activeTab == BUILD_HOME_TAB.Inspiration,
			onOpenChat = props.onOpenChat,
			onOpenSeeMore = props.onOpenInspirationSeeMore
		})
	end

	local createElement = React.createElement
	local v5 = {
		LayoutOrder = props.LayoutOrder,
		showTabs = 0,
		activeTab = 0,
		tabs = 0,
		onTabActivated = 0,
		pageOffset = 0,
		tabOrder = 0,
		tabsFillBehavior = 0,
		gamesContent = 0,
		inspirationContent = 0,
		previewsContent = 0
	}
	local showTabs

	if not FFlagBuildUpdatedSearchUXForGA then
		showTabs = v2.showTabs
	end

	v5.showTabs = showTabs
	v5.activeTab = v2.activeTab
	v5.tabs = v2.tabs
	v5.onTabActivated = v2.onTabActivated
	v5.pageOffset = v2.pageOffset
	v5.tabOrder = v2.tabOrder
	v5.tabsFillBehavior = tabsFillBehavior

	v5.gamesContent = props.gamesContent

	v5.inspirationContent = inspirationContent

	v5.previewsContent = React.createElement(PreviewsTabView, {
		rows = v4.rows,
		listStatus = v4.listStatus,
		loadError = v4.loadError,
		isLoadingMore = v4.isLoadingMore,
		failedLoadMore = v4.failedLoadMore,
		refresh = v4.refresh,
		loadMoreIfNeeded = v4.loadMoreIfNeeded,
		retryLoadMore = v4.retryLoadMore,
		emptyText = v4.emptyText,
		filterHeader = React.createElement(MyCreationsFilterContainer, {
			LayoutOrder = 0,
			filterStore = previewsFilterStore,
			creatorGroupsStore = creatorGroupsStore,
			groups = results.previewGroups,
			defaultFilter = defaultFilter,
			options = options,
			testId = "PreviewsFilterView"
		})
	})
	return createElement(BuildHomeTabsView, v5)
end

return BuildHomeTabsContainer
