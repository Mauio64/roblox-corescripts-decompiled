game:GetService("AppLifecycleObserverService")
local Players = game:GetService("Players")

local FFlagBuildExperienceMyCreationsCreateGameButton = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceMyCreationsCreateGameButton")
local FFlagBuildExperienceMyCreationsLongPressMenu = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceMyCreationsLongPressMenu")
local FFlagBuildWithGroups = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildWithGroups")
local FFlagBuildExperienceEventContextTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceEventContextTelemetry")
local FFlagBuildUpdatedSearchUXForGA = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildUpdatedSearchUXForGA")

local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local Localization = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization")
local LuaSocialLibrariesDeps = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/LuaSocialLibrariesDeps")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local useLocalization = Localization.Hooks.useLocalization
local LocalizationStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/LocalizationStrings")

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/DataHydration/CreatorAgentChat")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/DataHydration/UniverseConfiguration")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/DataHydration/UniverseSearch")

local button = Foundation.Button
local list = Foundation.List
local view = Foundation.View
local refreshScrollingFrame = LuaSocialLibrariesDeps.SocialLibraries.config({}).Components.RefreshScrollingFrame

local buttonVariant = Foundation.Enums.ButtonVariant
local iconName = Foundation.Enums.IconName
local inputSize = Foundation.Enums.InputSize
local listItemInputType = Foundation.Enums.ListItemInputType
local v5 = FFlagBuildExperienceMyCreationsLongPressMenu and "MyCreationsTab.NewGameRow" or nil
local BuildEmptyState = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/BuildEmptyState/BuildEmptyState")
local module12 = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/SearchEmptyState/SearchEmptyState")

local chatConstants = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatConstants")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")

local GetMyCreationsFilterStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetMyCreationsFilterStore")
local GetSearchQueryStore = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetSearchQueryStore")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetSearchQueryStore/createSearchQueryStore")
local useScrollPerformanceTracker = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/useScrollPerformanceTracker")
local ExperienceResultsList = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/MyCreationsTab/ExperienceResultsList")
local ExperienceResultsLoadingSkeleton = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/MyCreationsTab/ExperienceResultsLoadingSkeleton")
local MyCreationsFilterContainer = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/MyCreationsFilter/MyCreationsFilterContainer")
local useMyCreationsResults = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/MyCreationsTab/useMyCreationsResults")

