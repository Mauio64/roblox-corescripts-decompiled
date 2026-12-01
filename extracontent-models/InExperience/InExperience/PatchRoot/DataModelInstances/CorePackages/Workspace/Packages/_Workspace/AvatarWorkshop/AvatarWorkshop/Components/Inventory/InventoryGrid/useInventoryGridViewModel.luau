local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local SignalsReact = require(parent.SignalsReact)

local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
require(AvatarWorkshop.Constants.InventoryPagesData)
local getAvatarStateStore = require(AvatarWorkshop.Stores.Getters.getAvatarStateStore)
local getInventoryPageStore = require(AvatarWorkshop.Stores.Getters.getInventoryPageStore)
local getUiStateStore = require(AvatarWorkshop.Stores.Getters.getUiStateStore)
local getOutfitKind = require(AvatarWorkshop.Utils.getOutfitKind)
local getOutfitAvatarState = require(AvatarWorkshop.Utils.getOutfitAvatarState)
local isWearingOutfit = require(AvatarWorkshop.Utils.isWearingOutfit)
require(script.Parent.InventoryGridTypes)

local useTokens = Foundation.Hooks.useTokens
local useSignalState = SignalsReact.useSignalState
local getRbxThumb = Foundation.Utility.getRbxThumb
local ThumbnailSize = Foundation.Enums.ThumbnailSize
local ThumbnailType = Foundation.Enums.ThumbnailType

local assetTypeFromId = AvatarAssetTypeMappings.assetTypeFromId

local function doNothing() end

local function useInventoryGridViewModel(p)
	local pageData = p.pageData
	local v = useTokens()

	local inventoryPageStore = getInventoryPageStore(pageData)
	local v2 = useSignalState(getUiStateStore)
	local v3 = useSignalState(getAvatarStateStore)
	local v4 = useSignalState(inventoryPageStore.getEntries)
	local v5 = useSignalState(inventoryPageStore.getIsFetching)
	local v6 = useSignalState(inventoryPageStore.getDidInitialFetch)
	local v7 = useSignalState(inventoryPageStore.getHasFetchError)
	local v8 = useSignalState(inventoryPageStore.getLastPageReached)
	local lastMeasuredGridWidth = useSignalState(v2.getLastMeasuredGridWidth)
	local v9 = useSignalState(v3.getEquippedAssetIds)
	local v10 = useSignalState(v3.getAvatarState)

	local fetchNextPage = inventoryPageStore.fetchNextPage

	local v11 = #v4 > 0
	React.useEffect(function()
		if not (v11 or v5 or v7 or v8) then
			fetchNextPage()
		end
	end, { v11, v5, v7, v8, fetchNextPage })

	local items = React.useMemo(function()
		local result = table.create(#v4)

		for _, v12 in v4 do
			local itemId = v12.itemId
			local item = inventoryPageStore.getItem(v12)

			local isSelected = false
			local onActivated = doNothing

			if v12.itemType == "Outfit" then
				local outfitDetail

				if item then
					outfitDetail = item.outfitDetail
				end

				if item and outfitDetail then
					local outfitKind = getOutfitKind(item.itemCategory.itemSubType, outfitDetail)

					if v10 == nil then
						isSelected = false
					else
						isSelected = isWearingOutfit(getOutfitAvatarState(itemId, outfitDetail), outfitKind, v10)
					end

					local v13 = outfitDetail

					onActivated = function()
						v3.toggleOutfit(v13, outfitKind)
					end
				end
			else
				local v13 = tonumber(itemId)
				local v14

				if item then
					v14 = assetTypeFromId[item.itemCategory.itemSubType]
				end

				if v13 and v14 then
					isSelected = v9[v13] == true
					local v15 = v14

					onActivated = function()
						v3.toggleAsset(v13, v15)
					end
				end
			end

			local image

			if v12.itemType == "Outfit" then
				image = getRbxThumb(ThumbnailType.Outfit, itemId, ThumbnailSize.Medium)
			else
				image = getRbxThumb(ThumbnailType.Asset, itemId, ThumbnailSize.Medium)
			end

			table.insert(result, {
				id = itemId,
				image = image,
				isSelected = isSelected,
				onActivated = onActivated
			})
		end

		return result
	end, { v4, inventoryPageStore, v3, v9, v10 })

	local v12 = #items > 0

	local v13 = {
		items = items,
		isLoadingInitialPage = v5 and not v12,
		isLoadingNextPage = v5 and v12,
		isEmpty = v6 and v8 and not v5 and not (v7 or v12),
		hasFetchError = v7 and not v12,
		hasNextPageError = v7 and v12,
		fallbackNumColumns = 5,
		minItemWidth = v.Size.Size_2000,
		minColumns = 3,
		lastMeasuredGridWidth = lastMeasuredGridWidth,
		onGridWidthChanged = v2.setLastMeasuredGridWidth,
		rowGap = v.Gap.Medium,
		columnGap = v.Gap.Medium,
		contentPaddingY = v.Padding.Large,
		onEndReached = 0,
		onRetry = 0
	}
	local onEndReached

	if not v7 then
		onEndReached = fetchNextPage
	end

	v13.onEndReached = onEndReached
	v13.onRetry = fetchNextPage
	return v13
end

return useInventoryGridViewModel
