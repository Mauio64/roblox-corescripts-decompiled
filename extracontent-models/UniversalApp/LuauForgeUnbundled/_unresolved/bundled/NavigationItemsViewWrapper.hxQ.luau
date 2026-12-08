local CorePackages = game:GetService("CorePackages")

local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local roactServices = require("@game/CorePackages/Workspace/Packages/RoactServices").RoactServices
local module = require("@luauforge/bundled/eyY")
local UIBlox = require(CorePackages.Packages.UIBlox)
local t = require(CorePackages.Packages.t)
local RoactGamepad = require(CorePackages.Packages.RoactGamepad)
local focusable = RoactGamepad.Focusable
local module2 = require("@luauforge/bundled/ehr")
local module3 = require("@luauforge/bundled/hiG")
local module4 = require("@luauforge/bundled/enb")
local RobloxAppEnums = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums")
local module6 = require("@luauforge/bundled/hcj")
local withStyle = UIBlox.Style.withStyle
require("@luauforge/bundled/eaM")

local AvatarExperienceCommon = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")
local AvatarExperienceNavigation = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation")
local avatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local avatarRoute = AvatarExperienceNavigation.AvatarRoute.AvatarRoute
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local AvatarExperienceCatalog = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCatalog")
local module11 = require("@luauforge/bundled/hqv")
local module12 = require("@luauforge/bundled/eho")
local AvatarExperienceAnalytics = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics")
local sendAXCounterV2 = AvatarExperienceAnalytics.sendAXCounterV2
local flushDeferredWidgetLoaded = AvatarExperienceAnalytics.flushDeferredWidgetLoaded

local fFlagAXLegacyIXPExposureLogging = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagAXLegacyIXPExposureLogging

local fFlagAXScrollTelemetryIntegration2 = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagAXScrollTelemetryIntegration2

local module14 = require("@luauforge/bundled/hxR")
local module15 = require("@luauforge/bundled/hqQ")
local module16 = require("@luauforge/bundled/fNb")
local ReceivedUserInviteStatus = require("@game/CoreGui/RobloxGui/Modules/InGameMenu/Actions/ReceivedUserInviteStatus")
local module18 = require("@luauforge/bundled/fOW")
local module19 = require("@luauforge/bundled/hqq")
local module20 = require("@luauforge/bundled/fOV")
local module21 = require("@luauforge/bundled/fRy")
local module22 = require("@luauforge/bundled/fXI")
local module23 = require("@luauforge/bundled/enU")
local signal = require("@game/CorePackages/Workspace/Packages/AppCommonLib").Signal

local module24 = require("@luauforge/bundled/hqC")
local module25 = require("@luauforge/bundled/hqL")
local module26 = require("@luauforge/bundled/hch")
local module27 = require("@luauforge/bundled/hhk")
local module28 = require("@luauforge/bundled/fRU")
local module29 = require("@luauforge/bundled/ehk")
local getAXMarketplaceWidgetStore = AvatarExperienceCatalog.Stores.getAXMarketplaceWidgetStore
local module30 = require("@luauforge/bundled/ehk")
local appUserLayers = require("@luauforge/bundled/ehn").AppUserLayers

local module31 = require("@luauforge/bundled/hyU")
local fFlagAXDeferSeeAllBreakpointRefetch = AvatarExperienceFlags.FFlagAXDeferSeeAllBreakpointRefetch
local module32 = require("@luauforge/bundled/eoh")
local extended = Roact.PureComponent:extend("NavigationItemsView")
local module33 = require("@luauforge/bundled/fYR")
local fFlagAXEditorSubcategoryFilters = AvatarExperienceFlags.FFlagAXEditorSubcategoryFilters
local axPrefetchMarketplaceIXP = module11.AXPrefetchMarketplaceIXP
local ixpServiceWrapper = require("@luauforge/bundled/fNf").IXPServiceWrapper

local module34 = require("@luauforge/bundled/hqn")

local module35 = require("@luauforge/bundled/hqR")

local module36 = require("@luauforge/bundled/hyV")

local module37 = require("@luauforge/bundled/hqS")

local module38 = require("@luauforge/bundled/hyW")

local module39 = require("@luauforge/bundled/hyX")
local sduiWidgetTTITileLatencyContext = require("@luauforge/bundled/ekC").Context.SduiWidgetTTITileLatencyContext

local module40 = require("@luauforge/bundled/hqs")

local fFlagAXUnifiedMarketplaceResultsFetcher = AvatarExperienceFlags.FFlagAXUnifiedMarketplaceResultsFetcher
local fFlagAXSkipLegacyCatalogFetchWhenSduiServed = AvatarExperienceFlags.FFlagAXSkipLegacyCatalogFetchWhenSduiServed
local fFlagAXSduiRecommendedTabSwitchRefresh = AvatarExperienceFlags.FFlagAXSduiRecommendedTabSwitchRefresh
local fFlagAXPrefetchOnlyWithinTTL = AvatarExperienceFlags.FFlagAXPrefetchOnlyWithinTTL
local fIntAXPrefetchTTL = AvatarExperienceFlags.FIntAXPrefetchTTL
local axRecentlyViewedSearchItemsIXPTest = AvatarExperienceCommon.Experiments.AXRecentlyViewedSearchItemsIXPTest
local axCatalogRealTimeRecommendationsIXP = module11.AXCatalogRealTimeRecommendationsIXP
local defineFastInt = game:DefineFastInt("AXCatalogExitReEnterRefreshInterval", 60)

local fFlagAXCatalogCategoriesSDUI = AvatarExperienceFlags.FFlagAXCatalogCategoriesSDUI
local fFlagAXPassScreenSizeToWidgetApi = AvatarExperienceFlags.FFlagAXPassScreenSizeToWidgetApi
local fFlagAXMarketplaceBreakpointEstimateFix = AvatarExperienceFlags.FFlagAXMarketplaceBreakpointEstimateFix

