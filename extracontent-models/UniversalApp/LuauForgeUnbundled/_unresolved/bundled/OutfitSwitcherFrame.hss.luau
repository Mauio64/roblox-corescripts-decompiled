local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local RoactGamepad = require(CorePackages.Packages.RoactGamepad)
local Foundation = require(CorePackages.Packages.Foundation)
local module = require("@luauforge/bundled/hgg")
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local Responsive = require("@game/CorePackages/Workspace/Packages/Responsive")

local module4 = require("@luauforge/bundled/ehk")

require("@luauforge/bundled/hrC")

local fFlagAXOutfitPageRevamp = AvatarExperienceFlags.FFlagAXOutfitPageRevamp
local fFlagAXEditorEnableThumbnailLatencyStore = AvatarExperienceFlags.FFlagAXEditorEnableThumbnailLatencyStore
local grid = module.GridComponents.Grid
local module5 = require("@luauforge/bundled/hst")
local module6 = require("@luauforge/bundled/hsu")

local v5 = if fFlagAXOutfitPageRevamp then require("@luauforge/bundled/hsC") else require("@luauforge/bundled/hsG")

local impressionEnums = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics").Enums.ImpressionEnums

local module7 = require("@luauforge/bundled/hsJ")
local module8 = require("@luauforge/bundled/hsP")
local module9 = require("@luauforge/bundled/hsQ")
local module10 = require("@luauforge/bundled/hsR")
local module11 = require("@luauforge/bundled/hsO")
local module12 = require("@luauforge/bundled/huk")

local tagBasedImpressionsDetector = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics").TagBasedImpressionsDetector

local useUnifiedEventImpressionsReporter = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics").useUnifiedEventImpressionsReporter

local useRequestImpressionsOnTagAdded = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics").useRequestImpressionsOnTagAdded
local appUserLayers = require("@luauforge/bundled/ehn").AppUserLayers
local ixpServiceWrapper = require("@luauforge/bundled/fNf").IXPServiceWrapper

local fFlagAXRecommendedItemsImpressionExposureLogging = AvatarExperienceFlags.FFlagAXRecommendedItemsImpressionExposureLogging
local fFlagAXFixEmptyMakeupLooks = AvatarExperienceFlags.FFlagAXFixEmptyMakeupLooks
local fFlagAXAvatarFoldersEnabled = AvatarExperienceFlags.FFlagAXAvatarFoldersEnabled
local fFlagAXEnableInventorySearch = AvatarExperienceFlags.FFlagAXEnableInventorySearch

local fFlagAXEditorRecommendedItemsUnifiedImpressions = AvatarExperienceFlags.FFlagAXEditorRecommendedItemsUnifiedImpressions
local v6 = game:DefineFastFlag("AXOutfitSwitcherImpressionLogging", false)
	and fFlagAXRecommendedItemsImpressionExposureLogging

local fFlagAXAvatarLooksRecommendationExposureLogging = AvatarExperienceFlags.FFlagAXAvatarLooksRecommendationExposureLogging
local module13 = require("@luauforge/bundled/hsA")
local fFlagAXPersonalizedRecommendationsMenu = AvatarExperienceFlags.FFlagAXPersonalizedRecommendationsMenu
local module14 = require("@luauforge/bundled/hul")

local module15 = require("@luauforge/bundled/hun")
local folderNavigationBar

if fFlagAXAvatarFoldersEnabled then
	folderNavigationBar = require("@luauforge/bundled/heo").Components.FolderNavigationBar
else
	folderNavigationBar = nil
end

