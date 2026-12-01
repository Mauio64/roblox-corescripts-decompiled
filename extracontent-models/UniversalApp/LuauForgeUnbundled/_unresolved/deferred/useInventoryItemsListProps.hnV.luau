local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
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
local module = require("@luauforge/bundled/fLv")
local inventoryFilters = module.Enums.InventoryFilters
local inventoryItemType = module.Enums.InventoryItemType
local useSlotBasedEditorContext = module.Context.useSlotBasedEditorContext
local useAvatarEditorStores = module.Context.useAvatarEditorStores
local useAvatarSaveContext = require("@luauforge/bundled/gTk").Context.useAvatarSaveContext

local recommendationsType = require("@luauforge/bundled/dWJ").Enums.RecommendationsType
local module2 = require("@luauforge/bundled/gSl")
local module3 = require("@luauforge/bundled/fLQ")
local module4 = require("@luauforge/bundled/fLm")
local module5 = require("@luauforge/deferred/hjZ")
local module6 = require("@luauforge/deferred/hnW")
local module7 = require("@luauforge/bundled/dGC")
local module8 = require("@luauforge/bundled/eoO")
local module9 = require("@luauforge/deferred/hml")

local module10 = require("@luauforge/deferred/hmk")
local module11 = require("@luauforge/bundled/dHA")
local module12 = require("@luauforge/bundled/eqw")
local module13 = require("@luauforge/bundled/fJg")

local module14 = require("@luauforge/deferred/hkb")

local fFlagAXAvatarEditorStoresContext = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXAvatarEditorStoresContext
require("@luauforge/deferred/gXV")

local module15 = require("@luauforge/deferred/hnX")
local module16 = require("@luauforge/deferred/hkH")
require("@luauforge/deferred/hmn")
require("@luauforge/deferred/hnO")
local module17 = require("@luauforge/deferred/hob")
local module18 = require("@luauforge/deferred/hod")
local module19 = require("@luauforge/deferred/hoe")
local module20 = require("@luauforge/bundled/dXk")
local module21 = require("@luauforge/bundled/dXd")

local catalogItemCardStatusIconTypeEnum = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon").Components.CatalogItemCard.CatalogItemCardStatusIconTypeEnum

local useAdaptiveScrolling = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon").Hooks.useAdaptiveScrolling
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local fFlagAXAddInventoryItemsListProps = AvatarExperienceFlags.FFlagAXAddInventoryItemsListProps
local fIntAXDefaultInventoryPageSize = AvatarExperienceFlags.FIntAXDefaultInventoryPageSize
local module23 = require("@luauforge/bundled/eae")
local fFlagAXInventoryDurablesExpiredFilter = AvatarExperienceFlags.FFlagAXInventoryDurablesExpiredFilter
local fFlagAXTTIEditorEnableMilestones = AvatarExperienceFlags.FFlagAXTTIEditorEnableMilestones
local fFlagAXRefetchInventoryOnUpdate = AvatarExperienceFlags.FFlagAXRefetchInventoryOnUpdate
local fFlagAXEditorEnableThumbnailLatencyStore = AvatarExperienceFlags.FFlagAXEditorEnableThumbnailLatencyStore
local fFlagAXBackgroundGeneration = AvatarExperienceFlags.FFlagAXBackgroundGeneration
local fFlagAXBackgroundGenerationAnalytics = AvatarExperienceFlags.FFlagAXBackgroundGenerationAnalytics
local fFlagAXSpawnEffectAnalytics = AvatarExperienceFlags.FFlagAXSpawnEffectAnalytics
local fFlagAXSpawnEffects = AvatarExperienceFlags.FFlagAXSpawnEffects
local v5 = fFlagAXBackgroundGeneration or fFlagAXSpawnEffects

local fFlagAXBackgroundsHidePlusUpsellsWhenGuacDisabled = AvatarExperienceFlags.FFlagAXBackgroundsHidePlusUpsellsWhenGuacDisabled

