require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SignalsReact")
local CreatorAgentChat = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/DataHydration/CreatorAgentChat")

local FFlagBuildExperienceFoundationTabs = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceFoundationTabs")
local FFlagBuildExperienceUnreadService = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceUnreadService")
local FFlagBuildExperienceHomeTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceHomeTelemetry")
local FFlagBuildInspirationTab = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildInspirationTab")
local FFlagBuildUpdatedSearchUXForGA = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildUpdatedSearchUXForGA")

local BuildHomeTabsView = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/BuildHomeTabs/BuildHomeTabsView")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local createBuildHomeTabStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetBuildHomeTabStore/createBuildHomeTabStore")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetSearchQueryStore/createSearchQueryStore")
local GamesFilter = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetMyCreationsFilterStore/GamesFilter")
local GetPreviewsFilterStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetPreviewsFilterStore")
local MyCreationsFilterContainer = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/MyCreationsFilter/MyCreationsFilterContainer")
local PreviewsTabView = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/PreviewsTab/PreviewsTabView")
local useBuildHomeTabsFillBehavior = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/BuildHomeTabs/useBuildHomeTabsFillBehavior")
local useBuildHomeTabsViewModel = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/BuildHomeTabs/useBuildHomeTabsViewModel")
local usePreviewResults = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/PreviewsTab/usePreviewResults")
local usePreviewsTabViewModel = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/PreviewsTab/usePreviewsTabViewModel")

local v5 = if FFlagBuildInspirationTab then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/BuildInspirationTab") else nil

local BUILD_HOME_TAB = createBuildHomeTabStore.BUILD_HOME_TAB
local v6 = { GamesFilter.All, GamesFilter.GroupGames, GamesFilter.SharedGames }
local v7 = { games = GamesFilter.SharedGames }

local function BuildHomeTabsContainer(props)
	local creatorGroupsStore = props.creatorGroupsStore
	local previewsFilterStore = props.previewsFilterStore or GetPreviewsFilterStore()

	local v8 = previewsFilterStore.useFilter()
	local v9, entries, v10

	if FFlagBuildExperienceUnreadService then
		local unreadStore = props.unreadStore or CreatorAgentChat.getUnreadStore(false)
		local summary = unreadStore.getSummary()
		local category = unreadStore.getCategory("playtest")
		v9 = SignalsReact.useSignalState(summary.data)
		local v11 = SignalsReact.useSignalState(summary.status)
		local v12 = SignalsReact.useSignalState(category.data)
		local v13 = SignalsReact.useSignalState(category.status)

		if v11 ~= "Ready" then
			v9 = nil
		end

		if v13 == "Ready" and v12 ~= nil then
			entries = v12.entries
		end

		v10 = React.useCallback(function()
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

	local v12 = {
		tabStore = props.tabStore,
		searchQueryStore = 0,
		isFocused = 0,
		unreadSummary = 0
	}
	local v13 = if not FFlagBuildUpdatedSearchUXForGA then props.searchQueryStore else nil
	v12.searchQueryStore = v13
	local v14 = if FFlagBuildExperienceHomeTelemetry then props.isFocused else nil
	v12.isFocused = v14
	v12.unreadSummary = v9
	local v15 = useBuildHomeTabsViewModel(v12)

	local v17 = {
		searchStore = props.searchStore,
		creatorGroupsStore = creatorGroupsStore,
		filter = v8,
		searchQueryStore = 0,
		isActiveTab = 0,
		isFocused = 0
	}

	local v18 = if FFlagBuildUpdatedSearchUXForGA then props.searchQueryStore else nil
	v17.searchQueryStore = v18

	local v19 = if FFlagBuildUpdatedSearchUXForGA then v15.activeTab == BUILD_HOME_TAB.Previews else nil
	v17.isActiveTab = v19

	v17.isFocused = props.isFocused
	local v20 = usePreviewResults(v17)

	local v21 = if FFlagBuildExperienceFoundationTabs then useBuildHomeTabsFillBehavior() else nil

	local v22 = usePreviewsTabViewModel({ results = v20, unreadEntries = entries, refreshUnread = v10 })
	local v23

	if FFlagBuildInspirationTab then
		v23 = React.createElement(v5, {
			isActive = v15.activeTab == BUILD_HOME_TAB.Inspiration,
			onOpenChat = props.onOpenChat,
			onOpenSeeMore = props.onOpenInspirationSeeMore
		})
	end

	local createElement = React.createElement
	local v25 = {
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

	local v26 = if not FFlagBuildUpdatedSearchUXForGA then v15.showTabs else nil
	v25.showTabs = v26
	v25.activeTab = v15.activeTab
	v25.tabs = v15.tabs
	v25.onTabActivated = v15.onTabActivated
	v25.pageOffset = v15.pageOffset
	v25.tabOrder = v15.tabOrder
	v25.tabsFillBehavior = v21

	v25.gamesContent = props.gamesContent

	v25.inspirationContent = v23

	v25.previewsContent = React.createElement(PreviewsTabView, {
		rows = v22.rows,
		listStatus = v22.listStatus,
		loadError = v22.loadError,
		isLoadingMore = v22.isLoadingMore,
		failedLoadMore = v22.failedLoadMore,
		refresh = v22.refresh,
		loadMoreIfNeeded = v22.loadMoreIfNeeded,
		retryLoadMore = v22.retryLoadMore,
		emptyText = v22.emptyText,
		filterHeader = React.createElement(MyCreationsFilterContainer, {
			LayoutOrder = 0,
			filterStore = previewsFilterStore,
			creatorGroupsStore = creatorGroupsStore,
			groups = v20.previewGroups,
			defaultFilter = v7,
			options = v6,
			testId = "PreviewsFilterView"
		})
	})
	return createElement(BuildHomeTabsView, v25)
end

return BuildHomeTabsContainer