local fFlagAXDeferWidgetLoadedUntilMarketplaceEntered = AvatarExperienceFlags.FFlagAXDeferWidgetLoadedUntilMarketplaceEntered
local fFlagAXMigrateAllTabToSduiDev = AvatarExperienceFlags.FFlagAXMigrateAllTabToSduiDev
local fFlagAXSduiWidgetsTTITracking = AvatarExperienceFlags.FFlagAXSduiWidgetsTTITracking
local fFlagAXCatalogSpecialFeaturesFilter = AvatarExperienceFlags.FFlagAXCatalogSpecialFeaturesFilter
local userIsInExperiment = AvatarExperienceFlags.FFlagsAXPrefetchMarketplaceThumbnailsXP.UserIsInExperiment
local module41 = require("@luauforge/bundled/hcB")
local ttiPerformanceManager = module41.TTIPerformanceManager
local organicTTIMilestoneManager = module41.OrganicTTIMilestoneManager

local module42 = require("@luauforge/bundled/ekt")
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState
local module43 = require("@luauforge/bundled/hqT")

local getShouldPageUseWidgetOnlyFetcher = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCatalog").Utils.getShouldPageUseWidgetOnlyFetcher

local v5 = {
	[avatarScreen.AvatarEditor] = true,
	[avatarScreen.ProfilePictureEditorEmotes] = true,
	[avatarScreen.MySharedAvatars] = true,
	[avatarScreen.SearchLandingFocusedWidgetPage] = axRecentlyViewedSearchItemsIXPTest.isEnabled() and true or nil
}

local strictInterface = t.strictInterface
local v6 = {}
v6.defaultChildRef = t.optional(t.table)
v6.defaultFocusRef = t.optional(t.callback)
v6.NextSelectionUp = t.optional(t.table)
v6.NextSelectionRight = t.optional(t.table)
v6.multiTryOnBottomBarRef = t.optional(t.table)
v6.itemDetailsPeekViewRefs = t.table

v6.categoryId = t.string
v6.subcategoryId = t.optional(t.string)
v6.minPrice = t.number
v6.maxPrice = t.number
v6.selectedTopics = t.optional(t.table)
v6.catalogSort = t.string
v6.catalogSortAggregation = t.string
v6.searchParameters = t.optional(t.table)
v6.searchTime = t.optional(t.number)
v6.searchUuid = t.string
v6.categoryInfo = t.table
v6.creatorFilter = t.string
v6.salesTypeFilter = t.string
v6.unavailableItemFilter = t.string
v6.wearTimeFilter = t.optional(t.string)
local v7 = if fFlagAXCatalogSpecialFeaturesFilter then t.optional(t.table) else nil
v6.specialFeaturesFilter = v7
v6.widgetFetchTime = t.optional(t.number)
local v8 = if module33 then t.table else nil
v6.externalNavigationRequest = v8

local v9 = if axPrefetchMarketplaceIXP.isEnabled() then t.optional(t.boolean) else nil
v6.isRecentMarketplaceUser = v9
local v10 = if fFlagAXPassScreenSizeToWidgetApi then t.string else nil
v6.screenSize = v10
local v11 = if fFlagAXPassScreenSizeToWidgetApi then t.number else nil
v6.filterCount = v11

local v12 = if fFlagAXDeferSeeAllBreakpointRefetch then t.boolean else nil
v6.isWidgetFocused = v12

v6.setSearchType = t.callback
v6.setSearchParameters = t.callback
v6.dispatchSearch = t.callback
v6.fetchWidgetInfo = t.callback
v6.dispatchRemoveSearch = t.callback
v6.clearSelectedTopics = t.callback
v6.resetSortAndFilters = t.callback
v6.dispatchCatalogTilesLatencyStartTracker = t.callback

v6.pageObjectManager = t.optional(t.table)
v6.avatarRoute = avatarRoute.Interface
v6.namedRefs = t.table

v6.networking = t.callback
v6.catalogAnalytics = t.table

local v13 = if axPrefetchMarketplaceIXP.isEnabled() or fFlagAXUnifiedMarketplaceResultsFetcher then t.optional(t.boolean) else nil
v6.hasPrefetchedMarketplace = v13

local v14 = if axPrefetchMarketplaceIXP.isEnabled() or fFlagAXUnifiedMarketplaceResultsFetcher then t.optional(t.boolean) else nil
v6.isPrefetchingMarketplace = v14

local v15 = if axPrefetchMarketplaceIXP.isEnabled() or fFlagAXUnifiedMarketplaceResultsFetcher then t.optional(t.callback) else nil
v6.fetchMarketplace = v15

local v16 = if fFlagAXPrefetchOnlyWithinTTL then t.optional(t.number) else nil
v6.fetchedMarketplaceTimestamp = v16

local v17 = if fFlagAXMigrateAllTabToSduiDev then t.optional(t.boolean) else nil
v6.resultsAreSduiEnabled = v17
extended.validateProps = strictInterface(v6)

local function isCatalogPage(p2): boolean
	return p2.avatarRoute.opaque.name == avatarScreen.Catalog
end

local function selectIsWidgetFocused(p2, p3)
	local v18 = if p3 then p2.AvatarExperience.Catalog.ResultsList[p3] else nil
	local focusedWidget = v18 and v18.focusedWidget
	local isWidgetFocused = not (focusedWidget == nil) and focusedWidget.active == true
	return isWidgetFocused
end

local function isCatalogSearchPage(p2): boolean
	return p2.avatarRoute.opaque.name == avatarScreen.CatalogSearch
end

