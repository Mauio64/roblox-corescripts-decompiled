local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local useSelector = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useSelector
local useDispatch = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useDispatch
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState
local SignalsReact2 = require(CorePackages.Packages.SignalsReact)
local RoactGamepad = require(CorePackages.Packages.RoactGamepad)
local performFetch = require("@game/CorePackages/Workspace/Packages/Http").PerformFetch
local useNavigation = require("@game/CorePackages/Workspace/Packages/Navigation").useNavigation
local useAvatarRoute = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").AvatarRoute.Hooks.useAvatarRoute
local signal = require("@game/CorePackages/Workspace/Packages/AppCommonLib").Signal
local module = require("@luauforge/bundled/fRd")
local inventoryFilters = module.Enums.InventoryFilters
local inventoryItemType = module.Enums.InventoryItemType
local useSlotBasedEditorContext = module.Context.useSlotBasedEditorContext
local useAvatarEditorStores = module.Context.useAvatarEditorStores
local useAvatarSaveContext = require("@luauforge/bundled/hbv").Context.useAvatarSaveContext

local recommendationsType = require("@luauforge/bundled/egQ").Enums.RecommendationsType
local module2 = require("@luauforge/bundled/haw")
local module3 = require("@luauforge/bundled/fRy")
local module4 = require("@luauforge/bundled/fQU")
require("@luauforge/bundled/eaM")
local module5 = require("@luauforge/bundled/hsn")
local module6 = require("@luauforge/bundled/hwk")
local module7 = require("@luauforge/bundled/dJH")
local module8 = require("@luauforge/bundled/eyY")
local module9 = require("@luauforge/bundled/huz")

local module10 = require("@luauforge/bundled/huy")
local module11 = require("@luauforge/bundled/hwl")
local useInventorySearchQuery = module.Hooks.useInventorySearchQuery
local getActiveInventoryStore = module.Utils.getActiveInventoryStore
local getInventorySearchFetchKey = module.Utils.getInventorySearchFetchKey
local module12 = require("@luauforge/bundled/fRT")
local module13 = require("@luauforge/bundled/eAF")
local module14 = require("@luauforge/bundled/fOP")

local module15 = require("@luauforge/bundled/hsp")

local fFlagAXAvatarEditorStoresContext = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXAvatarEditorStoresContext
require("@luauforge/bundled/hgg")

local module16 = require("@luauforge/bundled/hwm")
local module17 = require("@luauforge/bundled/hsV")
require("@luauforge/bundled/huB")
require("@luauforge/bundled/hwc")
local module18 = require("@luauforge/bundled/hwq")
local module19 = require("@luauforge/bundled/hws")
local module20 = require("@luauforge/bundled/hwt")
local module21 = require("@luauforge/bundled/ehr")
local module22 = require("@luauforge/bundled/ehk")

local catalogItemCardStatusIconTypeEnum = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon").Components.CatalogItemCard.CatalogItemCardStatusIconTypeEnum

local useAdaptiveScrolling = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon").Hooks.useAdaptiveScrolling
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local fFlagAXAddInventoryItemsListProps = AvatarExperienceFlags.FFlagAXAddInventoryItemsListProps
local fIntAXDefaultInventoryPageSize = AvatarExperienceFlags.FIntAXDefaultInventoryPageSize
local module24 = require("@luauforge/bundled/ekl")
local fFlagAXInventoryDurablesExpiredFilter = AvatarExperienceFlags.FFlagAXInventoryDurablesExpiredFilter
local fFlagAXTTIEditorEnableMilestones = AvatarExperienceFlags.FFlagAXTTIEditorEnableMilestones
local fFlagAXRefetchInventoryOnUpdate = AvatarExperienceFlags.FFlagAXRefetchInventoryOnUpdate
local fFlagAXEditorEnableThumbnailLatencyStore = AvatarExperienceFlags.FFlagAXEditorEnableThumbnailLatencyStore
local fFlagAXBackgroundGeneration = AvatarExperienceFlags.FFlagAXBackgroundGeneration
local fFlagAXBackgroundGenerationAnalytics = AvatarExperienceFlags.FFlagAXBackgroundGenerationAnalytics
local fFlagAXSpawnEffectAnalytics = AvatarExperienceFlags.FFlagAXSpawnEffectAnalytics
local fFlagAXSpawnEffects = AvatarExperienceFlags.FFlagAXSpawnEffects
local fFlagAXSpawnEffectTilesForSubscribers = AvatarExperienceFlags.FFlagAXSpawnEffectTilesForSubscribers
local v5 = fFlagAXBackgroundGeneration or fFlagAXSpawnEffects

