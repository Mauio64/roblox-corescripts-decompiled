local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local Signals = require(parent.Signals)
local createSignal = Signals.createSignal

local AvatarInventory = require(parent.DataHydration.AvatarInventory)
require(AvatarWorkshop.Constants.InventoryPagesData)

local function getQuery(p)
	if p.assetTypes then
		local assetTypeIds = table.create(#p.assetTypes)

		for _, assetType in p.assetTypes do
			table.insert(assetTypeIds, assetType.Value)
		end

		return { assetTypeIds = assetTypeIds }
	elseif p.outfitInventoryTypes then
		return {
			outfitInventoryTypes = table.clone(p.outfitInventoryTypes)
		}
	else
		return nil
	end
end

local function createInventoryPageStore(p, p2)
	local v = p2 or AvatarInventory.getAvatarInventoryStore(false)
	local query = getQuery(p)

	local signal, v2 = createSignal({})
	local signal2, v3 = createSignal(false)
	local signal3, v4 = createSignal(false)
	local signal4, v5 = createSignal(false)
	local signal5, v6 = createSignal(false)
	local signal6, v7 = createSignal(false)

	local nextPageToken = nil

	local count = 0

	local v8 = false
	local set = {}

	local function applyPage(p3)
		nextPageToken = p3.nextPageToken
		v4(true)
		v5(p3.nextPageToken == nil)
		local v9 = v8
		v8 = false

		if v9 then
			set = {}
		end

		local v10 = v9 and {} or table.clone(signal(false))

		for _, item in p3.items do
			local formatted = `{item.itemType}:{item.itemId}`

			if set[formatted] then
				continue
			end

			set[formatted] = true
			table.insert(v10, item)
		end

		if v9 or #p3.items > 0 then
			v2(v10)
		end
	end

	local function fetchNextPage()
		if signal5(false) or signal4(false) then
			return
		end

		if not query then
			warn("createInventoryPageStore: pageData must specify assetTypes or outfitInventoryTypes")
			return
		end

		v6(true)
		v7(false)

		local v9 = count

		v.fetchPage(query, nextPageToken):andThen(function(p3)
			if v9 == count then
				applyPage(p3)
			end
		end):catch(function(p3)
			if v9 ~= count then
				return
			end

			if typeof(p3) == "table" then
				p3 = p3.errorMessage
			end

			warn("createInventoryPageStore: avatar-inventory fetch failed:", p3)
			v7(true)
		end):finally(function()
			if v9 ~= count then
				return
			end

			v3(true)
			v6(false)
		end)
	end

	return {
		getEntries = signal,
		getDidInitialFetch = signal2,
		getHasLoadedPage = signal3,
		getLastPageReached = signal4,
		getIsFetching = signal5,
		getHasFetchError = signal6,
		fetchNextPage = fetchNextPage,
		refresh = function()
			count += 1
			nextPageToken = nil
			v8 = true
			v5(false)
			v7(false)
			v6(false)
			fetchNextPage()
		end,
		getItem = function(p3)
			if p3.itemType == "Outfit" then
				return v.getOutfit(p3.itemId).data(false)
			end

			return v.getAsset(p3.itemId).data(false)
		end
	}
end

return createInventoryPageStore