local fn = axCatalogRealTimeRecommendationsIXP.isEnabled() and function(p2): boolean
	if p2.avatarRoute.opaque.name ~= avatarScreen.Catalog then
		return false
	end

	local categoryInfo = p2.categoryInfo

	if categoryInfo then
		return categoryInfo.Id == module30.DefaultCatalogCategoryId
	end

	return false
end or nil

function extended:init()
	self.itemsListRef = self.props.namedRefs[avatarScreen.Catalog .. module6.ItemsList]
	self.scrollingFrameRef = Roact.createRef()
	self.navBarRef = Roact.createRef()
	self.backToTopSignal = signal.new()

	local v19 = if axPrefetchMarketplaceIXP.isEnabled() then self.props.isInitialPrefetch else nil
	local v20 = if axCatalogRealTimeRecommendationsIXP.isEnabled() then false else nil
	self:setState({
		restorePreviousChildFocus = true,
		isInitialPrefetch = v19,
		hasEnteredAvatarExperience = v20
	})

	if axCatalogRealTimeRecommendationsIXP.isEnabled() or fFlagAXMigrateAllTabToSduiDev then
		self.lastMarketplaceFetchTime = 0
	end

	if fFlagAXMarketplaceBreakpointEstimateFix then
		self.lastConsumedEstimateWriteId = getAXMarketplaceWidgetStore(false).getEstimateWriteId()
	end

	function self.dispatchInitialSearch()
		local dispatchSearch = self.props.dispatchSearch
		local setSearchParameters = self.props.setSearchParameters
		local categoryInfo = self.props.categoryInfo
		local searchUuid = self.props.searchUuid
		self.props.setSearchType(searchUuid, RobloxAppEnums.SearchTypes.Catalog)

		setSearchParameters(
			searchUuid,
			categoryInfo,
			self.props.catalogSort,
			self.props.catalogSortAggregation,
			self.props.minPrice,
			self.props.maxPrice,
			self.props.selectedTopics
		)

		return dispatchSearch(self.props.networking, searchUuid, categoryInfo)
	end

	function self.fetchWidgetInfo(p2, p3)
		local v21 = if p2 then module4.getContextForWidgetsById(self.props.avatarRoute.opaque.name, p2, p3) else nil

		return self.props.fetchWidgetInfo(self.props.networking, nil, v21)
	end

	if fFlagAXCatalogCategoriesSDUI or fFlagAXMigrateAllTabToSduiDev then
		function self.initialSearch()
			if fFlagAXUnifiedMarketplaceResultsFetcher then
				self.props.fetchMarketplace()

				if axCatalogRealTimeRecommendationsIXP.isEnabled() or fFlagAXMigrateAllTabToSduiDev then
					self.lastMarketplaceFetchTime = os.time()
				end
			else
				self.dispatchInitialSearch()
			end
		end

		function self.retrySearch()
			if fFlagAXUnifiedMarketplaceResultsFetcher then
				self.props.fetchMarketplace(self.props.resultsAreSduiEnabled and {
					forceRefresh = true
				} or nil)

				if axCatalogRealTimeRecommendationsIXP.isEnabled() or fFlagAXMigrateAllTabToSduiDev then
					self.lastMarketplaceFetchTime = os.time()
				end
			else
				self.dispatchInitialSearch()
			end
		end
	end
end

if axPrefetchMarketplaceIXP.isEnabled() then
	function extended:hasPrefetchedMarketplace(): boolean
		local testVariable = module12.readTestVariable(axPrefetchMarketplaceIXP.EnabledForUser)
		local testVariable2 = module12.readTestVariable(axPrefetchMarketplaceIXP.UserIsInExperiment)

		if not self.props.isRecentMarketplaceUser then
			return false
		end

		sendAXCounterV2(module29.Counter.PrefetchMarketplace.enteredMarketplaceAndIsRecentUser)

		if not testVariable2 then
			return false
		end

		local v18 = not (fFlagAXPrefetchOnlyWithinTTL and self.props.fetchedMarketplaceTimestamp)
			or os.time() - self.props.fetchedMarketplaceTimestamp <= fIntAXPrefetchTTL

		if not v18 then
			return false
		end

		sendAXCounterV2(module29.Counter.PrefetchMarketplace.inExperimentAndIsRecentUserAndEnteredMarketplace)

		if fFlagAXLegacyIXPExposureLogging then
			if
				axPrefetchMarketplaceIXP.logExposureEnabled
				and axPrefetchMarketplaceIXP.logExposureEnabled()
			then
				module12.logExperimentExposure(axPrefetchMarketplaceIXP)
			end

			if userIsInExperiment then
				ixpServiceWrapper:LogFlagLinkedUserLayerExposure(appUserLayers.AvatarExperienceUAPerformance)
				sendAXCounterV2(module29.Counter.PrefetchMarketplace.inExperimentAndIsRecentUserAndEnteredMarketplaceThumbnails)
			end
		else
			module12.logExperimentExposure(axPrefetchMarketplaceIXP)
		end

		if testVariable and v18 then
			ttiPerformanceManager.Surface.Marketplace.Root.startTracking()
			self.props.dispatchCatalogTilesLatencyStartTracker(self.props.searchUuid)

			if axCatalogRealTimeRecommendationsIXP.isEnabled() or fFlagAXMigrateAllTabToSduiDev then
				self.lastMarketplaceFetchTime = os.time()
			end

			self:setState({ isInitialPrefetch = true })

			return true
		end

		return false
	end
end

function extended:didMount()
	if fFlagAXDeferWidgetLoadedUntilMarketplaceEntered then
		flushDeferredWidgetLoaded()
	end

	if axPrefetchMarketplaceIXP.isEnabled() and self:hasPrefetchedMarketplace() then
		return
	end

	if fFlagAXDeferSeeAllBreakpointRefetch and self.props.isWidgetFocused then
		self.pendingScreenSizeRefetchState = { skippedMountFetch = true }
	else
		self:fetchInitialMarketplace()
	end
