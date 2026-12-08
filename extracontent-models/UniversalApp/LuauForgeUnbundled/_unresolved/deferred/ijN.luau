local CorePackages = game:GetService("CorePackages")
local fFlagUseNavigationSelectors = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUseNavigationSelectors
local selectors = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxAppToastsRodux/NavigationRodux").Selectors
local roactServices = require("@game/CorePackages/Workspace/Packages/RoactServices").RoactServices
local appEventIngestService = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppEventIngestService
local appSessionService = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppSessionService
local roactNetworking = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").RoactNetworking
local Otter = require(CorePackages.Packages.Otter)
local Cryo = require(CorePackages.Packages.Cryo)
local t = require(CorePackages.Packages.t)
local React = require(CorePackages.Packages.React)
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Promise = require(CorePackages.Packages.Promise)
local roactAppPolicy = require("@game/CorePackages/Workspace/Packages/UniversalAppPolicy").RoactAppPolicy
local withLocalization = require("@game/CorePackages/Workspace/Packages/Localization").withLocalization
local useNavigationProps = require("@luauforge/bundled/dPr").useNavigationProps
local UIBlox = require(CorePackages.Packages.UIBlox)
local withStyle = UIBlox.Style.withStyle
local withGridConfig_DEPRECATED = UIBlox.Core.Layout.Grid.withGridConfig_DEPRECATED
local emptyState = UIBlox.App.Indicator.EmptyState
local RobloxAppEnums = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums")
local layoutConfig = RobloxAppEnums.LayoutConfig
local appPage = RobloxAppEnums.AppPage
local searchTypes = RobloxAppEnums.SearchTypes
local module2 = require("@luauforge/bundled/euh")
local reportPromiseLoadingTimeWrapper = module2.Analytics.Timing.reportPromiseLoadingTimeWrapper
local createDiagMetricString = module2.Analytics.Formatters.createDiagMetricString
local diag = module2.Analytics.DefaultAnalyticsService.Diag
local eventStream = module2.Analytics.DefaultAnalyticsService.EventStream
local enums = module2.Analytics.Enums
local contexts = enums.Contexts
local eventTypes = enums.EventTypes
local LuaSocialLibrariesDeps = require(CorePackages.Packages.LuaSocialLibrariesDeps)
local getDeepValue = LuaSocialLibrariesDeps.SocialLibraries.config({}).Dictionary.getDeepValue
local useNavigationFocus = require("@game/CorePackages/Workspace/Packages/Navigation").useNavigationFocus
local searchSourceEvent = require("@luauforge/bundled/cIA").SearchSourceEvent
local appUserLayers = require("@luauforge/bundled/ehn").AppUserLayers
local RoactAppExperiment = require(CorePackages.Packages.RoactAppExperiment)
local useUserExperiment = RoactAppExperiment.useUserExperiment
local memoize = require("@game/CorePackages/Workspace/Packages/AppCommonLib").memoize
local module3 = require("@luauforge/bundled/eza")
local module4 = require("@luauforge/bundled/dZW")
local visibilityControl = module4.VisibilityControl
local ReactFocusNavigation = require(CorePackages.Packages.ReactFocusNavigation)

local modules = require("@luauforge/bundled/dDf").Modules
local searchRetrievalStatus = modules.LuaApp.Enum.SearchRetrievalStatus
local context = modules.LuaApp.Components.Search.SearchTypeSelection.Context
local omniSearchSessionUtil = modules.LuaApp.Analytics.Sessions.OmniSearchSessionUtil

local module5 = require("@luauforge/deferred/ijO")
local module6 = require("@luauforge/bundled/fMK")
local module7 = require("@luauforge/deferred/ijP")
local module8 = require("@luauforge/deferred/ijR")
local useSheetNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/FoundationFork/Sheet/useSheetNavigation")
local Foundation = require(CorePackages.Packages.Foundation)
local module10 = require("@luauforge/deferred/ijV")

local v5 = if module10 then require("@luauforge/bundled/hiI") else nil