local function MyCreationsTab(props)
	local v7 = {
		building = LocalizationStrings.MY_CREATIONS_BUILDING,
		buildWithAI = LocalizationStrings.MY_CREATIONS_BUILD_WITH_AI,
		createNewGame = 0,
		inputNeeded = 0,
		loadError = 0,
		newGame = 0,
		noGames = 0,
		noSearchResults = 0,
		private = 0,
		public = 0,
		publiclyUnavailable = 0,
		ready = 0,
		restricted = 0
	}

	local v8 = if FFlagBuildExperienceMyCreationsCreateGameButton then LocalizationStrings.MY_CREATIONS_CREATE_NEW_GAME else nil
	v7.createNewGame = v8

	v7.inputNeeded = LocalizationStrings.MY_CREATIONS_INPUT_NEEDED
	v7.loadError = LocalizationStrings.MY_CREATIONS_LOAD_ERROR
	v7.newGame = LocalizationStrings.MY_CREATIONS_NEW_GAME
	v7.noGames = LocalizationStrings.MY_CREATIONS_NO_GAMES
	local v9 = if FFlagBuildUpdatedSearchUXForGA then LocalizationStrings.LIBRARY_SEARCH_EMPTY else nil
	v7.noSearchResults = v9
	v7.private = LocalizationStrings.MY_CREATIONS_PRIVATE
	v7.public = LocalizationStrings.MY_CREATIONS_PUBLIC
	v7.publiclyUnavailable = LocalizationStrings.MY_CREATIONS_PUBLICLY_UNAVAILABLE
	v7.ready = LocalizationStrings.MY_CREATIONS_READY
	v7.restricted = LocalizationStrings.MY_CREATIONS_RESTRICTED
	local v10 = useLocalization(v7)

	local buildWithAI = v10.buildWithAI
	local createNewGame = v10.createNewGame
	local loadError = v10.loadError
	local newGame = v10.newGame
	local v11 = v10.noGames
	local searchQueryStore = props.searchQueryStore or GetSearchQueryStore()
	local isFocused = props.isFocused ~= false
	local ref = React.useRef(nil)
	local ref2 = React.useRef(false)
	useScrollPerformanceTracker("LuaApp_Build_Home_Scroll", ref)

	local v12 = if not FFlagBuildUpdatedSearchUXForGA then searchQueryStore.useShowEmptyState() else nil

	local v13 = if FFlagBuildUpdatedSearchUXForGA or FFlagBuildWithGroups or FFlagBuildExperienceMyCreationsCreateGameButton then searchQueryStore.useIsSearchActive() else false

	local v14 = searchQueryStore.useDraftQuery()
	local filterStore = if FFlagBuildWithGroups then props.filterStore or GetMyCreationsFilterStore() else nil

	local v15 = if FFlagBuildWithGroups then filterStore.useFilter() else nil

	local v17 = {
		creatorAgentChatStore = props.creatorAgentChatStore,
		unreadStore = props.unreadStore,
		creatorGroupsStore = props.creatorGroupsStore,
		configurationStore = props.configurationStore,
		searchStore = props.searchStore,
		searchQueryStore = searchQueryStore,
		appLifecycleObserverService = props.appLifecycleObserverService,
		isActiveTab = 0,
		isFocused = 0,
		pollingIntervalSeconds = 0,
		userId = 0,
		filter = 0
	}
	local v18 = if FFlagBuildUpdatedSearchUXForGA then props.isActiveTab else nil
	v17.isActiveTab = v18
	v17.isFocused = isFocused
	v17.pollingIntervalSeconds = props.pollingIntervalSeconds
	v17.userId = props.userId

	if not FFlagBuildUpdatedSearchUXForGA and v13 then
		v15 = nil
	end

	v17.filter = v15
	local v19 = useMyCreationsResults(v17)

	local displayedItems = v19.displayedItems
	local items = v19.items
	local hasPendingSummary = v19.hasPendingSummary
	local listStatus = v19.listStatus
	local hasDisplayedResult = v19.hasDisplayedResult
	local failedLoadMore = v19.failedLoadMore
	local retryLoadMore = v19.retryLoadMore
	local refresh = v19.refresh
	local loadMoreIfNeeded = v19.loadMoreIfNeeded

	local v20 = React.useCallback(function(p2)
		ref2.current = true
		local onOpenChat = props.onOpenChat
		local v21 = {
			experienceName = chatConstants.BUILD_CHAT_PAGE_TITLE,
			isNewGameTarget = true,
			creatorName = 0
		}

		local v22 = if Players.LocalPlayer then Players.LocalPlayer.Name else nil
		v21.creatorName = v22
		onOpenChat(v21, FFlagBuildExperienceEventContextTelemetry and (p2 == "auto_new_game" and "auto_new_game" or "new_game") or nil)
	end, { props.onOpenChat })
	local v21

	if FFlagBuildUpdatedSearchUXForGA and FFlagBuildExperienceEventContextTelemetry then
		v21 = React.useCallback(function(p2)
			props.onOpenChat(p2, v19.query ~= "" and "search_results" or nil)
		end, { props.onOpenChat, v19.query })
	end

	local v22 = v19.hasCompletedFocusedRefresh

	if v22 then
		v22 = v19.sessionListStatus == "Ready" and v19.sessionCount == 0 and v14 == ""
	end

	React.useEffect(function()
		if props.autoOpenNewGame ~= false and isFocused and v22 and not ref2.current then
			v20(FFlagBuildExperienceEventContextTelemetry and "auto_new_game" or nil)
		end
	end, { v22, v20, isFocused, props.autoOpenNewGame })

	local none = if FFlagBuildExperienceMyCreationsLongPressMenu and props.onOpenConfigurationPage ~= nil then listItemInputType.None else nil

	local v23 = React.useCallback(function()
		if v19.isLoadingMore then
			return React.createElement(ExperienceResultsLoadingSkeleton, {
				LayoutOrder = 1,
				index = 1,
				testIdPrefix = "MyCreationsTab"
			})
		end

		return nil
	end, { v19.isLoadingMore })
	local v24

	if not FFlagBuildExperienceMyCreationsCreateGameButton then
		v24 = React.useMemo(function()
			return {
				CreateRow = React.createElement(list.Item, {
					LayoutOrder = 1,
					leading = iconName.PlusLarge,
					title = newGame,
					description = buildWithAI,
					testId = v5,
					onActivated = v20,
					input = none
				})
			}
		end, { buildWithAI, v20, newGame, none })
	end

	local children

	if FFlagBuildUpdatedSearchUXForGA or not v12 then
		if hasDisplayedResult and not hasPendingSummary and #displayedItems == 0 then
			children = { EmptyContent = 0 }
			local createElement = React.createElement

			local v28 = if not (FFlagBuildExperienceMyCreationsCreateGameButton or FFlagBuildUpdatedSearchUXForGA and v13) then React.createElement(list.Root, {
				LayoutOrder = 1,
				hasDivider = false,
				isContained = { isContained = false, hasMargin = false },
				size = inputSize.Large
			}, {
				CreateRow = React.createElement(list.Item, {
					LayoutOrder = 1,
					leading = iconName.PlusLarge,
					title = newGame,
					description = buildWithAI,
					testId = v5,
					onActivated = v20,
					input = none
				})
			}) else nil

			local createElement2 = React.createElement

			local createElement3 = React.createElement

			if FFlagBuildUpdatedSearchUXForGA and v19.query ~= "" then
				v11 = v10.noSearchResults
			elseif not FFlagBuildWithGroups then
				v11 = nil
			end

			children.EmptyContent = createElement(view, { tag = "col size-full" }, {
				CreateList = v28,
				EmptyState = createElement2(
					view,
					{
						LayoutOrder = 2,
						tag = "col align-x-center align-y-center fill size-full-0 padding-large",
						testId = "MyCreationsTab.Empty"
					},
					{
						Content = createElement3(BuildEmptyState, { message = v11 })
					}
				)
			})
		else
			children = { ExperienceList = 0 }
			local createElement = React.createElement
			local v26 = {
				items = items,
				hasDisplayedItems = #displayedItems > 0,
				hasDisplayedResult = hasDisplayedResult,
				hasPendingSummary = hasPendingSummary,
				listStatus = listStatus,
				failedLoadMore = failedLoadMore,
				retryLoadMore = retryLoadMore,
				loadError = loadError,
				onOpenChat = 0,
				onRowOpened = 0,
				onOpenConfigurationPage = 0,
				leadingItems = 0,
				firstResultLayoutOrder = 2,
				testIdPrefix = "MyCreationsTab"
			}

			if not (FFlagBuildUpdatedSearchUXForGA and FFlagBuildExperienceEventContextTelemetry) then
				v21 = props.onOpenChat
			end

			v26.onOpenChat = v21

			v26.onRowOpened = v19.acknowledgeGame
			v26.onOpenConfigurationPage = props.onOpenConfigurationPage
			v26.leadingItems = v24
			children.ExperienceList = createElement(ExperienceResultsList, v26)
		end
	else
		children = {
			SearchEmptyState = React.createElement(module12, {
				testId = "MyCreationsTab.SearchEmptyState"
			})
		}
	end

	local element = React.createElement(
		view,
		{
			tag = "composition-content-body col size-full-0 auto-y",
			testId = "MyCreationsTab.ContentBody"
		},
		children
	)

	local element2 = React.createElement(refreshScrollingFrame, {
		refresh = refresh,
		ref = ref,
		onCanvasPositionChangedCallback = loadMoreIfNeeded,
		onCanvasSizeChangedCallback = loadMoreIfNeeded,
		createFooter = v23,
		usesBuilderIcon = true,
		scrollingElementProps = {
			LayoutOrder = (FFlagBuildExperienceMyCreationsCreateGameButton or FFlagBuildWithGroups) and 1 or props.LayoutOrder,
			ZIndex = 1,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			ScrollBarThickness = 0,
			CanvasSize = UDim2.new(1, 0, 1, 1),
			AutomaticCanvasSize = Enum.AutomaticSize.XY,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			[React.Tag] = "fill"
		}
	}, {
		ContentLayout = React.createElement(view, {
			tag = {
				["composition-layout-detail"] = true,
				["size-full-0 auto-y"] = true
			},
			testId = "MyCreationsTab.ContentLayout"
		}, { ContentBody = element })
	})
	local v28

	if FFlagBuildWithGroups then
		v28 = React.createElement(MyCreationsFilterContainer, {
			LayoutOrder = 0,
			filterStore = filterStore,
			creatorGroupsStore = props.creatorGroupsStore
		})
	end

	if FFlagBuildExperienceMyCreationsCreateGameButton then
		local element3 = React.createElement(
			view,
			{ tag = "composition-content-body col size-full-0 auto-y padding-y-medium" },
			{
				CreateGameButton = React.createElement(button, {
					text = createNewGame,
					onActivated = v20,
					variant = buttonVariant.Emphasis,
					size = inputSize.Medium,
					width = UDim.new(1, 0),
					testId = "MyCreationsTab.CreateGameButton"
				})
			}
		)

		local createElement2 = React.createElement
		local v30 = { LayoutOrder = props.LayoutOrder, tag = "col fill size-full" }

		if not FFlagBuildUpdatedSearchUXForGA and v13 then
			v28 = nil
		end

		local v32 = if not v13 then React.createElement(view, {
			LayoutOrder = 2,
			tag = {
				["composition-layout-detail"] = true,
				["size-full-0 auto-y"] = true
			},
			testId = "MyCreationsTab.CreateGameLayout"
		}, { CreateGameBody = element3 }) else nil
		return createElement2(view, v30, {
			Filter = v28,
			Results = element2,
			CreateGameFooter = v32
		})
	else
		if v28 == nil then
			return element2
		end

		local createElement2 = React.createElement
		local v30 = { LayoutOrder = props.LayoutOrder, tag = "col fill size-full" }

		if not FFlagBuildUpdatedSearchUXForGA and v13 then
			v28 = nil
		end

		return createElement2(view, v30, { Filter = v28, Results = element2 })
	end
end

return MyCreationsTab