end

function extended:fetchInitialMarketplace()
	if fFlagAXUnifiedMarketplaceResultsFetcher then
		self.props.fetchMarketplace()

		if axCatalogRealTimeRecommendationsIXP.isEnabled() or fFlagAXMigrateAllTabToSduiDev then
			self.lastMarketplaceFetchTime = os.time()
		end
	else
		self.dispatchInitialSearch()

		self.fetchWidgetInfo(self.props.categoryId, self.props.subcategoryId)
	end
end

function extended:searchResultsAreOld(p3, p4, p5): boolean
	local searchTime = if p5 then p5.searchTime else self.props.searchTime

	if p4.TimeToRefresh and p4.TimeToRefresh >= 0 and searchTime then
		return tick() - searchTime > p4.TimeToRefresh
	end

	return false
end

function extended:updateSearchParams(data)
	local categoryInfo = data.categoryInfo
	local searchUuid = data.searchUuid

	local dispatchSearch = self.props.dispatchSearch
	local setSearchParameters = self.props.setSearchParameters
	local fetchWidgetInfo = self.fetchWidgetInfo

	local v18 = data.categoryId ~= self.props.categoryId or data.subcategoryId ~= self.props.subcategoryId

	local v19 = data.wearTimeFilter ~= self.props.wearTimeFilter
	local v20

	if fFlagAXCatalogSpecialFeaturesFilter then
		v20 = data.specialFeaturesFilter ~= self.props.specialFeaturesFilter
	else
		v20 = false
	end

	if
		v18
		or data.catalogSort ~= self.props.catalogSort
		or data.catalogSortAggregation ~= self.props.catalogSortAggregation
		or data.minPrice ~= self.props.minPrice
		or data.maxPrice ~= self.props.maxPrice
		or data.selectedTopics ~= self.props.selectedTopics
		or data.creatorFilter ~= self.props.creatorFilter
		or data.salesTypeFilter ~= self.props.salesTypeFilter
		or data.unavailableItemFilter ~= self.props.unavailableItemFilter
		or v19
		or v20
	then
		if v18 then
			self.props.clearSelectedTopics()

			local searchParameter = self.props.searchParameters[searchUuid]

			if searchParameter == nil then
				local catalogSort = data.catalogSort
				local catalogSortAggregation = data.catalogSortAggregation
				local minPrice = data.minPrice
				local maxPrice = data.maxPrice
				local selectedTopics = data.selectedTopics
				local creatorFilter = data.creatorFilter
				local salesTypeFilter = data.salesTypeFilter
				local unavailableItemFilter = data.unavailableItemFilter
				local wearTimeFilter = data.wearTimeFilter

				local v21 = if fFlagAXCatalogSpecialFeaturesFilter then data.specialFeaturesFilter else nil
				setSearchParameters(
					searchUuid,
					categoryInfo,
					catalogSort,
					catalogSortAggregation,
					minPrice,
					maxPrice,
					selectedTopics,
					creatorFilter,
					salesTypeFilter,
					unavailableItemFilter,
					wearTimeFilter,
					v21
				)

				ttiPerformanceManager.Surface.Marketplace.Root.startTracking()

				if not (self.props.resultsAreSduiEnabled and fFlagAXSduiWidgetsTTITracking) then
					organicTTIMilestoneManager.L2.primaryDataStarted()
					organicTTIMilestoneManager.L3.networkFetch()
				end

				self.props.dispatchCatalogTilesLatencyStartTracker(searchUuid)

				if not (fFlagAXSkipLegacyCatalogFetchWhenSduiServed and data.resultsAreSduiEnabled) then
					dispatchSearch(self.props.networking, searchUuid, categoryInfo)

					fetchWidgetInfo(data.categoryId, data.subcategoryId)
				end
			else
				local v21 = self:searchResultsAreOld(searchUuid, categoryInfo, data)
					or (searchParameter.catalogSort and searchParameter.catalogSort ~= data.catalogSort or searchParameter.catalogSortAggregation and searchParameter.catalogSortAggregation ~= data.catalogSortAggregation or searchParameter.minPrice and searchParameter.minPrice ~= data.minPrice or searchParameter.maxPrice and searchParameter.maxPrice ~= data.maxPrice or searchParameter.selectedTopics and searchParameter.selectedTopics ~= data.selectedTopics or searchParameter.creatorFilter and searchParameter.creatorFilter ~= data.creatorFilter or searchParameter.salesTypeFilter and searchParameter.salesTypeFilter ~= data.salesTypeFilter)
					and true
					or searchParameter.unavailableItemFilter
					and searchParameter.unavailableItemFilter ~= data.unavailableItemFilter

				v21 = fFlagAXCatalogSpecialFeaturesFilter
					and table.concat(searchParameter.specialFeaturesFilter or {}, ",") ~= table.concat(data.specialFeaturesFilter or {}, ",")
					and true
					or v21
				local v22

				if fFlagAXPassScreenSizeToWidgetApi then
					v22 = getShouldPageUseWidgetOnlyFetcher(
						data.categoryInfo,
						data.filterCount,
						searchParameter and searchParameter.searchKeyword
					)
				end

				if fFlagAXPassScreenSizeToWidgetApi and v22 then
					v21 = false
				end

				if v21 then
					if self:searchResultsAreOld(searchUuid, categoryInfo, data) then
						self.props.catalogAnalytics.sendAXCounter(module29.Counter.CatalogRefresh.StaleResults)
					end

					self.props.pageObjectManager:storePageObject(searchUuid, nil)
					self.props.dispatchRemoveSearch(searchUuid)

					ttiPerformanceManager.Surface.Marketplace.Root.startTracking()

					if not (self.props.resultsAreSduiEnabled and fFlagAXSduiWidgetsTTITracking) then
						organicTTIMilestoneManager.L2.primaryDataStarted()
						organicTTIMilestoneManager.L3.networkFetch()
					end

					self.props.dispatchCatalogTilesLatencyStartTracker(searchUuid)

					local catalogSort = data.catalogSort
					local catalogSortAggregation = data.catalogSortAggregation
					local minPrice = data.minPrice
					local maxPrice = data.maxPrice
					local selectedTopics = data.selectedTopics
					local creatorFilter = data.creatorFilter
					local salesTypeFilter = data.salesTypeFilter
					local unavailableItemFilter = data.unavailableItemFilter
					local wearTimeFilter = data.wearTimeFilter

					local v23 = if fFlagAXCatalogSpecialFeaturesFilter then data.specialFeaturesFilter else nil
					setSearchParameters(
						searchUuid,
						categoryInfo,
						catalogSort,
						catalogSortAggregation,
						minPrice,
						maxPrice,
						selectedTopics,
						creatorFilter,
						salesTypeFilter,
						unavailableItemFilter,
						wearTimeFilter,
						v23
					)

					if not (fFlagAXSkipLegacyCatalogFetchWhenSduiServed and data.resultsAreSduiEnabled) then
						dispatchSearch(self.props.networking, searchUuid, categoryInfo)

						fetchWidgetInfo(data.categoryId, data.subcategoryId)
					end
				end
			end
		else
			self.props.pageObjectManager:storePageObject(searchUuid, nil)
			self.props.dispatchRemoveSearch(searchUuid)

			local catalogSort = data.catalogSort
			local catalogSortAggregation = data.catalogSortAggregation
			local minPrice = data.minPrice
			local maxPrice = data.maxPrice
			local selectedTopics = data.selectedTopics
			local creatorFilter = data.creatorFilter
			local salesTypeFilter = data.salesTypeFilter
			local unavailableItemFilter = data.unavailableItemFilter
			local wearTimeFilter = data.wearTimeFilter

			local v21 = if fFlagAXCatalogSpecialFeaturesFilter then data.specialFeaturesFilter else nil
			setSearchParameters(
				searchUuid,
				categoryInfo,
				catalogSort,
				catalogSortAggregation,
				minPrice,
				maxPrice,
				selectedTopics,
				creatorFilter,
				salesTypeFilter,
				unavailableItemFilter,
				wearTimeFilter,
				v21
			)

			dispatchSearch(self.props.networking, searchUuid, categoryInfo)
		end

		if self.scrollingFrameRef.current then
			self.scrollingFrameRef.current.CanvasPosition = Vector2.new()
		end
	end