local fFlagAXBackgroundsHideCreateTileWithoutAiEntitlement = AvatarExperienceFlags.FFlagAXBackgroundsHideCreateTileWithoutAiEntitlement
local module24 = require("@luauforge/deferred/hkm")
local fFlagAXPersonalizedRecommendationsMenu = AvatarExperienceFlags.FFlagAXPersonalizedRecommendationsMenu
local module25 = require("@luauforge/deferred/hjq")
local module26 = require("@luauforge/deferred/hlX")
local module27 = require("@luauforge/deferred/hjp")

local module28 = require("@luauforge/deferred/hkc")

local editorInventoryTTIMilestoneManager = require("@luauforge/bundled/gUq").EditorInventoryTTIMilestoneManager
local module29 = require("@luauforge/deferred/hmt")
require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics")

local frozen = table.freeze({
	module29.BackgroundsPlusAnalytics.reportVisibleUpsellImpression,
	module29.BackgroundGenerationAnalytics.reportVisibleCreateTileImpression
})

local function getPlusImpressionsDetectorExtensions()
	local clone = table.clone(frozen)
	table.insert(clone, module29.SpawnEffectsPlusAnalytics.reportVisibleUpsellImpression)
	return table.freeze(clone)
end

local v6

if fFlagAXSpawnEffectAnalytics then
	local clone = table.clone(frozen)
	table.insert(clone, module29.SpawnEffectsPlusAnalytics.reportVisibleUpsellImpression)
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

