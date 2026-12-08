local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local SignalsReact = require(parent.SignalsReact)

local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
local InventoryPagesData = require(AvatarWorkshop.Constants.InventoryPagesData)
require(AvatarWorkshop.Stores.AvatarStateTypes)
local getAvatarStateStore = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local Screens = require(AvatarWorkshop.Navigation.Screens)
local useStartSaveAvatarFlow = require(AvatarWorkshop.Hooks.useStartSaveAvatarFlow)
local getInventoryPageStore = require(AvatarWorkshop.Stores.Getters.getInventoryPageStore)
local getUiStateStore = require(AvatarWorkshop.Stores.Getters.getUiStateStore)
local getEquippedAssetIdsOfTypes = require(AvatarWorkshop.Utils.getEquippedAssetIdsOfTypes)
local getOutfitKind = require(AvatarWorkshop.Utils.getOutfitKind)
local getOutfitAvatarState = require(AvatarWorkshop.Utils.getOutfitAvatarState)
local isWearingOutfit = require(AvatarWorkshop.Utils.isWearingOutfit)
local pinEquippedItems = require(AvatarWorkshop.Utils.pinEquippedItems)
local InventoryGridConstants = require(script.Parent.InventoryGridConstants)
require(script.Parent.InventoryGridTypes)

local useTokens = Foundation.Hooks.useTokens
local useSignalState = SignalsReact.useSignalState
local getRbxThumb = Foundation.Utility.getRbxThumb
local ThumbnailSize = Foundation.Enums.ThumbnailSize
local ThumbnailType = Foundation.Enums.ThumbnailType

local assetTypeFromId = AvatarAssetTypeMappings.assetTypeFromId

local function doNothing() end

local function getPinnedAssets(p, assetTypes)
	local pinnedAssets = { ids = {}, assetTypes = {} }

	for _, item in assetTypes do
		for _, v in getEquippedAssetIdsOfTypes(p, { item }) do
			table.insert(pinnedAssets.ids, v)
			pinnedAssets.assetTypes[v] = item
		end
	end

	return pinnedAssets
end