end

function extended:willUpdate(p2)
	if
		self.props.avatarRoute.opaque.name == avatarScreen.Catalog
		and p2.avatarRoute.opaque.name ~= avatarScreen.Catalog
	then
		self.props.clearSelectedTopics()
		self.props.resetSortAndFilters()
	end

	if
		self.props.avatarRoute.opaque.name ~= avatarScreen.Catalog
		and p2.avatarRoute.opaque.name == avatarScreen.Catalog
	then
		self.props.clearSelectedTopics()
	end

	if module31 and p2.avatarRoute.opaque.name ~= avatarScreen.Catalog then
		return
	end

	self:updateSearchParams(p2)
end

function extended:renderWithStyle(p2)
	local theme = p2.Theme

	local defaultChildRef = self.props.defaultChildRef
	local nextSelectionUp = self.props.NextSelectionUp

	local createElement = Roact.createElement
	local frame = focusable.Frame
	local defaultChildRefsByRef = {
		BackgroundTransparency = theme.BackgroundDefault.Transparency or 1,
		BackgroundColor3 = theme.BackgroundDefault.Color,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 1, 0),
		[Roact.Ref] = defaultChildRef,
		restorePreviousChildFocus = self.state.restorePreviousChildFocus,
		defaultChild = self.navBarRef,
		NextSelectionRight = self.props.NextSelectionRight
	}
	local v18 = {
		ListLayout = Roact.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 0)
		}),
		ResultsList = 0
	}

	local createElement2 = Roact.createElement
	local v20 = {
		frameRef = self.itemsListRef,
		defaultFocusRef = self.props.defaultFocusRef,
		navBarRef = self.navBarRef,
		analyticsContext = module2.AnalyticsContext.Catalog,
		fromSearch = false,
		searchUuid = self.props.searchUuid,
		layoutOrder = 2,
		scrollingFrameRef = self.scrollingFrameRef,
		onRetry = 0,
		NextSelectionUp = 0,
		backToTopSignal = 0,
		multiTryOnBottomBarRef = 0,
		itemDetailsPeekViewRefs = 0,
		scrollPerformanceIntervalName = 0
	}
	local v21

	if fFlagAXMigrateAllTabToSduiDev then
		v21 = self.retrySearch
	else
		v21 = if fFlagAXCatalogCategoriesSDUI then self.initialSearch else self.dispatchInitialSearch
	end

	v20.onRetry = v21

	v20.NextSelectionUp = nextSelectionUp
	v20.backToTopSignal = self.backToTopSignal
	v20.multiTryOnBottomBarRef = self.props.multiTryOnBottomBarRef
	v20.itemDetailsPeekViewRefs = self.props.itemDetailsPeekViewRefs

	local v22 = if fFlagAXScrollTelemetryIntegration2 then module3.Catalog else nil
	v20.scrollPerformanceIntervalName = v22
	v18.ResultsList = createElement2(module14, v20)
	return createElement(frame, defaultChildRefsByRef, v18)