local fFlagAXBackgroundsHidePlusUpsellsWhenGuacDisabled = AvatarExperienceFlags.FFlagAXBackgroundsHidePlusUpsellsWhenGuacDisabled

local fFlagAXBackgroundsHideCreateTileWithoutAiEntitlement = AvatarExperienceFlags.FFlagAXBackgroundsHideCreateTileWithoutAiEntitlement
local module25 = require("@luauforge/bundled/hsA")
local fFlagAXPersonalizedRecommendationsMenu = AvatarExperienceFlags.FFlagAXPersonalizedRecommendationsMenu
local module26 = require("@luauforge/bundled/hrE")
local fFlagAXEnableInventorySearch = AvatarExperienceFlags.FFlagAXEnableInventorySearch
local module27 = require("@luauforge/bundled/hul")
local module28 = require("@luauforge/bundled/hrD")

local module29 = require("@luauforge/bundled/hsq")

local editorInventoryTTIMilestoneManager = require("@luauforge/bundled/hcB").EditorInventoryTTIMilestoneManager
local module30 = require("@luauforge/bundled/huH")
require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics")

local frozen = table.freeze({
	module30.BackgroundsPlusAnalytics.reportVisibleUpsellImpression,
	module30.BackgroundGenerationAnalytics.reportVisibleCreateTileImpression
})

local function getPlusImpressionsDetectorExtensions()
	local clone = table.clone(frozen)
	table.insert(clone, module30.SpawnEffectsPlusAnalytics.reportVisibleUpsellImpression)
	return table.freeze(clone)
end

local v6

if fFlagAXSpawnEffectAnalytics then
	local clone = table.clone(frozen)
	table.insert(clone, module30.SpawnEffectsPlusAnalytics.reportVisibleUpsellImpression)
	v6 = table.freeze(clone)
else
	v6 = frozen
end

local function selectCurrentOwnedItemIdToIsWearing(p2)
	return module10(p2, (module3.selectAssetTypeKey(p2)))
end

local function selectAnalyticsMetadata(p2)
	return p2.AvatarExperience.AnalyticsMetadata
end

local function isWearingSearchResult(p2, p3): boolean
	if p3.itemId == nil or p3.inventoryItemType == nil then
		return false
	end

	return p2[module11.getSearchResultKey(p3.inventoryItemType, p3.itemId)] == true
end