local function useInventoryGridViewModel(p)
	local pageData = p.pageData
	local getAssetCardState = p.getAssetCardState
	local assetTypes = pageData.assetTypes
	local showTitles = pageData.showTitles == true
	local v = useTokens()

	local inventoryPageStore = getInventoryPageStore(pageData)
	local v2 = useSignalState(getUiStateStore)
	local v3 = useSignalState(getAvatarStateStore)
	local v4 = useSignalState(inventoryPageStore.getEntries)
	local v5 = useSignalState(inventoryPageStore.getIsFetching)
	local v6 = useSignalState(inventoryPageStore.getDidInitialFetch)
	local v7 = useSignalState(inventoryPageStore.getHasLoadedPage)
	local v8 = useSignalState(inventoryPageStore.getHasFetchError)
	local v9 = useSignalState(inventoryPageStore.getLastPageReached)
	local lastMeasuredGridWidth = useSignalState(v2.getLastMeasuredGridWidth)
	local v10 = useSignalState(v3.getEquippedAssetIds)
	local v11 = useSignalState(v3.getAvatarState)

	local fetchNextPage = inventoryPageStore.fetchNextPage
	local v12 = useStartSaveAvatarFlow()

	local v13 = pageData == InventoryPagesData[Screens.Inventory.Avatars]

	local v14 = #v4 > 0
	React.useEffect(function()
		if not (v14 or v5 or v8 or v9) then
			fetchNextPage()
		end
	end, { v14, v5, v8, v9, fetchNextPage })

	local state, setState = React.useState(function()
		if assetTypes and v11 then
			return getPinnedAssets(v11, assetTypes)
		end

		return nil
	end)

	React.useEffect(function()
		if state == nil and assetTypes and v11 then
			setState(getPinnedAssets(v11, assetTypes))
		end
	end, { state, assetTypes, v11 })

	local v15 = React.useMemo(function()
		if state then
			return (pinEquippedItems(v4, state.ids))
		end

		return v4
	end, { v4, state })

	local items = React.useMemo(function()
		local result = table.create(#v15 + (v13 and 1 or 0))

		if v13 then
			table.insert(result, {
				id = InventoryGridConstants.ADD_NEW_ITEM_ID,
				image = "",
				isSelected = false,
				onActivated = function()
					v12()
				end
			})
		end

		for _, v16 in v15 do
			local itemId = v16.itemId
			local item = inventoryPageStore.getItem(v16)

			local isSelected = false
			local onActivated = doNothing

			if v16.itemType == "Outfit" then
				local outfitDetail

				if item then
					outfitDetail = item.outfitDetail
				end

				if item and outfitDetail then
					local outfitKind = getOutfitKind(item.itemCategory.itemSubType, outfitDetail)

					if v11 == nil then
						isSelected = false
					else
						isSelected = isWearingOutfit(getOutfitAvatarState(itemId, outfitDetail), outfitKind, v11)
					end

					local v17 = outfitDetail

					onActivated = function()
						v3.toggleOutfit(v17, outfitKind)
					end
				end
			else
				local v17 = tonumber(itemId)
				local v18

				if item then
					v18 = assetTypeFromId[item.itemCategory.itemSubType]
				elseif state then
					v18 = state.assetTypes[itemId]
				end

				if v17 and v18 and getAssetCardState then
					local assetCardState = getAssetCardState(v17)
					isSelected = assetCardState.isSelected
					onActivated = assetCardState.onActivated
				elseif v17 and v18 then
					isSelected = v10[v17] == true
					local v19 = v18

					onActivated = function()
						v3.toggleAsset(v17, v19, assetTypes)
					end
				end
			end

			local image

			if v16.itemType == "Outfit" then
				image = getRbxThumb(ThumbnailType.Outfit, itemId, ThumbnailSize.Medium)
			else
				image = getRbxThumb(ThumbnailType.Asset, itemId, ThumbnailSize.Medium)
			end

			local title

			if showTitles and item then
				title = item.itemName
			end

			table.insert(result, {
				id = itemId,
				image = image,
				title = title,
				isSelected = isSelected,
				onActivated = onActivated
			})
		end

		return result
	end, {
		v15,
		state,
		inventoryPageStore,
		v3,
		v10,
		v11,
		v13,
		v12,
		showTitles,
		assetTypes,
		getAssetCardState
	})
	local v16 = v14 or v13 and v7
	local v17 = #items > 0

	local v18 = {
		items = items,
		tileShape = pageData.tileShape or "Square",
		isLoadingInitialPage = 0,
		isLoadingNextPage = 0,
		isEmpty = 0,
		hasFetchError = 0,
		hasNextPageError = 0,
		fallbackNumColumns = 5,
		minItemWidth = 0,
		minColumns = 3,
		lastMeasuredGridWidth = 0,
		onGridWidthChanged = 0,
		rowGap = 0,
		columnGap = 0,
		contentPaddingY = 0,
		onEndReached = 0,
		onRetry = 0
	}
	local isLoadingInitialPage

	if v5 then
		isLoadingInitialPage = not v16
	else
		isLoadingInitialPage = v13 and not v6 and not (v8 or v16)
	end

	v18.isLoadingInitialPage = isLoadingInitialPage

	v18.isLoadingNextPage = v5 and v16

	v18.isEmpty = v6 and v9 and not v5 and not (v8 or v17)
	v18.hasFetchError = v8 and not v16
	v18.hasNextPageError = v8 and v16

	v18.minItemWidth = v.Size.Size_2000

	v18.lastMeasuredGridWidth = lastMeasuredGridWidth
	v18.onGridWidthChanged = v2.setLastMeasuredGridWidth
	v18.rowGap = v.Gap.Medium
	v18.columnGap = v.Gap.Medium
	v18.contentPaddingY = v.Padding.Large
	local onEndReached

	if not v8 then
		onEndReached = fetchNextPage
	end

	v18.onEndReached = onEndReached
	v18.onRetry = fetchNextPage
	return v18
end

return useInventoryGridViewModel