end

function extended:render()
	return withStyle(function(p2)
		return self:renderWithStyle(p2)
	end)
end

if axCatalogRealTimeRecommendationsIXP.isEnabled() then
	function extended:handleExitAndReEnterAvatarExperience(p2)
		local isVisible = self.props.avatarRoute.isVisible
		local isVisible2 = p2.avatarRoute.isVisible

		if isVisible and not self.state.hasEnteredAvatarExperience then
			self:setState({ hasEnteredAvatarExperience = true })
		end

		if
			isVisible
			and not isVisible2
			and self.state.hasEnteredAvatarExperience
			and fn(self.props)
			and fFlagAXUnifiedMarketplaceResultsFetcher
			and self.props.fetchMarketplace
		then
			local now = os.time()

			if defineFastInt <= now - self.lastMarketplaceFetchTime then
				if module12.readTestVariable(axCatalogRealTimeRecommendationsIXP.UserIsInExperiment) then
					if fFlagAXLegacyIXPExposureLogging then
						if
							axCatalogRealTimeRecommendationsIXP.logExposureEnabled
							and axCatalogRealTimeRecommendationsIXP.logExposureEnabled()
						then
							module12.logExperimentExposure(axCatalogRealTimeRecommendationsIXP)
						end
					else
						module12.logExperimentExposure(axCatalogRealTimeRecommendationsIXP)
					end
				end

				sendAXCounterV2(module29.Counter.FetchMarketplace.ExitAndReEnterRefreshCounter)

				if module12.readTestVariable(axCatalogRealTimeRecommendationsIXP.EnabledForUser) then
					sendAXCounterV2(module29.Counter.FetchMarketplace.ExitAndReEnterRefreshTreatment)
					self.props.fetchMarketplace(fFlagAXMigrateAllTabToSduiDev and self.props.resultsAreSduiEnabled and {
						forceRefresh = true
					} or nil)

					self.lastMarketplaceFetchTime = now
				end
			end
		end
	end
end

function extended:fetchMarketplaceUnlessScreenSizeAlreadyRequested()
	local v18 = getAXMarketplaceWidgetStore(false)

	if v18.wasScreenSizePublishedByEstimateWrite(self.lastConsumedEstimateWriteId, self.props.screenSize) then
		self.lastConsumedEstimateWriteId = v18.getEstimateWriteId()
	else
		self.props.fetchMarketplace()
	end
end

function extended:handlePrefetchMarketplaceStatusChange(p2)
	local v18

	if axPrefetchMarketplaceIXP.isEnabled() then
		v18 = module12.readTestVariable(axPrefetchMarketplaceIXP.EnabledForUser)
	end

	local v19 = if v18 then p2.isPrefetchingMarketplace and not p2.hasPrefetchedMarketplace else nil
	local v20

	if v18 then
		v20 = not (self.props.isPrefetchingMarketplace or self.props.hasPrefetchedMarketplace)
	end

	if v18 then
		if self.props.hasPrefetchedMarketplace and self.state.isInitialPrefetch then
			sendAXCounterV2(module29.Counter.PrefetchMarketplace.inTreatmentAndHasPrefetchedMarketplace)

			self:setState({ isInitialPrefetch = false })
		end

		if v19 and v20 and self.state.isInitialPrefetch then
			sendAXCounterV2(module29.Counter.PrefetchMarketplace.enteredMarketplaceButPrefetchFailed)

			if fFlagAXSkipLegacyCatalogFetchWhenSduiServed and self.props.resultsAreSduiEnabled then
				self.retrySearch()
			else
				self.dispatchInitialSearch()
				self.fetchWidgetInfo(self.props.categoryId, self.props.subcategoryId)
			end

			self:setState({ isInitialPrefetch = false })
		end
	end
end

function extended:refetchForScreenSizeChange(p2, p3)
	local v18 = fFlagAXPassScreenSizeToWidgetApi and self.props.screenSize and p2.screenSize

	if v18 then
		v18 = not (self.props.screenSize == p2.screenSize) and p3
	end

	if fFlagAXDeferSeeAllBreakpointRefetch then
		if v18 and self.props.isWidgetFocused then
			if not self.pendingScreenSizeRefetchState then
				self.pendingScreenSizeRefetchState = {
					fetchedScreenSize = p2.screenSize
				}
			end

			v18 = false
		elseif
			self.pendingScreenSizeRefetchState
			and p2.isWidgetFocused
			and not self.props.isWidgetFocused
		then
			local pendingScreenSizeRefetchState = self.pendingScreenSizeRefetchState
			self.pendingScreenSizeRefetchState = nil

			if pendingScreenSizeRefetchState.skippedMountFetch then
				self:fetchInitialMarketplace()
			else
				v18 = fFlagAXPassScreenSizeToWidgetApi
					and p3
					and self.props.screenSize ~= pendingScreenSizeRefetchState.fetchedScreenSize
			end
		end
	end

	if v18 then
		if fFlagAXMarketplaceBreakpointEstimateFix then
			self:fetchMarketplaceUnlessScreenSizeAlreadyRequested()
		else
			self.props.fetchMarketplace()
		end
	end
end