local function OutfitSwitcherFrame(props)
	local v7 = Foundation.Hooks.useTokens()
	local v8 = fFlagAXEnableInventorySearch and props.isSearchActive == true

	local v9 = not v8 or props.showMarketplaceSearchResults == true

	local v10 = not (fFlagAXEnableInventorySearch and props.isSearchActive)
	local v11 = RoactGamepad.useRefCache()
	local ref = React.useRef(nil)
	local v12

	if fFlagAXAvatarFoldersEnabled then
		v12 = props.scrollingFrameRef
	elseif fFlagAXRecommendedItemsImpressionExposureLogging then
		v12 = React.useRef(nil)
	end

	local v13 = if not fFlagAXRecommendedItemsImpressionExposureLogging then React.useRef(nil) else nil
	local v14 = module11()

	local v15 = Responsive.useOrientation() == Responsive.Keys.Portrait
	local v16, v17

	if module13 then
		v16 = module14(v14, nil)

		local v18 = useUnifiedEventImpressionsReporter()
		v17 = React.useMemo(function()
			return { module15(ref, v18), table.unpack(props.tagBasedImpressionsDetectorExtensions or {}) }
		end, { v18, props.tagBasedImpressionsDetectorExtensions })

		useRequestImpressionsOnTagAdded(ref, props.requestImpressionsSignal)
	else
		v16 = nil
	end

	if fFlagAXAvatarLooksRecommendationExposureLogging then
		local function fn()
			if v8 then
				return
			end

			if props.outfitType == module4.OutfitTypes.Avatar then
				ixpServiceWrapper:LogFlagLinkedUserLayerExposure(appUserLayers.AvatarExperienceUACustomizeView)
			end
		end

		React.useEffect(fn, { props.outfitType, if fFlagAXEnableInventorySearch then v8 else nil })
	end

	local useCallback = React.useCallback
	local function fn(props2)
		local item = props2.item

		if props.shouldRenderSettingsTile(item) then
			local createElement = React.createElement
			local v19 = {
				itemWidth = props.gridMetrics.itemWidth,
				index = props2.index,
				squareAspectRatio = true,
				outfitType = 0,
				showFolders = 0,
				ref = 0
			}

			local v20 = if fFlagAXOutfitPageRevamp then props.outfitType else nil
			v19.outfitType = v20
			local v21 = if fFlagAXAvatarFoldersEnabled then props.showFolders else nil
			v19.showFolders = v21
			v19.ref = v11[props2.index]
			return createElement(v5, v19)
		else
			local getOnThumbnailLoaded = if fFlagAXEditorEnableThumbnailLatencyStore then props.getOnThumbnailLoaded else nil
			local v18

			if fFlagAXEditorEnableThumbnailLatencyStore and item and getOnThumbnailLoaded then
				v18 = getOnThumbnailLoaded(item)
			end

			local createElement = React.createElement
			local v20 = {
				itemWidth = props.gridMetrics.itemWidth,
				itemId = item,
				index = props2.index,
				ref = v11[props2.index],
				isSelected = props.itemIdsToIsWearing[item],
				hasItemFromCurrentPageEquipped = props.hasItemFromCurrentPageEquipped,
				impressionsTag = props.impressionsTag,
				impressionsSchema = "defaultItem",
				squareAspectRatio = true,
				gridInformation = props2.gridInformation,
				onThumbnailLoaded = 0,
				unifiedCategoryFields = 0
			}

			if not fFlagAXEditorEnableThumbnailLatencyStore then
				v18 = nil
			end

			v20.onThumbnailLoaded = v18
			v20.unifiedCategoryFields = if module13 then v16 else nil
			return createElement(module6, v20)
		end
	end

	local gridMetrics = props.gridMetrics
	local itemIdsToIsWearing = props.itemIdsToIsWearing
	local shouldRenderSettingsTile = props.shouldRenderSettingsTile
	local hasItemFromCurrentPageEquipped = props.hasItemFromCurrentPageEquipped
	local impressionsTag = props.impressionsTag
	local outfitType = if fFlagAXOutfitPageRevamp then props.outfitType else nil

	local getOnThumbnailLoaded = if fFlagAXEditorEnableThumbnailLatencyStore then props.getOnThumbnailLoaded else nil
	local showFolders = if fFlagAXAvatarFoldersEnabled then props.showFolders else nil
	local v20 = useCallback(fn, {
		v11,
		gridMetrics,
		itemIdsToIsWearing,
		shouldRenderSettingsTile,
		hasItemFromCurrentPageEquipped,
		impressionsTag,
		outfitType,
		getOnThumbnailLoaded,
		showFolders,
		if module13 then v16 else nil
	})
	local v21

	if fFlagAXFixEmptyMakeupLooks then
		v21 = React.useCallback(function(p2)
			return p2
		end, {})
	end

	local createElement = React.createElement
	local v23 = {
		onThresholdReached = props.onScrollingFrameThresholdReached,
		onCanvasPositionChanged = props.onCanvasPositionChanged,
		onAbsoluteWindowSizeChanged = props.onAbsoluteSizeChanged,
		scrollPerformanceIntervalName = props.scrollPerformanceIntervalName,
		scrollingFrameRef = 0
	}
	local v24 = if fFlagAXAvatarFoldersEnabled or fFlagAXRecommendedItemsImpressionExposureLogging then v12 else nil
	v23.scrollingFrameRef = v24

	local children = {
		ListLayout = React.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			Padding = UDim.new(0, v7.Gap.Medium)
		}),
		FolderNavigation = 0,
		OutfitSwitcherGridContainer = 0,
		RecommendedItemsContainer = 0,
		ImpressionsReporter = 0,
		UnifiedImpressionsReporter = 0,
		LoadMoreButton = 0
	}

	local v25 = if fFlagAXAvatarFoldersEnabled and props.showFolders and v10 then React.createElement(folderNavigationBar, {
		LayoutOrder = 0
	}) else nil
	children.FolderNavigation = v25

	local createElement2 = React.createElement
	local view = Foundation.View

	local v28 = if v15 then UDim.new(0, v7.Size.Size_400) else UDim.new(0, v7.Size.Size_250)
	local v26 = {
		tag = "auto-xy",
		padding = {
			left = v28,
			right = UDim.new(0, v7.Size.Size_250),
			bottom = UDim.new(0, v7.Size.Size_250),
			top = UDim.new(0, v7.Size.Size_250)
		},
		Size = UDim2.fromScale(1, 0),
		LayoutOrder = 1
	}
	local v30

	if fFlagAXFixEmptyMakeupLooks then
		if #props.itemIds > 0 or fFlagAXEnableInventorySearch and props.isSearchLoading then
			v30 = React.createElement(grid, {
				itemsPerRow = props.gridMetrics.itemsPerRow,
				renderItem = v20,
				items = props.itemIds,
				gapVertical = v7.Size.Size_300,
				gapHorizontal = v7.Size.Size_200,
				getItemId = v21,
				ref = ref
			})
		else
			local createElement3 = React.createElement
			local v32 = {
				page = {
					Title = props.outfitType == module4.OutfitTypes.Makeup and "Feature.Avatar.Label.MakeupLooks" or "Feature.Avatar.Label.Looks"
				},
				searchQuery = 0
			}

			local v33 = if fFlagAXEnableInventorySearch then props.searchQuery else nil
			v32.searchQuery = v33
			v30 = createElement3(module12, v32)
		end
	else
		v30 = React.createElement(grid, {
			itemsPerRow = props.gridMetrics.itemsPerRow,
			renderItem = v20,
			items = props.itemIds,
			gapVertical = v7.Size.Size_300,
			gapHorizontal = v7.Size.Size_200,
			getItemId = function(p2)
				return p2
			end,
			ref = ref
		})
	end

	children.OutfitSwitcherGridContainer = createElement2(view, v26, {
		OutfitSwitcherGrid = v30
	})

	if v9 then
		local createElement3 = React.createElement
		local view2 = Foundation.View
		local v31 = {
			Size = UDim2.fromScale(1, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			padding = {
				left = UDim.new(0, v7.Size.Size_200),
				right = UDim.new(0, v7.Size.Size_200),
				bottom = UDim.new(0, v7.Size.Size_200)
			},
			LayoutOrder = 2
		}

		local createElement4 = React.createElement
		local v34 = {
			categoryInfo = v14,
			itemDetailsPeekViewRefs = v11,
			baseRef = 0,
			listFrameRef = 0,
			impressionsTag = 0,
			enableUnifiedImpressions = 0,
			sendShopForMoreAnalytics = 0,
			personalizedRecommendationsSurface = 0,
			marketplaceSearchKeyword = 0,
			onMarketplaceSearchNavigated = 0
		}

		if v8 then
			v13 = nil
		elseif fFlagAXRecommendedItemsImpressionExposureLogging then
			v13 = props.recommendedItemsRef
		end

		v34.baseRef = v13

		v34.listFrameRef = ref

		local v35 = if not (v8 or not fFlagAXRecommendedItemsImpressionExposureLogging) then props.impressionsTag else nil
		v34.impressionsTag = v35
		local v36 = if v8 and fFlagAXEditorRecommendedItemsUnifiedImpressions then false else nil
		v34.enableUnifiedImpressions = v36

		function v34.sendShopForMoreAnalytics() end

		local v37 = if not (v8 or not fFlagAXPersonalizedRecommendationsMenu) then props.personalizedRecommendationsSurface else nil
		v34.personalizedRecommendationsSurface = v37

		local v38 = if v8 then props.searchQuery else nil
		v34.marketplaceSearchKeyword = v38

		local v39 = if v8 then props.onMarketplaceSearchNavigated else nil
		v34.onMarketplaceSearchNavigated = v39
		v9 = createElement3(view2, v31, {
			RecommendedItems = createElement4(module10, v34)
		})
	end

	children.RecommendedItemsContainer = v9

	children.ImpressionsReporter = React.createElement(module7, {
		parentRef = if v6 then v12 else ref,
		pageFilter = props.impressionsPageFilter,
		onRequestImpressionsSignal = props.requestImpressionsSignal,
		eventContext = module8(),
		eventName = "marketplaceOrganicFELog",
		impressionsTag = props.impressionsTag,
		impressionsSchema = "defaultItem",
		requestId = "",
		surface = impressionEnums.MarketplaceSurfaceType.MARKETPLACE_USER_INVENTORY,
		analyticsMetadata = props.analyticsMetadata,
		searchUuid = props.searchUuid
	})
	local v34

	if fFlagAXRecommendedItemsImpressionExposureLogging then
		local createElement4 = React.createElement
		local v36 = {
			parentRef = v12,
			pageFilter = props.impressionsPageFilter,
			requestImpressionsSignal = props.requestImpressionsSignal,
			extensions = 0
		}

		if not module13 then
			v17 = props.tagBasedImpressionsDetectorExtensions
		end

		v36.extensions = v17
		v34 = createElement4(tagBasedImpressionsDetector, v36)
	elseif module13 then
		v34 = React.createElement(tagBasedImpressionsDetector, {
			parentRef = ref,
			pageFilter = props.impressionsPageFilter,
			requestImpressionsSignal = props.requestImpressionsSignal,
			extensions = v17
		})
	end

	children.UnifiedImpressionsReporter = v34

	local v35 = if props.showLoadMoreButton then React.createElement(module9, {
		onActivated = props.fetchMoreOutfits,
		LayoutOrder = 2
	}) else nil
	children.LoadMoreButton = v35
	return createElement(module5, v23, children)
end

return OutfitSwitcherFrame