local function useInventoryItemsListProps(data, showExclusiveWithPlusSection, p2)
	local ref = React.useRef(nil)
	local v7 = RoactGamepad.useRefCache()
	local v8 = useDispatch()
	local v9 = useNavigation()
	local v10 = useAvatarRoute()
	local v11 = module12(module8)
	local v12 = module12(module2)
	local v13 = useAvatarSaveContext()

	local v14 = SignalsReact2.useSignalState(v13.getLastSuccessfullySavedStateSignal)
	local v15

	if fFlagAXPersonalizedRecommendationsMenu then
		v15 = module25.useVisibleEntryPointSurface(module25.EntryPointSurface.AvatarCustomize)
	end

	local v16 = useAdaptiveScrolling()
	local v17 = not (v16 and v16.scrollingEnabledBinding) or v16.scrollingEnabledBinding

	local v18 = nil
	local v19 = nil

	if fFlagAXAvatarEditorStoresContext then
		v18 = useAvatarEditorStores()
	else
		v19 = useSlotBasedEditorContext()
		assert(v19, "InventoryItemsList must be used within a SlotBasedEditorContextProvider")
	end

	local key = v10.current.key
	local v20 = module7.ImpressionsEvents.AvatarItems .. (not key and "" or string.gsub(key, "[-{}]", ""))

	local v21 = module13(function(p3)
		return p3.getEnableContinuousLoad()
	end)

	local v22 = React.useMemo(function()
		return signal.new()
	end, {})

	local v23 = useSelector(module4.getAvatarEditorCategoryInfoFromState)
	local v24 = useSelector(module4.getAvatarEditorSubcategoryFilterFromState)

	if fFlagAXAddInventoryItemsListProps then
		v23 = data.categoryInfo
		v24 = data.subcategoryFilter
	end

	local v25 = v24 or v23

	local v26 = if module24 then module26(v23, v24) else nil

	local v27 = useSelector(selectCurrentOwnedItemIdToIsWearing)
	local v28 = useSelector(selectAnalyticsMetadata)

	local v30 = useSelector((React.useCallback(function(p3)
		return performFetch.GetStatus(p3, v25.SearchUuid)
	end, { v25.SearchUuid })))
	local v31

	if fFlagAXAvatarEditorStoresContext then
		v31 = v18.categoryInventoryStores[v25.NavigationKey]
	else
		v31 = v19.categoryInventoryStores[v25.NavigationKey]
	end

	local sortAndFiltersStore

	if fFlagAXInventoryDurablesExpiredFilter then
		if fFlagAXAvatarEditorStoresContext then
			sortAndFiltersStore = v18.sortAndFiltersStore
		else
			sortAndFiltersStore = v19.sortAndFiltersStore
		end
	else
		sortAndFiltersStore = nil
	end

	local v32

	if fFlagAXInventoryDurablesExpiredFilter then
		v32 = useSignalState(sortAndFiltersStore.getSortAndFilters)
	end

	local v33

	if fFlagAXInventoryDurablesExpiredFilter then
		v33 = v32.filter == inventoryFilters.Expired
	else
		v33 = nil
	end

	local v34 = nil

	if fFlagAXAvatarEditorStoresContext and fFlagAXEditorEnableThumbnailLatencyStore then
		local thumbnailLatencyStores = v18.thumbnailLatencyStores

		if thumbnailLatencyStores then
			v34 = thumbnailLatencyStores[v25.NavigationKey]
		end
	elseif fFlagAXEditorEnableThumbnailLatencyStore and not fFlagAXAvatarEditorStoresContext and v19 then
		local thumbnailLatencyStores = v19.thumbnailLatencyStores

		if thumbnailLatencyStores then
			v34 = thumbnailLatencyStores[v25.NavigationKey]
		end
	end

	if fFlagAXEditorEnableThumbnailLatencyStore then
		module28(v34)
	end

	if not fFlagAXBackgroundsHidePlusUpsellsWhenGuacDisabled then
		showExclusiveWithPlusSection = nil
	end

	if not fFlagAXBackgroundsHideCreateTileWithoutAiEntitlement then
		p2 = nil
	end

	local v36

	if fFlagAXInventoryDurablesExpiredFilter then
		v36 = sortAndFiltersStore
	elseif fFlagAXAvatarEditorStoresContext then
		v36 = v18.sortAndFiltersStore
	else
		v36 = v19.sortAndFiltersStore
	end

	local v37 = module17(v31, v25, v36, showExclusiveWithPlusSection, p2)
	local v38

	if fFlagAXSpawnEffects then
		v38 = module19(v37, v25.NavigationKey, v33, v12, v10.opaque.name)

		v37 = v38.items
	else
		v38 = nil
	end

	if v5 then
		local v39 = useSelector(function(p3)
			return p3.AvatarExperience.Common.AssetInfos
		end)

		local v40 = React.useMemo(function()
			return module18.getDetailsFetchKeyForCategory(v25.NavigationKey, v37, v39)
		end, { v37, v39, v25.NavigationKey })
		local v41 = React.useMemo(function()
			return module18.getItemsFromDetailsFetchKey(v40)
		end, { v40 })

		React.useEffect(function()
			module18.dispatchDetailsFetchIfNeeded(v8, v11, v41)
		end, { v41, v8, v11 })
	end

	local v39 = useSignalState(v31.getHasReachedLastPage)
	local v40 = useSignalState(v31.getSearchUuid)

	local v41 = React.useCallback(function(p3)
		v22:fire()

		if data and data.onContentScroll then
			data.onContentScroll(p3)
		end

		if v16 and v16.onCanvasYChanged then
			v16.onCanvasYChanged(p3.CanvasPosition.Y)
		end
	end, { v16, data })

	if module23() then
		React.useEffect(function()
			v8(module6(v11))
		end, { v14, v8 })
	end

	local v42

	if module14() then
		local useCallback = React.useCallback
		local function fn()
			if not v31.getHasReachedLastPage(false) then
				local v49 = if not (fFlagAXAddInventoryItemsListProps and data and data.disableSortsAndFilters) then sortAndFiltersStore else nil
				v8(module5(v11, v25, nil, v31, v49, fFlagAXTTIEditorEnableMilestones and true or nil))

				if fFlagAXTTIEditorEnableMilestones and editorInventoryTTIMilestoneManager then
					local v50 = not (v23.Subcategory == nil) and v23.Category ~= nil

					local name = if v50 then module4.getAvatarEditorCategoryInfo(v23.Category, nil).Name else v23.Name
					local updateMetadata = editorInventoryTTIMilestoneManager.updateMetadata

					local v52 = if v50 then v23.Name else nil
					updateMetadata({
						category = name,
						subcategory = v52,
						page = v10.current.name,
						opaquePage = v10.opaque.name
					})
				end
			end
		end

		local v44 = if fFlagAXEditorEnableThumbnailLatencyStore then v34 else nil
		local v45 = if fFlagAXEditorEnableThumbnailLatencyStore then data else nil
		local name = if fFlagAXTTIEditorEnableMilestones then v23.Name else nil
		local category = if fFlagAXTTIEditorEnableMilestones then v23.Category else nil
		local v46 = if fFlagAXTTIEditorEnableMilestones then v23.Subcategory else nil
		v42 = useCallback(fn, {
			v8,
			v11,
			v25,
			v31,
			sortAndFiltersStore,
			v44,
			v45,
			name,
			category,
			v46
		})
	else
		local useCallback = React.useCallback
		local function fn()
			if not v31.getHasReachedLastPage(false) then
				v8(module5(v11, v25, nil, v31, nil, fFlagAXTTIEditorEnableMilestones and true or nil))

				if fFlagAXTTIEditorEnableMilestones and editorInventoryTTIMilestoneManager then
					local v43 = not (v23.Subcategory == nil) and v23.Category ~= nil

					local name = if v43 then module4.getAvatarEditorCategoryInfo(v23.Category, nil).Name else v23.Name
					local updateMetadata = editorInventoryTTIMilestoneManager.updateMetadata

					local v45 = if v43 then v23.Name else nil
					updateMetadata({
						category = name,
						subcategory = v45,
						page = v10.current.name,
						opaquePage = v10.opaque.name
					})
				end
			end
		end

		local v44 = if fFlagAXEditorEnableThumbnailLatencyStore then v34 else nil
		local name = if fFlagAXTTIEditorEnableMilestones then v23.Name else nil
		local category = if fFlagAXTTIEditorEnableMilestones then v23.Category else nil
		local v45 = if fFlagAXTTIEditorEnableMilestones then v23.Subcategory else nil
		v42 = useCallback(fn, { v8, v11, v25, v31, v44, name, category, v45 })
	end

	if fFlagAXRefetchInventoryOnUpdate then
		module27(v25.SearchUuid, v31, v42)
	end

	local ref2 = if fFlagAXEditorEnableThumbnailLatencyStore then React.useRef({}) else nil
	local v43

	if fFlagAXEditorEnableThumbnailLatencyStore and ref2 then
		v43 = React.useCallback(function(p3)
			if v34 == nil then
				return nil
			end

			local current = ref2.current
			local v44 = current[p3]

			if v44 then
				return v44
			end

			local v45 = v34
			local function fn(p4)
				v45.setThumbnailLoaded(p3)
			end
			current[p3] = fn
			return fn
		end, { v34 })
	else
		v43 = nil
	end

	local function renderItem(props, p3)
		if fFlagAXAddInventoryItemsListProps and data and data.renderItem then
			return data.renderItem(props, {
				ownedItemIdToIsWearing = v27,
				gridRef = ref,
				itemDetailsPeekViewRefs = v7,
				impressionsTag = v20
			})
		end

		if fFlagAXInventoryDurablesExpiredFilter and v33 and props.item.itemId then
			local v44 = props.gridInformation
				and {
					gridPositionRow = props.gridInformation.row,
					gridPositionColumn = props.gridInformation.column
				}
				or nil
			local v45

			if props.item.inventoryItemType == inventoryItemType.Asset then
				v45 = module21.ItemType.Asset
			else
				v45 = module21.ItemType.Bundle
			end

			local createElement = React.createElement
			local v47 = {
				itemId = props.item.itemId,
				itemType = v45,
				index = props.index,
				analyticsItemCountPerPage = fIntAXDefaultInventoryPageSize,
				analyticsContext = module20.AnalyticsContext.AvatarEditorExpiredItem,
				itemDetailsPeekViewRefs = v7,
				resultsListRef = ref,
				gridInformation = v44,
				impressionsTag = v20,
				impressionsSchema = "defaultItem",
				impressionsId = props.item.itemId,
				impressionsCategory = v23.Name,
				impressionsSubcategory = 0,
				isTitleVisible = true,
				isPriceVisible = true,
				itemStatusOverride = 0,
				isCreatorNameVisible = true,
				isOrganic = true
			}
			local v48 = if v24 then v24.Name else nil
			v47.impressionsSubcategory = v48

			v47.itemStatusOverride = {
				type = "icon",
				iconType = catalogItemCardStatusIconTypeEnum.Durable
			}
			return createElement(module16, v47)
		else
			local itemId = props.item.itemId

			if fFlagAXEditorEnableThumbnailLatencyStore and v34 and itemId then
				v34.appendThumbnail(itemId)
			end

			local createElement = React.createElement
			local v45 = {
				inventoryItemType = props.item.inventoryItemType,
				itemId = itemId,
				isSelected = itemId ~= nil and v27[itemId],
				resultsListRef = ref,
				itemDetailsPeekViewRefs = v7,
				gridInformation = props.gridInformation,
				impressionsTag = v20,
				hideName = not v23.ShowName,
				impressionsSchema = "defaultItem",
				unifiedCategoryFields = if module24 then v26 else nil,
				availabilityStatus = props.item.availabilityStatus,
				onThumbnailLoaded = 0,
				onPlusExclusiveActivated = 0,
				plus = 0,
				onUpsellActivated = 0
			}

			local v48 = if fFlagAXEditorEnableThumbnailLatencyStore and itemId and v43 then v43(itemId) else nil
			v45.onThumbnailLoaded = v48

			local v49 = if fFlagAXBackgroundGeneration and p3 then p3.onPlusExclusiveActivated else nil
			v45.onPlusExclusiveActivated = v49

			local v50 = if fFlagAXBackgroundGenerationAnalytics and fFlagAXBackgroundGeneration and p3 then p3.plus else nil
			v45.plus = v50

			local v51 = if v38 then v38.getUpsell(itemId) else nil
			v45.onUpsellActivated = v51
			return createElement(module15, v45)
		end
	end

	local v44 = React.useCallback(function()
		v8(module9(v12))
	end, { v8, v12 })

	local v45 = React.useCallback(function(): boolean
		return key == v9.state.key
	end, { key, v9.state.key })
	local v46

	if fFlagAXAddInventoryItemsListProps then
		v46 = data and data.showRecommendedItems and v23.RecommendationsType
	else
		v46 = v23.RecommendationsType
	end

	if v46 then
		v46 = not (v23.RecommendationsType == recommendationsType.None) and v39
	end

	local v48 = not v21 and not v39 and v30 ~= module11.Fetching

	local v49 = if v21 and not v39 and v30 ~= module11.Fetching then v42 else nil
	local catalogItemTile

	if fFlagAXInventoryDurablesExpiredFilter and v33 and v37 and #v37 > 0 and v37[1].itemId ~= nil then
		catalogItemTile = module21.ItemTileType.CatalogItemTile
	end

	local v50 = if fFlagAXBackgroundGenerationAnalytics then v6 else nil
	local v51 = {
		items = v37,
		scrollingEnabled = v17,
		showLoadMoreButton = v48,
		showRecommendedItems = v46 or false,
		fetchStatus = v30,
		impressionsTag = v20,
		searchUuid = v40,
		categoryInfo = v23,
		subcategoryFilter = v24,
		analyticsMetadata = v28,
		requestImpressionsSignal = v22,
		itemDetailsPeekViewRefs = v7,
		fetchUserInventory = v42,
		sendShopForMoreAnalytics = v44,
		onCanvasPositionChanged = v41,
		renderItem = renderItem,
		impressionsPageFilter = v45,
		onListEndReached = v49,
		itemTileType = nil,
		thumbnailLatencyStore = nil,
		extraImpressionsDetectorExtensions = nil,
		showExclusiveWithPlusSection = nil,
		scrollPerformanceIntervalName = 0,
		personalizedRecommendationsSurface = 0
	}

	if not fFlagAXInventoryDurablesExpiredFilter then
		catalogItemTile = nil
	end

	v51.itemTileType = catalogItemTile
	v51.thumbnailLatencyStore = if fFlagAXEditorEnableThumbnailLatencyStore then v34 else nil

	if not fFlagAXBackgroundGenerationAnalytics then
		v50 = nil
	end

	v51.extraImpressionsDetectorExtensions = v50

	if not fFlagAXBackgroundsHidePlusUpsellsWhenGuacDisabled then
		showExclusiveWithPlusSection = nil
	end

	v51.showExclusiveWithPlusSection = showExclusiveWithPlusSection

	local v53 = if data then data.scrollPerformanceIntervalName else nil
	v51.scrollPerformanceIntervalName = v53
	v51.personalizedRecommendationsSurface = v15
	return v51
end

return useInventoryItemsListProps