local function useInventoryItemsListProps(data, showExclusiveWithPlusSection, p2)
	local ref = React.useRef(nil)
	local v7 = RoactGamepad.useRefCache()
	local v8 = useDispatch()
	local v9 = useNavigation()
	local v10 = useAvatarRoute()
	local v11 = module13(module8)
	local v12 = module13(module2)
	local v13 = useAvatarSaveContext()

	local v14 = SignalsReact2.useSignalState(v13.getLastSuccessfullySavedStateSignal)
	local v15

	if fFlagAXPersonalizedRecommendationsMenu then
		v15 = module26.useVisibleEntryPointSurface(module26.EntryPointSurface.AvatarCustomize)
	end

	local v16 = useAdaptiveScrolling()
	local v17 = if fFlagAXEnableInventorySearch then Foundation.Hooks.useTokens() else nil
	local v18 = not (v16 and v16.scrollingEnabledBinding) or v16.scrollingEnabledBinding

	local v19 = nil
	local v20 = nil

	if fFlagAXAvatarEditorStoresContext then
		v19 = useAvatarEditorStores()
	else
		v20 = useSlotBasedEditorContext()
		assert(v20, "InventoryItemsList must be used within a SlotBasedEditorContextProvider")
	end

	local key = v10.current.key
	local v21 = module7.ImpressionsEvents.AvatarItems .. (not key and "" or string.gsub(key, "[-{}]", ""))

	local v22 = module14(function(p3)
		return p3.getEnableContinuousLoad()
	end)

	local v23 = React.useMemo(function()
		return signal.new()
	end, {})

	local v24 = useSelector(module4.getAvatarEditorCategoryInfoFromState)
	local v25 = useSelector(module4.getAvatarEditorSubcategoryFilterFromState)

	if fFlagAXAddInventoryItemsListProps then
		v24 = data.categoryInfo
		v25 = data.subcategoryFilter
	end

	local v26 = v25 or v24

	local v27 = if module25 then module27(v24, v25) else nil

	local v28 = useSelector(selectCurrentOwnedItemIdToIsWearing)
	local v29 = useSelector(selectAnalyticsMetadata)
	local v30

	if fFlagAXEnableInventorySearch and fFlagAXAvatarEditorStoresContext then
		v30 = useInventorySearchQuery()

		if v30 == "" then
			v30 = nil
		end
	else
		v30 = nil
	end

	local v31 = v30 ~= nil
	local v32

	if fFlagAXAvatarEditorStoresContext then
		v32 = v19.categoryInventoryStores[v26.NavigationKey]
	else
		v32 = v20.categoryInventoryStores[v26.NavigationKey]
	end

	local v33 = v32

	if v31 and v19 then
		v32 = getActiveInventoryStore(v19, v26.NavigationKey, true)
	end

	local v34 = v26.SearchUuid

	if fFlagAXEnableInventorySearch then
		local v35 = useSignalState(v32.getSearchUuid)

		if v31 then
			v34 = getInventorySearchFetchKey(v26.SearchUuid, v35)
		end
	end

	local v36 = useSelector((React.useCallback(function(p3)
		return performFetch.GetStatus(p3, v34)
	end, { v34 })))
	local sortAndFiltersStore

	if fFlagAXInventoryDurablesExpiredFilter then
		if fFlagAXAvatarEditorStoresContext then
			sortAndFiltersStore = v19.sortAndFiltersStore
		else
			sortAndFiltersStore = v20.sortAndFiltersStore
		end
	else
		sortAndFiltersStore = nil
	end

	local v37

	if fFlagAXInventoryDurablesExpiredFilter then
		v37 = useSignalState(sortAndFiltersStore.getSortAndFilters)
	end

	local v38

	if fFlagAXInventoryDurablesExpiredFilter then
		v38 = v37.filter == inventoryFilters.Expired
	else
		v38 = nil
	end

	if v31 then
		v38 = false
	end

	local v39 = nil

	if fFlagAXAvatarEditorStoresContext and fFlagAXEditorEnableThumbnailLatencyStore then
		local thumbnailLatencyStores = v19.thumbnailLatencyStores

		if thumbnailLatencyStores then
			v39 = thumbnailLatencyStores[v26.NavigationKey]
		end
	elseif fFlagAXEditorEnableThumbnailLatencyStore and not fFlagAXAvatarEditorStoresContext and v20 then
		local thumbnailLatencyStores = v20.thumbnailLatencyStores

		if thumbnailLatencyStores then
			v39 = thumbnailLatencyStores[v26.NavigationKey]
		end
	end

	if fFlagAXEditorEnableThumbnailLatencyStore then
		module29(v39)
	end

	if not fFlagAXBackgroundsHidePlusUpsellsWhenGuacDisabled then
		showExclusiveWithPlusSection = nil
	end

	if not fFlagAXBackgroundsHideCreateTileWithoutAiEntitlement then
		p2 = nil
	end

	local v42

	if fFlagAXInventoryDurablesExpiredFilter then
		v42 = sortAndFiltersStore
	elseif fFlagAXAvatarEditorStoresContext then
		v42 = v19.sortAndFiltersStore
	else
		v42 = v20.sortAndFiltersStore
	end

	local v43 = if fFlagAXEnableInventorySearch then v31 else nil
	local v44 = module18(v32, v26, v42, showExclusiveWithPlusSection, p2, v43)
	local v45

	if fFlagAXSpawnEffects then
		local navigationKey = v26.NavigationKey

		local name = v10.opaque.name
		local v48 = if fFlagAXEnableInventorySearch then v31 else nil
		v45 = module20(v44, navigationKey, v38, v12, name, v48)

		v44 = v45.items
	else
		v45 = nil
	end

	local v46

	if fFlagAXEnableInventorySearch then
		local v47 = useSignalState(v32.getItems)
		v46 = useSelector((React.useCallback(function(p3)
			if v31 then
				return module11.selectSearchResultIsWearing(p3, v47, v26)
			end

			return nil
		end, { v31, v47, v26 })))
	else
		v46 = nil
	end

	if v5 then
		local v47 = useSelector(function(p3)
			return p3.AvatarExperience.Common.AssetInfos
		end)

		local v48 = React.useMemo(function()
			return module19.getDetailsFetchKeyForCategory(v26.NavigationKey, v44, v47)
		end, { v44, v47, v26.NavigationKey })
		local v49 = React.useMemo(function()
			return module19.getItemsFromDetailsFetchKey(v48)
		end, { v48 })

		React.useEffect(function()
			module19.dispatchDetailsFetchIfNeeded(v8, v11, v49)
		end, { v49, v8, v11 })
	end

	local v47 = useSignalState(v32.getHasReachedLastPage)
	local v48 = useSignalState(v32.getSearchUuid)

	local v49 = React.useCallback(function(p3)
		v23:fire()

		if data and data.onContentScroll then
			data.onContentScroll(p3)
		end

		if v16 and v16.onCanvasYChanged then
			v16.onCanvasYChanged(p3.CanvasPosition.Y)
		end
	end, { v16, data })

	if module24() then
		React.useEffect(function()
			v8(module6(v11))
		end, { v14, v8 })
	end

	local v50

	if module15() then
		local useCallback = React.useCallback
		local function fn()
			if not v32.getHasReachedLastPage(false) then
				local v57 = if not (fFlagAXAddInventoryItemsListProps and data and data.disableSortsAndFilters) then sortAndFiltersStore else nil
				v8(module5(v11, v26, nil, v32, v57, fFlagAXTTIEditorEnableMilestones and true or nil, v30))

				if fFlagAXTTIEditorEnableMilestones and editorInventoryTTIMilestoneManager then
					local v58 = not (v24.Subcategory == nil) and v24.Category ~= nil

					local name = if v58 then module4.getAvatarEditorCategoryInfo(v24.Category, nil).Name else v24.Name
					local updateMetadata = editorInventoryTTIMilestoneManager.updateMetadata

					local v60 = if v58 then v24.Name else nil
					updateMetadata({
						category = name,
						subcategory = v60,
						page = v10.current.name,
						opaquePage = v10.opaque.name
					})
				end
			end
		end

		local v53 = if fFlagAXEditorEnableThumbnailLatencyStore then v39 else nil
		local v54 = if fFlagAXEditorEnableThumbnailLatencyStore then data else nil
		local name = if fFlagAXTTIEditorEnableMilestones then v24.Name else nil
		local category = if fFlagAXTTIEditorEnableMilestones then v24.Category else nil
		local v55 = if fFlagAXTTIEditorEnableMilestones then v24.Subcategory else nil
		v50 = useCallback(fn, {
			v8,
			v11,
			v26,
			v32,
			sortAndFiltersStore,
			v53,
			v54,
			name,
			category,
			v55,
			v30
		})
	else
		local useCallback = React.useCallback
		local function fn()
			if not v32.getHasReachedLastPage(false) then
				v8(module5(v11, v26, nil, v32, nil, fFlagAXTTIEditorEnableMilestones and true or nil, v30))

				if fFlagAXTTIEditorEnableMilestones and editorInventoryTTIMilestoneManager then
					local v51 = not (v24.Subcategory == nil) and v24.Category ~= nil

					local name = if v51 then module4.getAvatarEditorCategoryInfo(v24.Category, nil).Name else v24.Name
					local updateMetadata = editorInventoryTTIMilestoneManager.updateMetadata

					local v53 = if v51 then v24.Name else nil
					updateMetadata({
						category = name,
						subcategory = v53,
						page = v10.current.name,
						opaquePage = v10.opaque.name
					})
				end
			end
		end

		local v53 = if fFlagAXEditorEnableThumbnailLatencyStore then v39 else nil
		local name = if fFlagAXTTIEditorEnableMilestones then v24.Name else nil
		local category = if fFlagAXTTIEditorEnableMilestones then v24.Category else nil
		local v54 = if fFlagAXTTIEditorEnableMilestones then v24.Subcategory else nil
		v50 = useCallback(fn, {
			v8,
			v11,
			v26,
			v32,
			v53,
			name,
			category,
			v54,
			v30
		})
	end

	if fFlagAXRefetchInventoryOnUpdate then
		local searchUuid = v26.SearchUuid

		if not v31 then
			v33 = nil
		end

		module28(searchUuid, v32, v50, v33)
	end

	local ref2 = if fFlagAXEditorEnableThumbnailLatencyStore then React.useRef({}) else nil
	local v51

	if fFlagAXEditorEnableThumbnailLatencyStore and ref2 then
		v51 = React.useCallback(function(p3)
			if v39 == nil then
				return nil
			end

			local current = ref2.current
			local v52 = current[p3]

			if v52 then
				return v52
			end

			local v53 = v39
			local function fn(p4)
				v53.setThumbnailLoaded(p3)
			end
			current[p3] = fn
			return fn
		end, { v39 })
	else
		v51 = nil
	end

	local function renderItem(props, p3)
		if fFlagAXAddInventoryItemsListProps and data and data.renderItem then
			return data.renderItem(props, {
				ownedItemIdToIsWearing = v28,
				gridRef = ref,
				itemDetailsPeekViewRefs = v7,
				impressionsTag = v21
			})
		end

		if fFlagAXInventoryDurablesExpiredFilter and v38 and props.item.itemId then
			local v52 = props.gridInformation
				and {
					gridPositionRow = props.gridInformation.row,
					gridPositionColumn = props.gridInformation.column
				}
				or nil
			local v53

			if props.item.inventoryItemType == inventoryItemType.Asset then
				v53 = module22.ItemType.Asset
			else
				v53 = module22.ItemType.Bundle
			end

			local createElement = React.createElement
			local v55 = {
				itemId = props.item.itemId,
				itemType = v53,
				index = props.index,
				analyticsItemCountPerPage = fIntAXDefaultInventoryPageSize,
				analyticsContext = module21.AnalyticsContext.AvatarEditorExpiredItem,
				itemDetailsPeekViewRefs = v7,
				resultsListRef = ref,
				gridInformation = v52,
				impressionsTag = v21,
				impressionsSchema = "defaultItem",
				impressionsId = props.item.itemId,
				impressionsCategory = v24.Name,
				impressionsSubcategory = 0,
				isTitleVisible = true,
				isPriceVisible = true,
				itemStatusOverride = 0,
				isCreatorNameVisible = true,
				isOrganic = true
			}
			local v56 = if v25 then v25.Name else nil
			v55.impressionsSubcategory = v56

			v55.itemStatusOverride = {
				type = "icon",
				iconType = catalogItemCardStatusIconTypeEnum.Durable
			}
			return createElement(module17, v55)
		else
			local itemId = props.item.itemId

			if fFlagAXEditorEnableThumbnailLatencyStore and v39 and itemId then
				v39.appendThumbnail(itemId)
			end

			local v52 = not (itemId == nil) and v28[itemId]
			local v53 = not v24.ShowName
			local inventorySearchItemTileTitleMaxLines, titleSmall

			if fFlagAXEnableInventorySearch and v46 then
				local v54 = v46
				local item = props.item

				if item.itemId == nil or item.inventoryItemType == nil then
					v52 = false
				else
					v52 = v54[module11.getSearchResultKey(item.inventoryItemType, item.itemId)] == true
				end

				v53 = false
				inventorySearchItemTileTitleMaxLines = module22.InventorySearchItemTileTitleMaxLines

				if v17 then
					titleSmall = v17.Typography.TitleSmall
				end
			end

			local createElement = React.createElement
			local v55 = {
				inventoryItemType = props.item.inventoryItemType,
				itemId = itemId,
				isSelected = v52,
				resultsListRef = ref,
				itemDetailsPeekViewRefs = v7,
				gridInformation = props.gridInformation,
				impressionsTag = v21,
				hideName = v53,
				titleMaxLines = 0,
				titleTextSize = 0,
				impressionsSchema = "defaultItem",
				unifiedCategoryFields = 0,
				availabilityStatus = 0,
				onThumbnailLoaded = 0,
				onPlusExclusiveActivated = 0,
				plus = 0,
				onUpsellActivated = 0,
				isSpawnEffectGrantPending = 0
			}

			if not fFlagAXEnableInventorySearch then
				inventorySearchItemTileTitleMaxLines = nil
			end

			v55.titleMaxLines = inventorySearchItemTileTitleMaxLines

			if not fFlagAXEnableInventorySearch then
				titleSmall = nil
			end

			v55.titleTextSize = titleSmall

			v55.unifiedCategoryFields = if module25 then v27 else nil
			v55.availabilityStatus = props.item.availabilityStatus

			local v57 = if fFlagAXEditorEnableThumbnailLatencyStore and itemId and v51 then v51(itemId) else nil
			v55.onThumbnailLoaded = v57

			local v58 = if fFlagAXBackgroundGeneration and p3 then p3.onPlusExclusiveActivated else nil
			v55.onPlusExclusiveActivated = v58

			local v59 = if fFlagAXBackgroundGenerationAnalytics and fFlagAXBackgroundGeneration and p3 then p3.plus else nil
			v55.plus = v59

			local v60 = if v45 then v45.getUpsell(itemId) else nil
			v55.onUpsellActivated = v60

			local v61 = if fFlagAXSpawnEffectTilesForSubscribers and v45 and v45.isGrantPendingTile then v45.isGrantPendingTile(itemId) else nil
			v55.isSpawnEffectGrantPending = v61
			return createElement(module16, v55)
		end
	end

	local v52 = React.useCallback(function()
		v8(module9(v12))
	end, { v8, v12 })
	local v53

	if fFlagAXEnableInventorySearch then
		v53 = React.useCallback(function()
			if v19 and v19.inventorySearchStore then
				v19.inventorySearchStore.clearQuery()
			end
		end, { v19 })
	end

	local v54 = React.useCallback(function(): boolean
		return key == v9.state.key
	end, { key, v9.state.key })
	local v55

	if fFlagAXAddInventoryItemsListProps then
		v55 = data and data.showRecommendedItems and v24.RecommendationsType
	else
		v55 = v24.RecommendationsType
	end

	if v55 then
		v55 = not (v24.RecommendationsType == recommendationsType.None) and v47
	end

	local v57 = not v22 and not v47 and v36 ~= module12.Fetching

	local v58 = if v22 and not v47 and v36 ~= module12.Fetching then v50 else nil
	local catalogItemTile

	if fFlagAXInventoryDurablesExpiredFilter and v38 and v44 and #v44 > 0 and v44[1].itemId ~= nil then
		catalogItemTile = module22.ItemTileType.CatalogItemTile
	end

	local v59 = if fFlagAXBackgroundGenerationAnalytics then v6 else nil
	local v60 = {
		items = v44,
		scrollingEnabled = v18,
		showLoadMoreButton = v57,
		showRecommendedItems = v55 or false,
		fetchStatus = v36,
		impressionsTag = v21,
		searchUuid = v48,
		categoryInfo = v24,
		subcategoryFilter = v25,
		analyticsMetadata = v29,
		requestImpressionsSignal = v23,
		itemDetailsPeekViewRefs = v7,
		fetchUserInventory = v50,
		sendShopForMoreAnalytics = v52,
		onCanvasPositionChanged = v49,
		renderItem = renderItem,
		impressionsPageFilter = v54,
		onListEndReached = v58,
		itemTileType = nil,
		thumbnailLatencyStore = nil,
		extraImpressionsDetectorExtensions = nil,
		showExclusiveWithPlusSection = nil,
		scrollPerformanceIntervalName = 0,
		personalizedRecommendationsSurface = 0,
		isSearchActive = 0,
		searchQuery = 0,
		onMarketplaceSearchNavigated = 0
	}

	if not fFlagAXInventoryDurablesExpiredFilter then
		catalogItemTile = nil
	end

	v60.itemTileType = catalogItemTile
	v60.thumbnailLatencyStore = if fFlagAXEditorEnableThumbnailLatencyStore then v39 else nil

	if not fFlagAXBackgroundGenerationAnalytics then
		v59 = nil
	end

	v60.extraImpressionsDetectorExtensions = v59

	if not fFlagAXBackgroundsHidePlusUpsellsWhenGuacDisabled then
		showExclusiveWithPlusSection = nil
	end

	v60.showExclusiveWithPlusSection = showExclusiveWithPlusSection

	local v62 = if data then data.scrollPerformanceIntervalName else nil
	v60.scrollPerformanceIntervalName = v62
	v60.personalizedRecommendationsSurface = v15
	v60.isSearchActive = if fFlagAXEnableInventorySearch then v31 else nil
	v60.searchQuery = if fFlagAXEnableInventorySearch then v30 else nil

	if not fFlagAXEnableInventorySearch then
		v53 = nil
	end

	v60.onMarketplaceSearchNavigated = v53
	return v60
end

return useInventoryItemsListProps