local module11 = require("@luauforge/deferred/ijW")
local module12 = require("@luauforge/deferred/ijX")

local v6 = if module11 then require("@luauforge/deferred/ijY") else nil

local module13 = require("@luauforge/deferred/ijZ")
local module14 = require("@luauforge/deferred/eyO")
local module15 = require("@luauforge/bundled/hBj")
local module16 = require("@luauforge/deferred/ikl")
local module17 = require("@luauforge/bundled/eze")
local module18 = require("@luauforge/bundled/fOC")
local ReceivedUserInviteStatus = require("@game/CoreGui/RobloxGui/Modules/InGameMenu/Actions/ReceivedUserInviteStatus")
local module20 = require("@luauforge/bundled/fNb")
local searchUuid = require("@luauforge/bundled/eiX").SearchUuid
local module21 = require("@luauforge/bundled/fMN")
local module22 = require("@luauforge/deferred/iko")
local module23 = require("@luauforge/deferred/eyQ")

local fFlagSearchTopResultsTabEnabledForAll = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagSearchTopResultsTabEnabledForAll
local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local fFlagSignalsNavP3dRouteGated = SharedFlags.FFlagSignalsNavP3dRouteGated
local fFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local fFlagLuaAppSearchPeopleUnifiedSchemaFields = SharedFlags.FFlagLuaAppSearchPeopleUnifiedSchemaFields
local fFlagSduiOpenSearchResultsTabAction = SharedFlags.FFlagSduiOpenSearchResultsTabAction
local fFlagLuaAppSduiSearchResultsVideoPreview = SharedFlags.FFlagLuaAppSduiSearchResultsVideoPreview
local searchPageTabSwitchBridge

if fFlagSduiOpenSearchResultsTabAction then
	searchPageTabSwitchBridge = require("@luauforge/bundled/dNT").SearchPageTabSwitchBridge
else
	searchPageTabSwitchBridge = nil
end

local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState
local getLegacyNavigationStore

if fFlagSignalsNavP3dRouteGated then
	getLegacyNavigationStore = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxAppToastsRodux/NavigationRodux").GetLegacyNavigationStore
else
	getLegacyNavigationStore = nil
end

local v7 = { frequency = 3, dampeningRatio = 0 }

local v8 = {
	[searchTypes.Games] = module13,
	[searchTypes.Players] = module14,
	[searchTypes.Catalog] = module15,
	[searchTypes.TopResults] = module16,
	[searchTypes.Auto] = UIBlox.App.Container.LoadingStatePage
}
local set

if fFlagAppIaScrollAway then
	set = {}
	set[searchTypes.Games] = true
	set[searchTypes.Players] = true
	set[searchTypes.TopResults] = true
else
	set = nil
end

local function fireAutoSearchLoadingTimeEvent(p2, p3, p4)
	local v9 = p3.status == searchRetrievalStatus.Failed and "omniSearch"
		or getDeepValue(p3, "result.responseBody.vertical") ~= module5.User and "gameSearch"
		or contexts.PlayerSearch

	eventStream:sendEventDeferred(v9, eventTypes.LoadingTime, {
		isAutoSearchType = true,
		status = p3.status,
		loadingTime = p4
	})

	diag:reportStats(createDiagMetricString(p2, p3) .. "_" .. v9, p4)
end

local extended = Roact.PureComponent:extend("SearchPage")

extended.defaultProps = { searchType = searchTypes.Games }