function extended:didUpdate(data)
	local name = self.props.avatarRoute.current.name
	local name2 = data.avatarRoute.current.name

	if name == avatarScreen.Catalog then
		if not self.state.restorePreviousChildFocus then
			self:setState({ restorePreviousChildFocus = true })
		end
	elseif v5[name] and name2 == avatarScreen.Catalog and self.state.restorePreviousChildFocus then
		self:setState({ restorePreviousChildFocus = false })
	end

	if axCatalogRealTimeRecommendationsIXP.isEnabled() then
		self:handleExitAndReEnterAvatarExperience(data)
	end

	local v18

	if fFlagAXPassScreenSizeToWidgetApi and self.props.searchParameters then
		v18 = self.props.searchParameters[self.props.searchUuid]
	end

	local v19

	if fFlagAXPassScreenSizeToWidgetApi then
		v19 = getShouldPageUseWidgetOnlyFetcher(
			self.props.categoryInfo,
			self.props.filterCount,
			v18 and v18.searchKeyword
		)
	end

	self:refetchForScreenSizeChange(data, v19)

	if
		data.avatarRoute.opaque.name == avatarScreen.CatalogSearch
		and self.props.avatarRoute.opaque.name == avatarScreen.Catalog
	then
		if module33 then
			if
				self.props.externalNavigationRequest == data.externalNavigationRequest
				and not module22.catalogDeepLinkExists(self.props.externalNavigationRequest)
			then
				self.props.resetSortAndFilters()
			end
		else
			self.props.resetSortAndFilters()
		end
	end

	local v20 = false

	if
		fFlagAXMigrateAllTabToSduiDev
		and self.props.resultsAreSduiEnabled
		and self.props.fetchMarketplace
	then
		local isVisible = self.props.avatarRoute.isVisible and data.avatarRoute.isVisible
		local v21 = not data.resultsAreSduiEnabled
		local v22 = self.props.avatarRoute.opaque.name == avatarScreen.Catalog

		if v22 then
			v22 = data.avatarRoute.opaque.name ~= avatarScreen.Catalog
		end

		if isVisible and (v21 or v22) then
			local now = os.time()
			local v23 = now - (self.lastMarketplaceFetchTime or 0)

			if
				fFlagAXSduiRecommendedTabSwitchRefresh
				and v21
				and not v22
				and data.categoryId ~= self.props.categoryId
				or defineFastInt <= v23
			then
				self.props.fetchMarketplace({ forceRefresh = true })
				self.lastMarketplaceFetchTime = now
				v20 = fFlagAXSduiRecommendedTabSwitchRefresh and true or false
			end
		end
	end

	local showWidgets = self.props.categoryInfo and self.props.categoryInfo.ShowWidgets
	local showWidgets2 = data.categoryInfo and data.categoryInfo.ShowWidgets

	local v22 = name == avatarScreen.Catalog and name2 == avatarScreen.AvatarExperienceLandingPage

	if showWidgets and not showWidgets2 or v22 then
		if fFlagAXPassScreenSizeToWidgetApi and v19 then
			if not (fFlagAXSduiRecommendedTabSwitchRefresh and v20) then
				self.props.fetchMarketplace()
			end
		elseif not (fFlagAXSkipLegacyCatalogFetchWhenSduiServed and self.props.resultsAreSduiEnabled) then
			self.fetchWidgetInfo(self.props.categoryId, self.props.subcategoryId)
		end
	end

	self:handlePrefetchMarketplaceStatusChange(data)
end

local function mapStateToProps(data, data2)
	local categoryId = data2.categoryId
	local subcategoryId = data2.subcategoryId

	local categoryInfo = data2.categoryInfo

	local subButton = data.AvatarExperience.AvatarEditor.Categories.subButton
	local subcategoryFilter

	if fFlagAXEditorSubcategoryFilters then
		subcategoryFilter = data.AvatarExperience.AvatarEditor.Categories.subcategoryFilter
	end

	local getSearchUuidAndAssetTypes = module21.getSearchUuidAndAssetTypes

	if not fFlagAXEditorSubcategoryFilters then
		subcategoryFilter = nil
	end

	local searchUuidAndAssetTypes, v18 = getSearchUuidAndAssetTypes(
		categoryInfo,
		subButton,
		subcategoryFilter
	)
	local isRecentMarketplaceUser

	if axPrefetchMarketplaceIXP.isEnabled() then
		isRecentMarketplaceUser = data.AvatarExperience.Catalog.Metadata.isRecentMarketplaceUser
	end

	local v19 = {
		categoryInfo = categoryInfo,
		categoryId = categoryId,
		subcategoryId = subcategoryId,
		minPrice = data.AvatarExperience.Catalog.SortAndFilters.PriceRange.minPrice,
		maxPrice = data.AvatarExperience.Catalog.SortAndFilters.PriceRange.maxPrice,
		selectedTopics = 0,
		catalogSort = 0,
		catalogSortAggregation = 0,
		creatorFilter = 0,
		salesTypeFilter = 0,
		unavailableItemFilter = 0,
		wearTimeFilter = 0,
		specialFeaturesFilter = 0,
		searchParameters = 0,
		searchTime = 0,
		searchUuid = 0,
		widgetFetchTime = 0,
		externalNavigationRequest = 0,
		isRecentMarketplaceUser = 0,
		filterCount = 0,
		isWidgetFocused = 0
	}
	local v20 = if categoryInfo ~= nil and not not categoryInfo.ShowTopics then data.AvatarExperience.Catalog.SortAndFilters.SelectedTopics else nil
	v19.selectedTopics = v20

	v19.catalogSort = data.AvatarExperience.Catalog.SortAndFilters.CatalogSort
	v19.catalogSortAggregation = data.AvatarExperience.Catalog.SortAndFilters.CatalogSortAggregation
	v19.creatorFilter = data.AvatarExperience.Catalog.SortAndFilters.CreatorFilter
	v19.salesTypeFilter = data.AvatarExperience.Catalog.SortAndFilters.SalesTypeFilter
	v19.unavailableItemFilter = data.AvatarExperience.Catalog.SortAndFilters.UnavailableItemFilter
	v19.wearTimeFilter = data.AvatarExperience.Catalog.SortAndFilters.WearTimeFilter

	local v21 = if fFlagAXCatalogSpecialFeaturesFilter then data.AvatarExperience.Catalog.SortAndFilters.SpecialFeaturesFilter else nil
	v19.specialFeaturesFilter = v21

	v19.searchParameters = data.SearchesParameters
	local v22 = if data.SearchTimes then data.SearchTimes[searchUuidAndAssetTypes] or nil else nil
	v19.searchTime = v22
	v19.searchUuid = searchUuidAndAssetTypes
	v19.widgetFetchTime = data.AvatarExperience.Common.Widgets.WidgetInfo.FetchTime

	local v23 = if module33 then data.AvatarExperience.ExternalNavigationRequest else nil
	v19.externalNavigationRequest = v23

	v19.isRecentMarketplaceUser = isRecentMarketplaceUser
	local v24 = if fFlagAXPassScreenSizeToWidgetApi then module43(data) else nil
	v19.filterCount = v24
	local v25

	if fFlagAXDeferSeeAllBreakpointRefetch then
		local v26

		if searchUuidAndAssetTypes then
			v26 = data.AvatarExperience.Catalog.ResultsList[searchUuidAndAssetTypes]
		end

		local focusedWidget = v26 and v26.focusedWidget
		v25 = not (focusedWidget == nil) and focusedWidget.active == true
	end

	v19.isWidgetFocused = v25
	return v19
