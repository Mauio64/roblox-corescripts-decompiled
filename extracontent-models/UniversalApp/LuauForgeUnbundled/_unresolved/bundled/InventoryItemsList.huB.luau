local CorePackages = game:GetService("CorePackages")

local Foundation = require(CorePackages.Packages.Foundation)
local Responsive = require("@game/CorePackages/Workspace/Packages/Responsive")
local React = require(CorePackages.Packages.React)
local avatarScreen = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Enums.AvatarScreen
require("@luauforge/bundled/fRd")
require("@game/CorePackages/Workspace/Packages/AppCommonLib")
local useLocalization = require("@game/CorePackages/Workspace/Packages/Localization").Hooks.useLocalization
local UIBlox = require(CorePackages.Packages.UIBlox)

local gridMetrics = UIBlox.App.Grid.GridMetrics
local emptyState = UIBlox.App.Indicator.EmptyState
local module2 = require("@luauforge/bundled/hgg")
local grid = module2.GridComponents.Grid
local getItemCountForRow = module2.Utils.getItemCountForRow

local module3 = require("@luauforge/bundled/hiM")
local module4 = require("@luauforge/bundled/hiG")
local AvatarExperienceCommon = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")
local module6 = require("@luauforge/bundled/huk")
local module7 = require("@luauforge/bundled/hsP")
local AvatarExperienceAnalytics = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics")
local impressionEnums = AvatarExperienceAnalytics.Enums.ImpressionEnums

local module9 = require("@luauforge/bundled/hsJ")
local module10 = require("@luauforge/bundled/hsR")
local module11 = require("@luauforge/bundled/fRT")
local module12 = require("@luauforge/bundled/hsQ")

local module13 = require("@luauforge/bundled/huC")
local module14 = require("@luauforge/bundled/ezf")
require("@luauforge/bundled/eaN")

local useUnifiedEventImpressionsReporter = AvatarExperienceAnalytics.useUnifiedEventImpressionsReporter
local useRequestImpressionsOnTagAdded = AvatarExperienceAnalytics.useRequestImpressionsOnTagAdded
local useSelector = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useSelector

local useUnifiedImpressionExposer = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon").Hooks.useUnifiedImpressionExposer

local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local fFlagAXGeneralizeInventoryItemsList = AvatarExperienceFlags.FFlagAXGeneralizeInventoryItemsList
local fFlagAXSlotsInventoryLoadableGridView = AvatarExperienceFlags.FFlagAXSlotsInventoryLoadableGridView
local fFlagAXEnableInventorySearch = AvatarExperienceFlags.FFlagAXEnableInventorySearch
local useStyle = UIBlox.Core.Style.useStyle
local DefaultMetricsGridView = require("@game/CorePackages/Packages/_Index/UIBlox/UIBlox/App/Grid/DefaultMetricsGridView")
local module17 = require("@luauforge/bundled/fQU")
local module18 = require("@luauforge/bundled/ehk")
require("@luauforge/bundled/egP")
local module19 = require("@luauforge/bundled/eiD")
local module20 = require("@luauforge/bundled/egQ")
local recommendationsType = module20.Enums.RecommendationsType
local module21 = require("@luauforge/bundled/huD")
local BACKGROUNDS_CREATE_TILE_ID = require("@luauforge/bundled/huE").BACKGROUNDS_CREATE_TILE_ID
local module22 = require("@luauforge/bundled/huF")
local module23 = require("@luauforge/bundled/hwf")
require("@luauforge/bundled/hwc")
local avatarEditorCategories = module20.Enums.AvatarEditorCategories
local isPlusExclusiveBackground = AvatarExperienceCommon.Backgrounds.isPlusExclusiveBackground
local avatarEditorSubcategories = module20.Enums.AvatarEditorSubcategories

local fFlagAXBodyPartsPillLabel = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXBodyPartsPillLabel

local fFlagAXItemDetailsIxpExposure = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXItemDetailsIxpExposure

local fFlagAXRecommendedItemsImpressionExposureLogging = AvatarExperienceFlags.FFlagAXRecommendedItemsImpressionExposureLogging

local fFlagAXEditorRecommendedItemsUnifiedImpressions = AvatarExperienceFlags.FFlagAXEditorRecommendedItemsUnifiedImpressions
local fFlagAXAvatarTabWidgetRecommendation = AvatarExperienceFlags.FFlagAXAvatarTabWidgetRecommendation