local strictInterface = t.strictInterface
local v9 = {
	topBarHeight = t.number,
	searchParameters = t.strictInterface({
		searchKeyword = t.string,
		isKeywordSuggestionEnabled = t.boolean
	}),
	searchType = t.string,
	screenSize = t.Vector2,
	currentPage = t.table,
	currentRoute = t.table,
	autoTabSearchStatus = t.string,
	openWebview = t.callback,
	setSearchType = t.callback,
	setSearchParameters = t.callback,
	dispatchOmniSearchAutoFirstPage = t.callback,
	eventIngest = t.any,
	sessionService = t.any,
	networking = t.any,
	useCreationCenterTitle = t.boolean,
	gridConfig = t.table,
	searchTypeSelectorHeight = 0,
	searchTypeSelectorMargin = 0,
	searchUuid = 0,
	omniSearchUuid = 0,
	isFocused = 0,
	isTopPageEnabled = 0,
	defaultFocusRef = 0,
	containerRef = 0,
	navigation = 0
}
local v10 = if module10 then t.optional(t.number) else nil
v9.searchTypeSelectorHeight = v10
local v11 = if module10 then t.number else nil
v9.searchTypeSelectorMargin = v11
v9.searchUuid = t.optional(t.string)
v9.omniSearchUuid = t.optional(t.string)
v9.isFocused = t.boolean
v9.isTopPageEnabled = t.optional(t.boolean)
v9.defaultFocusRef = t.optional(t.callback)
v9.containerRef = t.optional(t.union(t.table, t.callback))

v9.navigation = t.any
extended.validateProps = strictInterface(v9)

