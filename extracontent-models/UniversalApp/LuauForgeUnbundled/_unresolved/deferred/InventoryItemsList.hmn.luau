local CorePackages = game:GetService("CorePackages")

local Foundation = require(CorePackages.Packages.Foundation)
local Responsive = require("@game/CorePackages/Workspace/Packages/Responsive")
local React = require(CorePackages.Packages.React)
local avatarScreen = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Enums.AvatarScreen
require("@luauforge/bundled/fLv")
require("@game/CorePackages/Workspace/Packages/AppCommonLib")
local useLocalization = require("@game/CorePackages/Workspace/Packages/Localization").Hooks.useLocalization
local UIBlox = require(CorePackages.Packages.UIBlox)

local gridMetrics = UIBlox.App.Grid.GridMetrics
local emptyState = UIBlox.App.Indicator.EmptyState
local module2 = require("@luauforge/deferred/gXV")
local grid = module2.GridComponents.Grid
local getItemCountForRow = module2.Utils.getItemCountForRow

local module3 = require("@luauforge/deferred/haC")
local module4 = require("@luauforge/deferred/haw")
require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")
local module5 = require("@luauforge/deferred/hlW")
local module6 = require("@luauforge/deferred/hkB")
local AvatarExperienceAnalytics = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics")
local impressionEnums = AvatarExperienceAnalytics.Enums.ImpressionEnums

local module8 = require("@luauforge/deferred/hkv")
local module9 = require("@luauforge/deferred/hkD")
local module10 = require("@luauforge/bundled/dHA")
local module11 = require("@luauforge/deferred/hkC")

local module12 = require("@luauforge/deferred/hmo")
local module13 = require("@luauforge/bundled/eoW")
require("@luauforge/bundled/dSk")

local useUnifiedEventImpressionsReporter = AvatarExperienceAnalytics.useUnifiedEventImpressionsReporter
local useRequestImpressionsOnTagAdded = AvatarExperienceAnalytics.useRequestImpressionsOnTagAdded
local useSelector = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useSelector

local useUnifiedImpressionExposer = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon").Hooks.useUnifiedImpressionExposer

local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local fFlagAXGeneralizeInventoryItemsList = AvatarExperienceFlags.FFlagAXGeneralizeInventoryItemsList
local fFlagAXSlotsInventoryLoadableGridView = AvatarExperienceFlags.FFlagAXSlotsInventoryLoadableGridView
local useStyle = UIBlox.Core.Style.useStyle
local DefaultMetricsGridView = require("@game/CorePackages/Packages/_Index/UIBlox/UIBlox/App/Grid/DefaultMetricsGridView")
local module16 = require("@luauforge/bundled/fLm")
local module17 = require("@luauforge/bundled/dXd")
require("@luauforge/bundled/dWI")
local module18 = require("@luauforge/bundled/dYw")
local module19 = require("@luauforge/bundled/dWJ")
local recommendationsType = module19.Enums.RecommendationsType
local module20 = require("@luauforge/deferred/hmp")
local BACKGROUNDS_CREATE_TILE_ID = require("@luauforge/deferred/hmq").BACKGROUNDS_CREATE_TILE_ID
local module21 = require("@luauforge/deferred/hmr")
local module22 = require("@luauforge/deferred/hnR")
require("@luauforge/deferred/hnO")
local avatarEditorCategories = module19.Enums.AvatarEditorCategories
local avatarEditorSubcategories = module19.Enums.AvatarEditorSubcategories

local fFlagAXBodyPartsPillLabel = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXBodyPartsPillLabel

local fFlagAXItemDetailsIxpExposure = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXItemDetailsIxpExposure

local fFlagAXInventoryItemsListImpressionLogging = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXInventoryItemsListImpressionLogging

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

local editorInventoryTTIMilestoneManager = require("@luauforge/bundled/gUq").EditorInventoryTTIMilestoneManager

local fFlagAXScrollTelemetryIntegration2 = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagAXScrollTelemetryIntegration2
local module23 = require("@luauforge/deferred/hkm")
local fFlagAXPersonalizedRecommendationsMenu = AvatarExperienceFlags.FFlagAXPersonalizedRecommendationsMenu
require("@luauforge/deferred/hjq")

local function fn(p2)
	return p2.ScreenSize
end

