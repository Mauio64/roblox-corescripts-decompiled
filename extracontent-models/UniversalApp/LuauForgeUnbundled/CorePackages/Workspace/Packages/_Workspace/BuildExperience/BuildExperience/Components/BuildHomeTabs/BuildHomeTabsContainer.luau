require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local FFlagBuildExperienceFoundationTabs = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceFoundationTabs")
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

	local v10 = { tabStore = props.tabStore, searchQueryStore = 0, isFocused = 0 }
	local v11 = if not FFlagBuildUpdatedSearchUXForGA then props.searchQueryStore else nil
	v10.searchQueryStore = v11
	local v12 = if FFlagBuildExperienceHomeTelemetry then props.isFocused else nil
	v10.isFocused = v12
	local v13 = useBuildHomeTabsViewModel(v10)

	local v15 = {
		searchStore = props.searchStore,
		creatorGroupsStore = creatorGroupsStore,
		filter = v8,
		searchQueryStore = 0,
		isActiveTab = 0,
		isFocused = 0
	}

	local v16 = if FFlagBuildUpdatedSearchUXForGA then props.searchQueryStore else nil
	v15.searchQueryStore = v16

	local v17 = if FFlagBuildUpdatedSearchUXForGA then v13.activeTab == BUILD_HOME_TAB.Previews else nil
	v15.isActiveTab = v17

	v15.isFocused = props.isFocused
	local v18 = usePreviewResults(v15)

	local v19 = if FFlagBuildExperienceFoundationTabs then useBuildHomeTabsFillBehavior() else nil

	local v20 = usePreviewsTabViewModel({ results = v18 })
	local v21

	if FFlagBuildInspirationTab then
		v21 = React.createElement(v5, {
			isActive = v13.activeTab == BUILD_HOME_TAB.Inspiration,
			onOpenChat = props.onOpenChat,
			onOpenSeeMore = props.onOpenInspirationSeeMore
		})
	end

	local createElement = React.createElement
	local v23 = {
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

	local v24 = if not FFlagBuildUpdatedSearchUXForGA then v13.showTabs else nil
	v23.showTabs = v24
	v23.activeTab = v13.activeTab
	v23.tabs = v13.tabs
	v23.onTabActivated = v13.onTabActivated
	v23.pageOffset = v13.pageOffset
	v23.tabOrder = v13.tabOrder
	v23.tabsFillBehavior = v19

	v23.gamesContent = props.gamesContent

	v23.inspirationContent = v21

	v23.previewsContent = React.createElement(PreviewsTabView, {
		rows = v20.rows,
		listStatus = v20.listStatus,
		loadError = v20.loadError,
		isLoadingMore = v20.isLoadingMore,
		failedLoadMore = v20.failedLoadMore,
		refresh = v20.refresh,
		loadMoreIfNeeded = v20.loadMoreIfNeeded,
		retryLoadMore = v20.retryLoadMore,
		emptyText = v20.emptyText,
		filterHeader = React.createElement(MyCreationsFilterContainer, {
			LayoutOrder = 0,
			filterStore = previewsFilterStore,
			creatorGroupsStore = creatorGroupsStore,
			groups = v18.previewGroups,
			defaultFilter = v7,
			options = v6,
			testId = "PreviewsFilterView"
		})
	})
	return createElement(BuildHomeTabsView, v23)
end

return BuildHomeTabsContainer