function extended:init()
	self.isMounted = false
	self.searchTypeSelectorFrameRef = Roact.createRef()
	function self.searchTypeSelectorContainerRef(current)
		self.searchTypeSelectorFrameRef.current = current

		if self.props.defaultFocusRef then
			self.props.defaultFocusRef(current)
		end
	end
	self.searchPageRef = Roact.createRef()

	if module10 then
		function self.getSelectorFrameSize()
			return self.props.searchTypeSelectorHeight or 43
		end
	end

	self.searchComponents = {}
	local searchType = self.props.searchType
	self.searchInfoMap = {}
	self.searchInfoMap[searchType] = {
		searchUuid = self.props.searchUuid,
		searchParameters = self.props.searchParameters
	}

	self.currentSearchType = searchType

	self.state = {
		currentSearchType = searchType,
		isRoutedFromAutoSearch = searchType == searchTypes.Auto
	}

	function self.useSearchTypeSelector()
		return module3.isSearchTypeInOmniSearch(self.state.currentSearchType)
	end

	function self.updateSearchType(currentSearchType, p2)
		if self.state.currentSearchType == currentSearchType then
			return
		end

		if not self.props.searchParameters then
			assert(false, "self.props.searchParameters should not be nil")
			return
		end

		local searchKeyword = self.props.searchParameters.searchKeyword
		local v12

		if self.searchInfoMap[currentSearchType] then
			v12 = self.searchInfoMap[currentSearchType].searchUuid
		else
			if
				self.state.currentSearchType == searchTypes.Auto
				and self.searchInfoMap[searchTypes.Auto]
				and self.searchInfoMap[searchTypes.Auto].searchUuid
			then
				v12 = self.searchInfoMap[searchTypes.Auto].searchUuid
			else
				v12 = searchUuid()
			end

			if
				self.state.currentSearchType ~= searchTypes.Auto
				and currentSearchType ~= searchTypes.Auto
			then
				self:setState({ isRoutedFromAutoSearch = false })
			end

			local v13 = {
				searchKeyword = searchKeyword,
				isKeywordSuggestionEnabled = true
			}

			self.searchInfoMap[currentSearchType] = {
				searchUuid = v12,
				searchParameters = v13
			}

			self.props.setSearchParameters(v12, v13)
			self.props.setSearchType(v12, currentSearchType)
		end

		omniSearchSessionUtil.updateSearchType(self.props.sessionService, currentSearchType, v12, p2)

		local v13 = self.state.currentSearchType == searchTypes.Auto

		if self.currentSearchType ~= currentSearchType then
			local currentRoute = self.props.currentRoute

			local v14 = if v13 then currentRoute[#currentRoute - 1].name else self.props.currentPage.name
			module21(self.props.eventIngest, currentSearchType, "search", searchKeyword, v13, v14)
		end

		self:setState({ currentSearchType = currentSearchType })

		self.currentSearchType = currentSearchType

		if not (fFlagAppIaScrollAway and module4.getScrollAwayEnabled()) then
			self.setTabBarVisible()
		end
	end

	function self.onPageChange(p2)
		local currentPage = self.props.currentPage

		if
			not currentPage
			or not currentPage.name
			or currentPage.name ~= appPage.SearchPage
			or not self.props.isFocused
		then
			return
		end

		local sessionService = self.props.sessionService
		local omniSearchInfo = currentPage.extraProps and currentPage.extraProps.omniSearchInfo

		if omniSearchInfo then
			assert(omniSearchInfo.omniSearchUuid ~= nil)
			assert(omniSearchInfo.searchKeyword ~= nil)

			local omniSearchUuid = omniSearchInfo.omniSearchUuid
			local searchKeyword = omniSearchInfo.searchKeyword

			if
				p2
				and p2.extraProps
				and p2.extraProps.omniSearchInfo
				and omniSearchUuid == p2.extraProps.omniSearchInfo.omniSearchUuid
			then
				return
			end

			local searchInfo = self.searchInfoMap[self.state.currentSearchType]

			local v12 = if searchInfo then searchInfo.searchUuid else nil

			omniSearchSessionUtil.create(
				sessionService,
				omniSearchUuid,
				searchKeyword,
				self.state.currentSearchType,
				v12,
				searchSourceEvent.NavBack
			)
		end
	end

	function self.onTopResultsSelected(p2)
		if not self.isMounted then
			return
		end

		self.updateSearchType(searchTypes.TopResults, p2)
	end

	function self.onGamesSelected(p2)
		if not self.isMounted then
			return
		end

		self.updateSearchType(searchTypes.Games, p2)
	end

	function self.onPlayersSelected(p2)
		if not self.isMounted then
			return
		end

		self.updateSearchType(searchTypes.Players, p2)
	end

	if not (fFlagAppIaScrollAway and module4.getScrollAwayEnabled()) then
		self.selectorVisible = true
		function self.onScrollDirectionChanged(p2)
			local v12 = p2 == module17.Backward

			if v12 ~= self.selectorVisible then
				self.selectorVisible = v12

				if module10 then
					self:updateSelectorMotor()
				else
					self.motor:setGoal({
						searchTypeSelectorFramePosition = Otter.spring(self.getSelectorFramePosition(v12), v7),
						searchPagePosition = Otter.spring(self.getSearchPagePosition(v12), v7),
						searchPageSizeOffset = Otter.spring(self.getSearchPageSizeOffset(v12), v7)
					})
				end
			end
		end

		function self.setTabBarVisible()
			if not self.selectorVisible then
				self.selectorVisible = true

				if module10 then
					self:updateSelectorMotor()
				else
					self.motor:setGoal({
						searchTypeSelectorFramePosition = Otter.spring(
							self.getSelectorFramePosition(self.selectorVisible),
							v7
						),
						searchPagePosition = Otter.spring(
							self.getSearchPagePosition(self.selectorVisible),
							v7
						),
						searchPageSizeOffset = Otter.spring(
							self.getSearchPageSizeOffset(self.selectorVisible),
							v7
						)
					})
				end
			end
		end

		function self.getSelectorFramePosition(p2)
			local v12 = self.props.gridConfig[layoutConfig.Keys.PaddingVertical]
			local v13 = self.props.topBarHeight - v12

			if not p2 then
				v13 -= not module10 and 43 or self.getSelectorFrameSize()
			end

			return v13
		end

		function self.getSearchPagePosition(p2)
			return self.getSelectorFramePosition(p2) + (not module10 and 43 or self.getSelectorFrameSize()) - (module10 and 0 or 1)
		end

		function self.getSearchPageSizeOffset(p2)
			return -self.getSearchPagePosition(p2)
		end
	end

	function self.checkDispatchInitialOmniSearch()
		if searchType == searchTypes.Auto then
			return reportPromiseLoadingTimeWrapper(self.props.dispatchOmniSearchAutoFirstPage, function()
				return { fetch = "search_auto" }
			end, { fireEvent = fireAutoSearchLoadingTimeEvent })(self.props.networking, self.props.searchParameters.searchKeyword, self.props.searchUuid, self.props.omniSearchUuid)
		end

		return Promise.resolve()
	end

	self.buildSearchTypeSelections = memoize(function(p2, p3, p4, p5, p6)
		local v12 = {}

		if fFlagSearchTopResultsTabEnabledForAll or p6 then
			table.insert(v12, {
				name = searchTypes.TopResults,
				text = p2,
				onActivated = self.onTopResultsSelected
			})
		end

		table.insert(v12, {
			name = searchTypes.Games,
			text = p3,
			onActivated = self.onGamesSelected,
			image = not (fFlagSearchTopResultsTabEnabledForAll or p6) and "LuaApp/icons/GameDetails/play" or nil
		})

		if p5 then
			table.insert(v12, {
				name = searchTypes.Players,
				text = p4,
				onActivated = self.onPlayersSelected,
				image = not (fFlagSearchTopResultsTabEnabledForAll or p6) and "LuaApp/icons/avatar_profile" or nil
			})
		end

		return v12
	end)
end

function extended:renderWithLocalized(data2)
	local v12 = self.props.topBarHeight

	local currentSearchType = self.state.currentSearchType
	local searchUuid2 = self.searchInfoMap[currentSearchType].searchUuid
	local searchParameters = self.searchInfoMap[currentSearchType].searchParameters

	local useCreationCenterTitle = self.props.useCreationCenterTitle
	local flag

	if currentSearchType == searchTypes.Catalog then
		v12 = 0
		flag = false
	else
		flag = true
	end

	local v13 = not module10 and 43 or self.getSelectorFrameSize()
	local v14 = v12

	if self.useSearchTypeSelector() then
		v14 += v13
	end

	local v15

	if fFlagAppIaScrollAway and module4.getScrollAwayEnabled() then
		v15 = 0
	else
		v15 = if self.useSearchTypeSelector() then self.getSearchPagePosition(true) or v14 else v14
	end

	local v16 = nil

	if currentSearchType == searchTypes.Games and useCreationCenterTitle then
		v16 = data2.creationCenter
	elseif currentSearchType == searchTypes.Games then
		v16 = data2.chartsTitle
	end

	return withStyle(function(p2)
		local transparency = p2.Theme.BackgroundDefault.Transparency
		local v17 = currentSearchType == searchTypes.Catalog and 1 or transparency
		local v18

		if fFlagAppIaScrollAway and module4.getScrollAwayEnabled() and set[currentSearchType] then
			v18 = v12

			if self.useSearchTypeSelector() then
				v18 += v13
			end
		end

		local createElement = Roact.createElement
		local v19 = v8[currentSearchType]
		local v20 = {
			searchUuid = searchUuid2,
			omniSearchUuid = self.props.omniSearchUuid,
			searchParameters = searchParameters,
			onScrollDirectionChanged = self.useSearchTypeSelector() and self.onScrollDirectionChanged or nil,
			isRoutedFromAutoSearch = self.state.isRoutedFromAutoSearch,
			canvasTopPadding = v18,
			appPage = 0
		}

		local v21 = if fFlagLuaAppSearchPeopleUnifiedSchemaFields and currentSearchType == searchTypes.Players then appPage.SearchPage else nil
		v20.appPage = v21
		local v22 = createElement(v19, v20)

		if
			currentSearchType == searchTypes.Auto
			and self.props.autoTabSearchStatus == searchRetrievalStatus.Failed
		then
			v22 = Roact.createElement(emptyState, {
				onActivated = self.checkDispatchInitialOmniSearch,
				text = data2.failedMessage
			})
		end

		self.searchComponents[currentSearchType] = v22
		local children = {}

		for k, searchComponent in pairs(self.searchComponents) do
			children[k] = Roact.createElement("Frame", {
				BackgroundTransparency = 1,
				Position = UDim2.new(0, 0, 0, 0),
				Size = UDim2.new(1, 0, 1, 0),
				BorderSizePixel = 0,
				Visible = k == currentSearchType
			}, { SearchComponent = searchComponent })
		end

		local v23 = fFlagAppIaScrollAway and module4.getScrollAwayEnabled() and 0
			or self.useSearchTypeSelector() and self.getSearchPageSizeOffset(true)
			or -v14

		local searchTypeSelections = self.buildSearchTypeSelections(
			data2.topResults,
			data2.games,
			data2.players,
			searchParameters ~= nil,
			self.props.isTopPageEnabled
		)

		local createElement2 = Roact.createElement
		local containerRefsByRef = {
			[Roact.Ref] = self.props.containerRef,
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1
		}

		local v26 = if flag then Roact.createElement(module6.Container, {
			ZIndex = 3,
			searchType = currentSearchType,
			searchParameters = searchParameters,
			titleText = v16,
			leftItem = module6.BackButton,
			rightItems = { module6.SearchButton, module6.BuyRobuxButton, module6.NotificationsButton }
		}) else nil

		local v27 = self.useSearchTypeSelector()

		if v27 then
			local createElement3 = Roact.createElement
			local searchTypeSelectorContainerRefsByRef = {}
			searchTypeSelectorContainerRefsByRef.Size = UDim2.new(1, 0, 0, v13)
			local v29

			if fFlagAppIaScrollAway and module4.getScrollAwayEnabled() then
				v29 = visibilityControl.getHeaderBinding():map(function(p3)
					local v30 = p3 * (v12 + v13) - v13
					return UDim2.fromOffset(0, v30)
				end)
			else
				v29 = UDim2.new(0, 0, 0, self.getSelectorFramePosition(true))
			end

			searchTypeSelectorContainerRefsByRef.Position = v29

			searchTypeSelectorContainerRefsByRef.BackgroundColor3 = p2.Theme.BackgroundDefault.Color
			searchTypeSelectorContainerRefsByRef.BackgroundTransparency = v17
			searchTypeSelectorContainerRefsByRef.BorderSizePixel = 0
			searchTypeSelectorContainerRefsByRef.ZIndex = 2
			searchTypeSelectorContainerRefsByRef[Roact.Ref] = self.searchTypeSelectorContainerRef
			local v30 = {
				Layout = not module10 and Roact.createElement("UIListLayout", {
					SortOrder = Enum.SortOrder.LayoutOrder,
					FillDirection = Enum.FillDirection.Vertical,
					Padding = UDim.new(0, 10)
				}),
				SearchTypeSelector = 0,
				Divider = 0
			}

			local v31 = if module10 then React.createElement(module8, {
				selections = searchTypeSelections,
				activeSelection = currentSearchType,
				leftRightPadding = self.props.searchTypeSelectorMargin
			}) else Roact.createElement(module7, {
				selections = searchTypeSelections,
				activeSelection = currentSearchType,
				size = UDim2.new(1, 0, 0, 32),
				backgroundColor3 = p2.Theme.BackgroundDefault.Color,
				backgroundTransparency = v17,
				layoutOrder = 1,
				leftRightPadding = module3.getPageSideMargin(self.props.screenSize.X),
				newDesignEnabled = self.props.isTopPageEnabled or fFlagSearchTopResultsTabEnabledForAll
			})
			v30.SearchTypeSelector = v31

			v30.Divider = not module10 and Roact.createElement("Frame", {
				Size = UDim2.new(1, 0, 0, 1),
				LayoutOrder = 2,
				BorderSizePixel = 0,
				BackgroundColor3 = p2.Theme.Divider.Color,
				BackgroundTransparency = p2.Theme.Divider.Transparency
			})
			v27 = createElement3("Frame", searchTypeSelectorContainerRefsByRef, v30)
		end

		local createElement3 = React.createElement
		local provider = context.Provider
		local v29 = {
			selections = searchTypeSelections,
			activeSearchType = if fFlagLuaAppSduiSearchResultsVideoPreview then currentSearchType else nil,
			selectorFrameRef = 0
		}

		local v31 = if fFlagLuaAppSduiSearchResultsVideoPreview then self.searchTypeSelectorFrameRef else nil
		v29.selectorFrameRef = v31
		return createElement2("Frame", containerRefsByRef, {
			TopBar = v26,
			SearchTypeSelectorFrame = v27,
			SearchTypeSelectionContextProvider = createElement3(provider, {
				value = v29
			}, {
				SearchPage = Roact.createElement("Frame", {
					BackgroundColor3 = p2.Theme.BackgroundDefault.Color,
					BackgroundTransparency = v17,
					ZIndex = 1,
					Position = UDim2.new(0, 0, 0, v15),
					Size = UDim2.new(1, 0, 1, v23),
					BorderSizePixel = self.useSearchTypeSelector() and 0 or nil,
					[Roact.Ref] = self.useSearchTypeSelector() and self.searchPageRef or nil
				}, children)
			})
		})
	end)
end

function extended:render()
	return withLocalization({
		creationCenter = "CommonUI.Features.Label.CreationCenter",
		games = "CommonUI.Features.Label.Games",
		players = "CommonUI.Features.Label.Players",
		failedMessage = "Feature.EmptyStatePage.Message.NoInternet",
		chartsTitle = "CommonUI.Features.Label.Charts",
		topResults = "Search.GlobalSearch.TopResultsLabel"
	})(function(p2)
		return (self:renderWithLocalized(p2))
	end)
end

function extended:didMount()
	self.isMounted = true

	if fFlagSduiOpenSearchResultsTabAction then
		self.tabSwitchConnection = searchPageTabSwitchBridge.connect(function(p2, p3)
			if not self.isMounted then
				return
			end

			self.updateSearchType(p2, p3)
		end)
	end

	if not self.useSearchTypeSelector() then
		return
	end

	if not (fFlagAppIaScrollAway and module4.getScrollAwayEnabled()) then
		self.motor = Otter.createGroupMotor({
			searchTypeSelectorFramePosition = self.getSelectorFramePosition(true),
			searchPagePosition = self.getSearchPagePosition(true),
			searchPageSizeOffset = self.getSearchPageSizeOffset(true)
		})

		self.motor:onStep(function(data)
			if self.searchTypeSelectorFrameRef.current then
				self.searchTypeSelectorFrameRef.current.Position = UDim2.new(0, 0, 0, data.searchTypeSelectorFramePosition)
			end

			local searchPagePosition = data.searchPagePosition
			local searchPageSizeOffset = data.searchPageSizeOffset
			self.searchPageRef.current.Position = UDim2.new(0, 0, 0, searchPagePosition)
			self.searchPageRef.current.Size = UDim2.new(1, 0, 1, searchPageSizeOffset)
		end)

		self.motor:start()
	end

	self.checkDispatchInitialOmniSearch()
end

function extended:willUnmount()
	self.isMounted = false

	if fFlagSduiOpenSearchResultsTabAction and self.tabSwitchConnection then
		self.tabSwitchConnection:disconnect()
		self.tabSwitchConnection = nil
	end

	if self.motor then
		self.motor:destroy()
	end
end

function extended:updateSelectorMotor()
	local selectorVisible = self.selectorVisible
	self.motor:setGoal({
		searchTypeSelectorFramePosition = Otter.spring(self.getSelectorFramePosition(selectorVisible), v7),
		searchPagePosition = Otter.spring(self.getSearchPagePosition(selectorVisible), v7),
		searchPageSizeOffset = Otter.spring(self.getSearchPageSizeOffset(selectorVisible), v7)
	})
end

function extended:didUpdate(p2, p3)
	if module10 and self.motor and p2.searchTypeSelectorHeight ~= self.props.searchTypeSelectorHeight then
		self:updateSelectorMotor()
	end

	if p2.currentPage ~= self.props.currentPage then
		self.onPageChange(p2.currentPage)
	end

	local currentSearchType = self.state.currentSearchType

	if self.props.searchType ~= currentSearchType and currentSearchType == searchTypes.Auto then
		self.updateSearchType(self.props.searchType, searchSourceEvent.AutoRouting)
	end
end

local function SearchPageWithTabsExposure(p2)
	v6(module12, module3.isSearchTypeInOmniSearch(p2.searchType))

	return Roact.createElement(extended, p2)
end

local v12 = RoactRodux.connect(function(data, p2)
	local v13

	if not fFlagSignalsNavP3dRouteGated then
		if fFlagUseNavigationSelectors then
			v13 = selectors.selectCurrentLegacyRoute(data)
		else
			v13 = data.Navigation.history[#data.Navigation.history]
		end
	end

	local searchesParameter = data.SearchesParameters[p2.searchUuid]
	local v14 = {
		topBarHeight = data.TopBar.topBarHeight,
		searchParameters = searchesParameter,
		searchType = data.SearchesTypes[p2.searchUuid],
		screenSize = data.ScreenSize,
		currentPage = 0,
		currentRoute = 0,
		autoTabSearchStatus = 0
	}
	local v15 = if not fFlagSignalsNavP3dRouteGated then v13[#v13] else nil
	v14.currentPage = v15
	v14.currentRoute = v13
	v14.autoTabSearchStatus = searchesParameter and module23(data, searchesParameter.searchKeyword)
		or searchRetrievalStatus.NotStarted
	return v14
end, function(callback)
	return {
		openWebview = function(p2, p3)
			return callback(module18(p2, p3))
		end,
		setSearchType = function(p2, p3)
			return callback(ReceivedUserInviteStatus(p2, p3))
		end,
		setSearchParameters = function(p2, p3)
			return callback(module20(p2, p3))
		end,
		dispatchOmniSearchAutoFirstPage = function(p2, p3, p4, p5)
			return callback(module22(p2, {
				searchKeyword = p3,
				searchUuid = p4,
				omniSearchUuid = p5
			}))
		end
	}
end)

if not module11 then
	SearchPageWithTabsExposure = extended
end

local v13 = v12(SearchPageWithTabsExposure)

local v14 = roactServices.connect({
	eventIngest = appEventIngestService,
	sessionService = appSessionService,
	networking = roactNetworking
})(v13)

local v15 = roactAppPolicy.connect(function(p2, p3)
	return {
		useCreationCenterTitle = p2.getGamesPageCreationCenterTitle()
	}
end)(v14)

return function(p2)
	local v16 = useNavigationProps(function(p3, p4)
		if p3 then
			return {
				searchUuid = p3,
				omniSearchUuid = p4.omniSearchInfo and p4.omniSearchInfo.omniSearchUuid
			}
		end

		return {}
	end)

	local v17 = if module10 then Foundation.Hooks.useTokens() else nil
	local v18 = if v17 then useSheetNavigation.getHeight(v17) else nil

	local margin = if module10 then v5.useCompositionLayout().margin else nil

	local v19 = useNavigationFocus()
	local v20, v21 = ReactFocusNavigation.useMostRecentOrDefaultFocusBehavior()
	local v22

	if fFlagSearchTopResultsTabEnabledForAll then
		v22 = nil
	else
		v22 = useUserExperiment({ appUserLayers.OmniSearchResultsPageUXExposureLayer }, function(p3)
			return (p3[appUserLayers.OmniSearchResultsPageUXExposureLayer] or {}).isTopPageEnabled
		end, false)
	end

	local v23, v24

	if fFlagSignalsNavP3dRouteGated then
		v23 = useSignalState(getLegacyNavigationStore(false).getCurrentLegacyRoute)
		v24 = v23[#v23]
	else
		v24 = nil
		v23 = nil
	end

	return withGridConfig_DEPRECATED({ [layoutConfig.Keys.PaddingVertical] = 0 }, layoutConfig.Kind)(function(p3)
		return Roact.createElement(v15, Cryo.Dictionary.join(p2, {
			gridConfig = p3,
			searchTypeSelectorHeight = v18,
			searchTypeSelectorMargin = margin,
			isFocused = v19,
			isTopPageEnabled = fFlagSearchTopResultsTabEnabledForAll or v22,
			defaultFocusRef = v20,
			containerRef = v21,
			currentPage = if fFlagSignalsNavP3dRouteGated then v24 else nil,
			currentRoute = if fFlagSignalsNavP3dRouteGated then v23 else nil
		}, v16))
	end)
end