local function InventoryItemsList(props)
	local ref = React.useRef(nil)
	local items = props.items
	local v5 = items and #items == 0
	local categoryInfo = props.categoryInfo
	local fetchStatus = props.fetchStatus
	local fetchUserInventory = props.fetchUserInventory
	local v6 = props.subcategoryFilter ~= nil

	local v7 = fFlagAXBackgroundGeneration

	if v7 then
		if (props.subcategoryFilter or categoryInfo).NavigationKey == avatarEditorCategories.Backgrounds then
			v7 = not fFlagAXBackgroundsHidePlusUpsellsWhenGuacDisabled
				or props.showExclusiveWithPlusSection ~= false
		else
			v7 = false
		end
	end

	local v8 = not (v5 or v7)
	local v9 = fFlagAXSpawnEffects
		and (props.subcategoryFilter or categoryInfo).NavigationKey == avatarEditorSubcategories.SpawnEffects

	local v10 = fFlagAXSpawnEffectAnalytics and v9

	local v11 = React.useRef(nil)
	local ref2 = React.useRef(nil)

	local v12 = Foundation.Hooks.useTokens()
	local state, setState = React.useState(0)
	local v13 = math.max(0, state - v12.Gap.Medium * 2)

	local medium = v12.Gap.Medium

	local metricsForFixedColumns = gridMetrics.getMetricsForFixedColumns(math.max(v13, 0), medium, 4)
	local v14 = gridMetrics.getSmallMetrics(math.max(v13, 0), medium)

	if
		Responsive.useOrientation() == Responsive.BreakpointConfig.Enum.Portrait
		and metricsForFixedColumns.itemsPerRow > v14.itemsPerRow
	then
		v14 = metricsForFixedColumns
	end

	local itemCountForRow = getItemCountForRow(v13 + medium, v14.itemWidth + medium)
	local v15 = if fFlagAXSlotsInventoryLoadableGridView then useStyle() else nil

	local v16 = math.max(itemCountForRow, 1)

	local v17 = useLocalization({
		noItemsFound = "Feature.Catalog.Response.NoItemsFound",
		bodyParts = fFlagAXBodyPartsPillLabel and "Feature.Avatar.Heading.BodyParts" or nil
	})

	local v18 = if fFlagAXSlotsInventoryLoadableGridView then useSelector(fn) else nil
	local v19

	if fFlagAXRecommendedItemsImpressionExposureLogging then
		if
			props.categoryInfo.RecommendationsType == recommendationsType.All
			or props.categoryInfo.RecommendationsType == recommendationsType.None
		then
			v19 = false
		else
			v19 = props.categoryInfo.RecommendationsType ~= recommendationsType.AvatarLooks
		end
	else
		v19 = nil
	end

	local v20

	if fFlagAXEditorRecommendedItemsUnifiedImpressions then
		v20 = props.showRecommendedItems

		if v20 then
			v20 = not fFlagAXAvatarTabWidgetRecommendation
				or props.categoryInfo.RecommendationsType ~= recommendationsType.Widget
		end
	end

	local ref3 = nil
	local v21

	if fFlagAXInventoryItemsListImpressionLogging and fFlagAXItemDetailsIxpExposure then
		local extraImpressionsDetectorExtensions

		if fFlagAXBackgroundGenerationAnalytics then
			extraImpressionsDetectorExtensions = props.extraImpressionsDetectorExtensions
		else
			extraImpressionsDetectorExtensions = nil
		end

		local v22 = useUnifiedEventImpressionsReporter()

		if fFlagAXRecommendedItemsImpressionExposureLogging then
			ref3 = React.useRef(nil)

			local v23 = useUnifiedImpressionExposer(ref3, fStringAXRecommendedItemsExposureLayer)

			local function fn2()
				if v19 then
					if fFlagAXBackgroundGenerationAnalytics and extraImpressionsDetectorExtensions then
						return { v22, v23, table.unpack(extraImpressionsDetectorExtensions) }
					end

					return { v22, v23 }
				elseif fFlagAXBackgroundGenerationAnalytics and extraImpressionsDetectorExtensions then
					return { v22, table.unpack(extraImpressionsDetectorExtensions) }
				else
					return { v22 }
				end
			end

			v21 = React.useMemo(fn2, {
				v22,
				v23,
				v19,
				if fFlagAXBackgroundGenerationAnalytics then extraImpressionsDetectorExtensions else nil
			})
		else
			local function fn2()
				if fFlagAXBackgroundGenerationAnalytics and extraImpressionsDetectorExtensions then
					return { v22, table.unpack(extraImpressionsDetectorExtensions) }
				end

				return { v22 }
			end

			v21 = React.useMemo(fn2, {
				v22,
				if fFlagAXBackgroundGenerationAnalytics then extraImpressionsDetectorExtensions else nil
			})
		end
	end

	React.useEffect(function()
		props.requestImpressionsSignal:fire()
	end, { props.requestImpressionsSignal })

	if module23 then
		useRequestImpressionsOnTagAdded(ref2, props.requestImpressionsSignal)
	end

	if fFlagAXTTIEditorEnableMilestones then
		local ref4 = React.useRef(nil)
		local ref5 = React.useRef(nil)

		React.useEffect(function()
			if fetchStatus == module10.NotStarted then
				ref4.current = props.searchUuid
				fetchUserInventory()
			end
		end, { fetchStatus, fetchUserInventory, props.searchUuid })

		React.useEffect(function()
			if
				editorInventoryTTIMilestoneManager
				and fetchStatus == module10.Done
				and items ~= nil
				and #items > 0
				and ref4.current == props.searchUuid
				and ref5.current ~= props.searchUuid
			then
				ref5.current = props.searchUuid
				local v22

				if props.thumbnailLatencyStore then
					local thumbnailLatencyStore = props.thumbnailLatencyStore
					local thumbnailMap = thumbnailLatencyStore.getThumbnailMap(false)
					v22 = true

					for k, item in items do
						local itemId = item.itemId

						if
							(not fFlagAXBackgroundGeneration or itemId ~= BACKGROUNDS_CREATE_TILE_ID)
							and itemId
							and thumbnailMap[itemId] ~= true
						then
							v22 = false
							break
						end
					end

					thumbnailLatencyStore.startTracking()
				else
					v22 = false
				end

				editorInventoryTTIMilestoneManager.L2.functionallyReady()
				editorInventoryTTIMilestoneManager.endTilesTracking()

				if v22 and props.thumbnailLatencyStore then
					editorInventoryTTIMilestoneManager.L2.surfaceReady()
					props.thumbnailLatencyStore.endTracking()
					editorInventoryTTIMilestoneManager.endThumbnailsTracking()
				end
			end
		end, { items, props.searchUuid, fetchStatus, props.thumbnailLatencyStore })
	else
		React.useEffect(function()
			if fetchStatus == module10.NotStarted then
				fetchUserInventory()
			end
		end, { fetchStatus, fetchUserInventory })
	end

	React.useEffect(function()
		if ref2.current then
			ref2.current.CanvasPosition = Vector2.new()
		end
	end, { categoryInfo, props.subcategoryFilter })
	local v22

	if fFlagAXSlotsInventoryLoadableGridView then
		v22 = React.useCallback(function(p2, p3, p4)
			return props.renderItem({ item = p2, index = p3, gridInformation = p4 })
		end, { props.renderItem })
	end

	local v23

	if fFlagAXInventoryDurablesExpiredFilter then
		v23 = props.itemTileType or module17.ItemTileType.AvatarEditorTile
	else
		v23 = module17.ItemTileType.AvatarEditorTile
	end

	local v24

	if fFlagAXSlotsInventoryLoadableGridView then
		local function fn2()
			local font = v15.Font
			local v25 = font.CaptionBody.RelativeSize * font.BaseSize

			if v14.itemWidth / v25 < module17.MinTileWidthToFontHeightRatio then
				v25 = font.CaptionBody.RelativeSize * font.BaseSize
			end

			if fFlagAXInventoryDurablesExpiredFilter then
				local v26 = nil

				if v23 == module17.ItemTileType.AvatarEditorTile then
					if categoryInfo.ShowName then
						v26 = v25
					end
				elseif v23 == module17.ItemTileType.CatalogItemTile then
					v26 = v25
				end

				return module16.GridItemHeightGetter(v23, v26)
			else
				local gridItemHeightGetter = module16.GridItemHeightGetter
				local avatarEditorTile = module17.ItemTileType.AvatarEditorTile

				if not categoryInfo.ShowName then
					v25 = nil
				end

				return gridItemHeightGetter(avatarEditorTile, v25)
			end
		end

		v24 = React.useMemo(fn2, {
			v15,
			v14.itemWidth,
			categoryInfo.ShowName,
			if fFlagAXInventoryDurablesExpiredFilter then v23 else nil
		})
	end

	if fetchStatus == module10.Failed then
		return React.createElement(emptyState, {
			onActivated = fetchUserInventory,
			text = v17.noItemsFound
		})
	end

	local createElement = React.createElement
	local view = Foundation.View
	local v27

	if v6 then
		local createElement2 = React.createElement
		local view2 = Foundation.View

		local v30 = if fFlagAXBodyPartsPillLabel and categoryInfo.Id == avatarEditorSubcategories.PurchasedCharacters then React.createElement(Foundation.Text, {
			fontStyle = v12.Typography.BodyMedium,
			Text = v17.bodyParts,
			LayoutOrder = 1,
			tag = "padding-small size-30 auto-x"
		}) else nil
		v27 = createElement2(view2, { tag = "size-full-1200 auto-y row align-y-center" }, {
			FiltersPillLabel = v30,
			FiltersPill = React.createElement(module12, {
				categoryInfo = props.categoryInfo,
				LayoutOrder = fFlagAXBodyPartsPillLabel and 2 or nil
			})
		})
	else
		v27 = v6
	end

	local createElement2 = React.createElement
	local view2 = Foundation.View
	local v28 = {
		Size = UDim2.new(1, 0, 1, not v6 and 0 or -v12.Size.Size_1200),
		Position = UDim2.fromOffset(0, not v6 and 0 or v12.Size.Size_1200)
	}

	local createElement3 = React.createElement
	local v31 = {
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

	local v32 = if fFlagAXScrollTelemetryIntegration2 then props.scrollPerformanceIntervalName or module4.InventoryItems else nil
	v31.scrollPerformanceIntervalName = v32

	v31.ScrollingEnabled = props.scrollingEnabled
	v31.onCanvasPositionChanged = props.onCanvasPositionChanged
	v31.onThresholdReached = props.onListEndReached
	v31.BackgroundTransparency = fFlagAXGeneralizeInventoryItemsList and 1 or nil
	v31.shouldExtendIntoSafeArea = { bottom = true }

	v31.ref = ref2
	local v33 = {
		ListLayout = React.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			Padding = UDim.new(0, v12.Gap.Medium)
		}),
		Padding = React.createElement("UIPadding", {
			PaddingTop = UDim.new(0, v12.Padding.Medium),
			PaddingBottom = UDim.new(0, v12.Size.Size_2500),
			PaddingLeft = UDim.new(0, v12.Size.Size_100),
			PaddingRight = UDim.new(0, v12.Size.Size_50)
		}),
		SpawnEffectsPlusUpsell = v9 and React.createElement(module22, {
			LayoutOrder = -1
		}),
		EmptyPage = v5 and React.createElement(module5, { page = categoryInfo }),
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
		local v35 = { items = items, containerRef = v11, gridConfig = 0 }

		local v36 = {
			itemsPerRow = v16,
			itemsGap = medium,
			renderItem = props.renderItem,
			getItemHeight = v24,
			screenHeight = 0
		}

		local v37 = if v18 then v18.Y else nil
		v36.screenHeight = v37
		v35.gridConfig = v36
		v7 = createElement4(module21, v35)
	end

	v33.BackgroundsPlusItemsContainer = v7

	if v8 then
		local createElement4 = React.createElement
		local view3 = Foundation.View
		local v36

		if fFlagAXBackgroundGeneration then
			local createElement5 = React.createElement
			local v38 = {
				items = items,
				itemsPerRow = v16,
				itemsGap = medium,
				renderItem = props.renderItem,
				getItemHeight = v24,
				screenHeight = 0,
				totalNumItems = 0,
				gridRef = 0
			}

			local v39 = if v18 then v18.Y else nil
			v38.screenHeight = v39
			v38.totalNumItems = items and #items or module17.ShimmerCardsToDisplay
			v38.gridRef = v11
			v36 = createElement5(module20, v38)
		elseif fFlagAXSlotsInventoryLoadableGridView then
			v36 = React.createElement(DefaultMetricsGridView, {
				getItemMetrics = gridMetrics.makeCustomMetricsGetter(module18.ItemsGridMetrics),
				items = items,
				getItemHeight = v24,
				totalNumItems = items and #items or module17.ShimmerCardsToDisplay,
				renderItem = v22,
				windowHeight = v18.Y,
				ref = v11
			})
		else
			v36 = React.createElement(grid, {
				AutomaticSize = Enum.AutomaticSize.Y,
				itemsPerRow = v16,
				renderItem = props.renderItem,
				items = items,
				gapVertical = medium,
				gapHorizontal = medium,
				getItemId = function(p2)
					return `{p2.itemId}{v16}`
				end,
				ref = v11
			})
		end

		v8 = createElement4(view3, { tag = "auto-y size-full-0", LayoutOrder = 1 }, {
			ItemsGrid = v36
		})
	end

	v33.ItemsGridContainer = v8

	local v34 = props.showRecommendedItems

	if v34 then
		local createElement4 = React.createElement
		local v36 = {
			LayoutOrder = 2,
			categoryInfo = categoryInfo,
			sendShopForMoreAnalytics = props.sendShopForMoreAnalytics,
			itemDetailsPeekViewRefs = props.itemDetailsPeekViewRefs,
			listFrameRef = ref,
			baseRef = 0,
			impressionsTag = 0,
			enableUnifiedImpressions = 0,
			personalizedRecommendationsSurface = 0
		}

		if not v19 then
			ref3 = nil
		end

		v36.baseRef = ref3
		local v37 = if v19 then props.impressionsTag else nil
		v36.impressionsTag = v37
		v36.enableUnifiedImpressions = if fFlagAXEditorRecommendedItemsUnifiedImpressions then v20 else nil

		local v39 = if fFlagAXPersonalizedRecommendationsMenu then props.personalizedRecommendationsSurface else nil
		v36.personalizedRecommendationsSurface = v39
		v34 = createElement4(module9, v36)
	end

	v33.RecommendedItems = v34

	local v35 = if props.showLoadMoreButton then React.createElement(module11, {
		onActivated = props.fetchUserInventory,
		LayoutOrder = 3
	}) else nil
	v33.LoadMoreButton = v35

	local v36 = if props.fetchStatus == module10.Fetching then React.createElement(
		"Frame",
		{
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, v12.Size.Size_700),
			LayoutOrder = 4
		},
		{ LoadingBar = React.createElement(module13) }
	) else nil
	v33.LoadingBar = v36

	v33.ImpressionsReporter = React.createElement(module8, {
		parentRef = v11,
		pageFilter = props.impressionsPageFilter,
		onRequestImpressionsSignal = props.requestImpressionsSignal,
		eventContext = module6(),
		eventName = "marketplaceOrganicFELog",
		impressionsTag = props.impressionsTag,
		impressionsSchema = "defaultItem",
		requestId = "",
		surface = impressionEnums.MarketplaceSurfaceType.MARKETPLACE_USER_INVENTORY,
		analyticsMetadata = props.analyticsMetadata,
		searchUuid = props.searchUuid
	})
	local v37

	if fFlagAXInventoryItemsListImpressionLogging then
		local createElement4 = React.createElement
		local tagBasedImpressionsDetector = AvatarExperienceAnalytics.TagBasedImpressionsDetector

		if
			fFlagAXRecommendedItemsImpressionExposureLogging
			or fFlagAXEditorRecommendedItemsUnifiedImpressions and v20
		then
			v11 = ref2
		elseif v10 then
			v11 = ref2
		end

		v37 = createElement4(tagBasedImpressionsDetector, {
			parentRef = v11,
			pageFilter = props.impressionsPageFilter,
			requestImpressionsSignal = props.requestImpressionsSignal,
			extensions = v21
		})
	end

	v33.UnifiedImpressionsReporter = v37
	return createElement(view, {
		tag = fFlagAXGeneralizeInventoryItemsList and "size-full" or "size-full bg-surface-0 padding-x-medium",
		ref = ref,
		onAbsoluteSizeChanged = function(p2)
			setState(p2.AbsoluteSize.X)
		end
	}, {
		PillsContainer = v27,
		ScrollingFrameContainer = createElement2(view2, v28, {
			ItemsScrollingFrame = createElement3(module3, v31, v33)
		})
	})
end

return InventoryItemsList