local fFlagAXInventoryDurablesExpiredFilter = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXInventoryDurablesExpiredFilter
local fStringAXRecommendedItemsExposureLayer = AvatarExperienceFlags.FStringAXRecommendedItemsExposureLayer
local fFlagAXTTIEditorEnableMilestones = AvatarExperienceFlags.FFlagAXTTIEditorEnableMilestones
local fFlagAXBackgroundGeneration = AvatarExperienceFlags.FFlagAXBackgroundGeneration
local fFlagAXBackgroundGenerationAnalytics = AvatarExperienceFlags.FFlagAXBackgroundGenerationAnalytics

local fFlagAXBackgroundsHidePlusUpsellsWhenGuacDisabled = AvatarExperienceFlags.FFlagAXBackgroundsHidePlusUpsellsWhenGuacDisabled
local fFlagAXSpawnEffects = AvatarExperienceFlags.FFlagAXSpawnEffects
local fFlagAXSpawnEffectAnalytics = AvatarExperienceFlags.FFlagAXSpawnEffectAnalytics

local editorInventoryTTIMilestoneManager = require("@luauforge/bundled/hcB").EditorInventoryTTIMilestoneManager

local fFlagAXScrollTelemetryIntegration2 = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagAXScrollTelemetryIntegration2
local module24 = require("@luauforge/bundled/hsA")
local fFlagAXPersonalizedRecommendationsMenu = AvatarExperienceFlags.FFlagAXPersonalizedRecommendationsMenu
require("@luauforge/bundled/hrE")

local function fn(p2)
	return p2.ScreenSize
end