end

local function mapDispatchToProps(callback)
	return {
		setSearchType = function(p2, p3)
			return callback(ReceivedUserInviteStatus(p2, p3))
		end,
		setSearchParameters = function(p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13)
			return callback(module16(p2, {
				categoryInfo = p3,
				catalogSort = p4,
				catalogSortAggregation = p5,
				minPrice = p6,
				maxPrice = p7,
				selectedTopics = p8,
				creatorFilter = p9,
				salesTypeFilter = p10,
				unavailableItemFilter = p11,
				wearTimeFilter = p12,
				specialFeaturesFilter = p13
			}))
		end,
		dispatchSearch = function(p2, p3, p4)
			return callback(module24(p2, {
				searchUuid = p3,
				categoryInfo = p4,
				recordSearchTime = true
			}))
		end,
		fetchWidgetInfo = function(p2, p3, p4)
			return callback(module25(p2, p3, p4))
		end,
		dispatchRemoveSearch = function(p2)
			callback(module15(p2))
		end,
		clearSelectedTopics = function()
			callback(module23())
		end,
		resetSortAndFilters = function()
			callback(module27())
		end,
		dispatchCatalogTilesLatencyStartTracker = function(p2)
			callback(module32.StartTracking(p2))
		end
	}
end

local v18 = module26((module20((module18(
	RoactRodux.connect(mapStateToProps, mapDispatchToProps)(extended),
	module19.Consumer,
	"pageObjectManager"
)))))

local v19 = roactServices.connect({ networking = module, catalogAnalytics = module28 })(v18)

local function NavigationItemsViewWrapper(p2)
	local v20

	if axPrefetchMarketplaceIXP.isEnabled() then
		v20 = module12.readTestVariable(axPrefetchMarketplaceIXP.EnabledForUser)
	end

	local v21

	if axPrefetchMarketplaceIXP.isEnabled() or fFlagAXUnifiedMarketplaceResultsFetcher then
		v21 = module34()
	end

	local clone = table.clone(p2)

	if (v20 or fFlagAXUnifiedMarketplaceResultsFetcher) and v21 then
		clone.hasPrefetchedMarketplace = v21.hasFetched
		clone.isPrefetchingMarketplace = v21.isFetching
		clone.fetchMarketplace = v21.fetchMarketplace

		local v22 = if fFlagAXPrefetchOnlyWithinTTL then v21.fetchedMarketplaceTimestamp else nil
		clone.fetchedMarketplaceTimestamp = v22
	end

	local v22 = nil

	if fFlagAXMigrateAllTabToSduiDev then
		module36()
		local v23, v24 = module40()
		local v25 = module35({
			categoryId = v23 or module30.DefaultCatalogCategoryId,
			subcategoryId = v24
		})

		local v26 = module37()

		if fFlagAXSduiWidgetsTTITracking then
			local searchUuid = v25.searchUuid

			local identifier = v25.identifier
			module38({
				searchUuid = searchUuid,
				resultsAreSduiEnabled = v26,
				identifier = identifier
			})

			v22 = module39({
				searchUuid = searchUuid,
				resultsAreSduiEnabled = v26,
				identifier = identifier
			})
		end

		clone.resultsAreSduiEnabled = v26

		if v26 then
			clone.hasPrefetchedMarketplace = v25.hasFetched
			clone.isPrefetchingMarketplace = v25.isFetching
			clone.fetchedMarketplaceTimestamp = v25.fetchedMarketplaceTimestamp
			clone.fetchMarketplace = v25.fetchMarketplace
		end
	end

	local catalogSelectionStore = module42.getCatalogSelectionStore()

	local v23 = useSignalState(catalogSelectionStore.selectedCategoryId)
	local v24 = useSignalState(catalogSelectionStore.selectedSubcategoryId)
	local v25 = useSignalState(catalogSelectionStore.selectedCategoryInfo)

	clone.categoryId = v23
	clone.subcategoryId = v24
	clone.categoryInfo = v25

	if fFlagAXPassScreenSizeToWidgetApi then
		local v26 = getAXMarketplaceWidgetStore(false)
		clone.screenSize = SignalsReact.useSignalState(v26.getDebouncedScreenSize)
	end

	if fFlagAXSduiWidgetsTTITracking then
		return Roact.createElement(sduiWidgetTTITileLatencyContext.Provider, {
			value = v22
		}, {
			NavigationItemsView = Roact.createElement(v19, clone)
		})
	end

	return Roact.createElement(v19, clone)
end

return NavigationItemsViewWrapper