local function InventoryItemsList(props)
	local ref = React.useRef(nil)
	local categoryInfo = props.categoryInfo

	local v5 = fFlagAXBackgroundGeneration
		and (props.subcategoryFilter or categoryInfo).NavigationKey == avatarEditorCategories.Backgrounds
	local v6 = props.items

	if fFlagAXEnableInventorySearch then
		local v7 = props.isSearchActive == true and v5
		v6 = React.useMemo(function()
			if not (v7 and props.items) then
				return props.items
			end

			local result = {}

			for k, item in props.items do
				if
					item.itemId == nil
					or not isPlusExclusiveBackground(item.itemId, item.isPlusExclusive)
				then
					table.insert(result, item)
				end
			end

			return result
		end, { props.items, v7 })
	end

	local v7 = v6 and #v6 == 0
	local fetchStatus = props.fetchStatus
	local fetchUserInventory = props.fetchUserInventory
	local v8 = props.subcategoryFilter ~= nil

	local v9 = v5
		and (not fFlagAXBackgroundsHidePlusUpsellsWhenGuacDisabled or props.showExclusiveWithPlusSection ~= false)

	if fFlagAXEnableInventorySearch and props.isSearchActive then
		v9 = false
	end

	local v10 = not (v7 or v9)
	local v11 = fFlagAXSpawnEffects
		and (props.subcategoryFilter or categoryInfo).NavigationKey == avatarEditorSubcategories.SpawnEffects

	local v12 = fFlagAXSpawnEffectAnalytics and v11

	local v13 = React.useRef(nil)
	local ref2 = React.useRef(nil)

	local v14 = Foundation.Hooks.useTokens()
	local v15 = if fFlagAXEnableInventorySearch then Foundation.Hooks.useTextSizeOffset() else nil
	local state, setState = React.useState(0)
	local v16 = math.max(0, state - v14.Gap.Medium * 2)

	local medium = v14.Gap.Medium

	local metricsForFixedColumns = gridMetrics.getMetricsForFixedColumns(math.max(v16, 0), medium, 4)
	local v17 = gridMetrics.getSmallMetrics(math.max(v16, 0), medium)

	if
		Responsive.useOrientation() == Responsive.BreakpointConfig.Enum.Portrait
		and metricsForFixedColumns.itemsPerRow > v17.itemsPerRow
	then
		v17 = metricsForFixedColumns
	end

	local itemCountForRow = getItemCountForRow(v16 + medium, v17.itemWidth + medium)
	local v18 = if fFlagAXSlotsInventoryLoadableGridView then useStyle() else nil

	local v19 = math.max(itemCountForRow, 1)

	local v20 = useLocalization({
		noItemsFound = "Feature.Catalog.Response.NoItemsFound",
		bodyParts = fFlagAXBodyPartsPillLabel and "Feature.Avatar.Heading.BodyParts" or nil
	})

	local v21 = if fFlagAXSlotsInventoryLoadableGridView then useSelector(fn) else nil
	local v22

	if fFlagAXRecommendedItemsImpressionExposureLogging then
		if
			props.categoryInfo.RecommendationsType == recommendationsType.All
			or props.categoryInfo.RecommendationsType == recommendationsType.None
		then
			v22 = false
		else
			v22 = props.categoryInfo.RecommendationsType ~= recommendationsType.AvatarLooks
		end
	else
		v22 = nil
	end

	if fFlagAXEnableInventorySearch and props.isSearchActive then
		v22 = false
	end

	local v23

	if fFlagAXEditorRecommendedItemsUnifiedImpressions then
		v23 = props.showRecommendedItems

		if v23 then
			v23 = not fFlagAXAvatarTabWidgetRecommendation
				or props.categoryInfo.RecommendationsType ~= recommendationsType.Widget
		end
	end

	if fFlagAXEnableInventorySearch and props.isSearchActive then
		v23 = false
	end

	local ref3 = nil
	local v24

	if fFlagAXItemDetailsIxpExposure then
		local extraImpressionsDetectorExtensions

		if fFlagAXBackgroundGenerationAnalytics then
			extraImpressionsDetectorExtensions = props.extraImpressionsDetectorExtensions
		else
			extraImpressionsDetectorExtensions = nil
		end

		local v25 = useUnifiedEventImpressionsReporter()

		if fFlagAXRecommendedItemsImpressionExposureLogging then
			ref3 = React.useRef(nil)

			local v26 = useUnifiedImpressionExposer(ref3, fStringAXRecommendedItemsExposureLayer)

			local function fn2()
				if v22 then
					if fFlagAXBackgroundGenerationAnalytics and extraImpressionsDetectorExtensions then
						return { v25, v26, table.unpack(extraImpressionsDetectorExtensions) }
					end

					return { v25, v26 }
				elseif fFlagAXBackgroundGenerationAnalytics and extraImpressionsDetectorExtensions then
					return { v25, table.unpack(extraImpressionsDetectorExtensions) }
				else
					return { v25 }
				end
			end

			v24 = React.useMemo(fn2, {
				v25,
				v26,
				v22,
				if fFlagAXBackgroundGenerationAnalytics then extraImpressionsDetectorExtensions else nil
			})
		else
			local function fn2()
				if fFlagAXBackgroundGenerationAnalytics and extraImpressionsDetectorExtensions then
					return { v25, table.unpack(extraImpressionsDetectorExtensions) }
				end

				return { v25 }
			end

			v24 = React.useMemo(fn2, {
				v25,
				if fFlagAXBackgroundGenerationAnalytics then extraImpressionsDetectorExtensions else nil
			})
		end
	end

	React.useEffect(function()
		props.requestImpressionsSignal:fire()
	end, { props.requestImpressionsSignal })

	if module24 then
		useRequestImpressionsOnTagAdded(ref2, props.requestImpressionsSignal)
	end

	if fFlagAXTTIEditorEnableMilestones then
		local ref4 = React.useRef(nil)
		local ref5 = React.useRef(nil)

		React.useEffect(function()
			if fetchStatus == module11.NotStarted then
				ref4.current = props.searchUuid
				fetchUserInventory()
			end
		end, { fetchStatus, fetchUserInventory, props.searchUuid })

		React.useEffect(function()
			if
				editorInventoryTTIMilestoneManager
				and fetchStatus == module11.Done
				and v6 ~= nil
				and #v6 > 0
				and ref4.current == props.searchUuid
				and ref5.current ~= props.searchUuid
			then
				ref5.current = props.searchUuid
				local v25

				if props.thumbnailLatencyStore then
					local thumbnailLatencyStore = props.thumbnailLatencyStore
					local thumbnailMap = thumbnailLatencyStore.getThumbnailMap(false)
					v25 = true

					for k, v27 in v6 do
						local itemId = v27.itemId

						if
							(not fFlagAXBackgroundGeneration or itemId ~= BACKGROUNDS_CREATE_TILE_ID)
							and itemId
							and thumbnailMap[itemId] ~= true
						then
							v25 = false
							break
						end
					end

					thumbnailLatencyStore.startTracking()
				else
					v25 = false
				end

				editorInventoryTTIMilestoneManager.L2.functionallyReady()
				editorInventoryTTIMilestoneManager.endTilesTracking()

				if v25 and props.thumbnailLatencyStore then
					editorInventoryTTIMilestoneManager.L2.surfaceReady()
					props.thumbnailLatencyStore.endTracking()
					editorInventoryTTIMilestoneManager.endThumbnailsTracking()
				end
			end
		end, { v6, props.searchUuid, fetchStatus, props.thumbnailLatencyStore })
	else
		React.useEffect(function()
			if fetchStatus == module11.NotStarted then
				fetchUserInventory()
			end
		end, { fetchStatus, fetchUserInventory })
	end

	React.useEffect(function()
		if ref2.current then
			ref2.current.CanvasPosition = Vector2.new()
		end
	end, { categoryInfo, props.subcategoryFilter })
	local v25

	if fFlagAXSlotsInventoryLoadableGridView then
		v25 = React.useCallback(function(p2, p3, p4)
			return props.renderItem({ item = p2, index = p3, gridInformation = p4 })
		end, { props.renderItem })
	end

	local v26

	if fFlagAXInventoryDurablesExpiredFilter then
		v26 = props.itemTileType or module18.ItemTileType.AvatarEditorTile
	else
		v26 = module18.ItemTileType.AvatarEditorTile
	end

	local v27

	if fFlagAXSlotsInventoryLoadableGridView then
		local useMemo = React.useMemo
		local function fn2()
			local font = v18.Font
			local v28 = font.CaptionBody.RelativeSize * font.BaseSize

			if v17.itemWidth / v28 < module18.MinTileWidthToFontHeightRatio then
				v28 = font.CaptionBody.RelativeSize * font.BaseSize
			end

			local v29 = categoryInfo.ShowName

			if fFlagAXEnableInventorySearch and props.isSearchActive then
				local titleSmall = v14.Typography.TitleSmall
				local v30 = (titleSmall.FontSize + (v15 or 0)) * titleSmall.LineHeight
				v28 = math.ceil(module18.InventorySearchItemTileTitleMaxLines * v30)
				v29 = true
			end

			if fFlagAXInventoryDurablesExpiredFilter then
				local v30 = nil

				if v26 == module18.ItemTileType.AvatarEditorTile then
					if v29 then
						v30 = v28
					end
				elseif v26 == module18.ItemTileType.CatalogItemTile then
					v30 = v28
				end

				return module17.GridItemHeightGetter(v26, v30)
			else
				local gridItemHeightGetter = module17.GridItemHeightGetter
				local avatarEditorTile = module18.ItemTileType.AvatarEditorTile

				if not v29 then
					v28 = nil
				end

				return gridItemHeightGetter(avatarEditorTile, v28)
			end
		end

		local itemWidth = v17.itemWidth
		local showName = categoryInfo.ShowName
		local v29 = if fFlagAXInventoryDurablesExpiredFilter then v26 else nil
		local isSearchActive = if fFlagAXEnableInventorySearch then props.isSearchActive else nil
		local v30 = if fFlagAXEnableInventorySearch then v14 else nil
		v27 = useMemo(fn2, {
			v18,
			itemWidth,
			showName,
			v29,
			isSearchActive,
			v30,
			if fFlagAXEnableInventorySearch then v15 else nil
		})
	end

	if fetchStatus == module11.Failed then
		return React.createElement(emptyState, {
			onActivated = fetchUserInventory,
			text = v20.noItemsFound
		})
	end

	local createElement = React.createElement
	local view = Foundation.View
	local v30

	if v8 then
		local createElement2 = React.createElement
		local view2 = Foundation.View

		local v33 = if fFlagAXBodyPartsPillLabel and categoryInfo.Id == avatarEditorSubcategories.PurchasedCharacters then React.createElement(Foundation.Text, {
			fontStyle = v14.Typography.BodyMedium,
			Text = v20.bodyParts,
			LayoutOrder = 1,
			tag = "padding-small size-30 auto-x"
		}) else nil
		v30 = createElement2(view2, { tag = "size-full-1200 auto-y row align-y-center" }, {
			FiltersPillLabel = v33,
			FiltersPill = React.createElement(module13, {
				categoryInfo = props.categoryInfo,
				LayoutOrder = fFlagAXBodyPartsPillLabel and 2 or nil
			})
		})
	else
		v30 = v8
	end

	local createElement2 = React.createElement
	local view2 = Foundation.View
	local v31 = {
		Size = UDim2.new(1, 0, 1, not v8 and 0 or -v14.Size.Size_1200),
		Position = UDim2.fromOffset(0, not v8 and 0 or v14.Size.Size_1200)
	}

	local createElement3 = React.createElement
	local v34 = {
		Size = UDim2.fromScale(1, 1),
		Position = UDim2.fromScale(0, 0),
		parentAppPage = avatarScreen.AvatarEditor,
		scrollPerformanceIntervalName = 0,
		ScrollingEnabled = 0,
		onCanvasPositionChanged = 0,
		onThresholdReached = 0,
		BackgroundTransparency = 0,
		shouldExtendIntoSafeArea = 0,
		ref = 0
	}

	local v35 = if fFlagAXScrollTelemetryIntegration2 then props.scrollPerformanceIntervalName or module4.InventoryItems else nil
	v34.scrollPerformanceIntervalName = v35

	v34.ScrollingEnabled = props.scrollingEnabled
	v34.onCanvasPositionChanged = props.onCanvasPositionChanged
	v34.onThresholdReached = props.onListEndReached
	v34.BackgroundTransparency = fFlagAXGeneralizeInventoryItemsList and 1 or nil
	v34.shouldExtendIntoSafeArea = { bottom = true }

	v34.ref = ref2
	local children = {
		ListLayout = React.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			Padding = UDim.new(0, v14.Gap.Medium)
		}),
		Padding = React.createElement("UIPadding", {
			PaddingTop = UDim.new(0, v14.Padding.Medium),
			PaddingBottom = UDim.new(0, v14.Size.Size_2500),
			PaddingLeft = UDim.new(0, v14.Size.Size_100),
			PaddingRight = UDim.new(0, v14.Size.Size_50)
		}),
		SpawnEffectsPlusUpsell = v11 and React.createElement(module23, {
			LayoutOrder = -1
		}),
		EmptyPage = 0,
		BackgroundsPlusItemsContainer = 0,
		ItemsGridContainer = 0,
		RecommendedItems = 0,
		LoadMoreButton = 0,
		LoadingBar = 0,
		ImpressionsReporter = 0,
		UnifiedImpressionsReporter = 0
	}

	if v7 then
		local createElement4 = React.createElement
		local v37 = { page = categoryInfo, searchQuery = 0 }

		local v38 = if fFlagAXEnableInventorySearch then props.searchQuery else nil
		v37.searchQuery = v38
		v7 = createElement4(module6, v37)
	end

	children.EmptyPage = v7

	if v9 then
		local createElement4 = React.createElement
		local v37 = { items = v6, containerRef = v13, gridConfig = 0 }

		local v38 = {
			itemsPerRow = v19,
			itemsGap = medium,
			renderItem = props.renderItem,
			getItemHeight = v27,
			screenHeight = 0
		}

		local v39 = if v21 then v21.Y else nil
		v38.screenHeight = v39
		v37.gridConfig = v38
		v9 = createElement4(module22, v37)
	end

	children.BackgroundsPlusItemsContainer = v9

	if v10 then
		local createElement4 = React.createElement
		local view3 = Foundation.View
		local v38

		if fFlagAXBackgroundGeneration then
			local createElement5 = React.createElement
			local v40 = {
				items = v6,
				itemsPerRow = v19,
				itemsGap = medium,
				renderItem = props.renderItem,
				getItemHeight = v27,
				screenHeight = 0,
				totalNumItems = 0,
				gridRef = 0
			}

			local v41 = if v21 then v21.Y else nil
			v40.screenHeight = v41
			v40.totalNumItems = v6 and #v6 or module18.ShimmerCardsToDisplay
			v40.gridRef = v13
			v38 = createElement5(module21, v40)
		elseif fFlagAXSlotsInventoryLoadableGridView then
			v38 = React.createElement(DefaultMetricsGridView, {
				getItemMetrics = gridMetrics.makeCustomMetricsGetter(module19.ItemsGridMetrics),
				items = v6,
				getItemHeight = v27,
				totalNumItems = v6 and #v6 or module18.ShimmerCardsToDisplay,
				renderItem = v25,
				windowHeight = v21.Y,
				ref = v13
			})
		else
			v38 = React.createElement(grid, {
				AutomaticSize = Enum.AutomaticSize.Y,
				itemsPerRow = v19,
				renderItem = props.renderItem,
				items = v6,
				gapVertical = medium,
				gapHorizontal = medium,
				getItemId = function(p2)
					return `{p2.itemId}{v19}`
				end,
				ref = v13
			})
		end

		v10 = createElement4(view3, { tag = "auto-y size-full-0", LayoutOrder = 1 }, {
			ItemsGrid = v38
		})
	end

	children.ItemsGridContainer = v10

	local v36 = props.showRecommendedItems

	if v36 then
		local createElement4 = React.createElement
		local v38 = {
			LayoutOrder = 2,
			categoryInfo = categoryInfo,
			sendShopForMoreAnalytics = props.sendShopForMoreAnalytics,
			itemDetailsPeekViewRefs = props.itemDetailsPeekViewRefs,
			listFrameRef = ref,
			baseRef = 0,
			impressionsTag = 0,
			enableUnifiedImpressions = 0,
			personalizedRecommendationsSurface = 0,
			marketplaceSearchKeyword = 0,
			onMarketplaceSearchNavigated = 0
		}

		if not v22 then
			ref3 = nil
		end

		v38.baseRef = ref3
		local v39 = if v22 then props.impressionsTag else nil
		v38.impressionsTag = v39
		v38.enableUnifiedImpressions = if fFlagAXEditorRecommendedItemsUnifiedImpressions then v23 else nil

		local v41 = if not (fFlagAXEnableInventorySearch and props.isSearchActive or not fFlagAXPersonalizedRecommendationsMenu) then props.personalizedRecommendationsSurface else nil
		v38.personalizedRecommendationsSurface = v41

		local v42 = if fFlagAXEnableInventorySearch and props.isSearchActive then props.searchQuery else nil
		v38.marketplaceSearchKeyword = v42

		local v43 = if fFlagAXEnableInventorySearch and props.isSearchActive then props.onMarketplaceSearchNavigated else nil
		v38.onMarketplaceSearchNavigated = v43
		v36 = createElement4(module10, v38)
	end

	children.RecommendedItems = v36

	local v37 = if props.showLoadMoreButton then React.createElement(module12, {
		onActivated = props.fetchUserInventory,
		LayoutOrder = 3
	}) else nil
	children.LoadMoreButton = v37

	local v38 = if props.fetchStatus == module11.Fetching then React.createElement(
		"Frame",
		{
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, v14.Size.Size_700),
			LayoutOrder = 4
		},
		{ LoadingBar = React.createElement(module14) }
	) else nil
	children.LoadingBar = v38

	children.ImpressionsReporter = React.createElement(module9, {
		parentRef = v13,
		pageFilter = props.impressionsPageFilter,
		onRequestImpressionsSignal = props.requestImpressionsSignal,
		eventContext = module7(),
		eventName = "marketplaceOrganicFELog",
		impressionsTag = props.impressionsTag,
		impressionsSchema = "defaultItem",
		requestId = "",
		surface = impressionEnums.MarketplaceSurfaceType.MARKETPLACE_USER_INVENTORY,
		analyticsMetadata = props.analyticsMetadata,
		searchUuid = props.searchUuid
	})

	local createElement4 = React.createElement
	local tagBasedImpressionsDetector = AvatarExperienceAnalytics.TagBasedImpressionsDetector

	if
		fFlagAXRecommendedItemsImpressionExposureLogging
		or fFlagAXEditorRecommendedItemsUnifiedImpressions and v23
	then
		v13 = ref2
	elseif v12 then
		v13 = ref2
	end

	children.UnifiedImpressionsReporter = createElement4(tagBasedImpressionsDetector, {
		parentRef = v13,
		pageFilter = props.impressionsPageFilter,
		requestImpressionsSignal = props.requestImpressionsSignal,
		extensions = v24
	})
	return createElement(view, {
		tag = fFlagAXGeneralizeInventoryItemsList and "size-full" or "size-full bg-surface-0 padding-x-medium",
		ref = ref,
		onAbsoluteSizeChanged = function(p2)
			setState(p2.AbsoluteSize.X)
		end
	}, {
		PillsContainer = v30,
		ScrollingFrameContainer = createElement2(view2, v31, {
			ItemsScrollingFrame = createElement3(module3, v34, children)
		})
	})
end

return InventoryItemsList
