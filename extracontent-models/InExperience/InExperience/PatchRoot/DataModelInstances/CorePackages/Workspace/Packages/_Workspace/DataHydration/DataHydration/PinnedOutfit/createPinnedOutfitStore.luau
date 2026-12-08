local DataHydration = script:FindFirstAncestor("DataHydration")
local parent = DataHydration.Parent

local Cryo = require(parent.Cryo)
local Promise = require(parent.Promise)

local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)
require(DataHydration.DataHydrationTypes)
local DataHydrationUtils = require(DataHydration.DataHydrationUtils)
local fetchPinnedOutfit = require(script.Parent.fetchPinnedOutfit)
local pinOutfit = require(script.Parent.pinOutfit)
require(script.Parent.PinnedOutfitStoreTypes)
local unpinOutfit = require(script.Parent.unpinOutfit)

local getLocalPlayerUserId = DataHydrationUtils.getLocalPlayerUserId

local function createPinnedOutfitStore(options)
	local v = options or {}

	local v2 = {}

	local dataCache = createDataCache()
	local dataResolver = createDataResolver({
		cache = dataCache,
		supportsMultiGet = false,
		replaceItems = true,
		supportsMutations = true,
		ignoreResponsesAfterTimeout = true,
		onClear = function()
			local v3 = v2
			v2 = {}

			for _, v4 in v3 do
				if v4.promise ~= nil then
					v4.promise:cancel()
				end
			end
		end,
		fetchFn = function(p: string)
			return fetchPinnedOutfit(p, v)
		end
	})

	local function writePinnedOutfit(p: string, outfitId: string?, fn)
		local localPlayerUserId = getLocalPlayerUserId()

		local v3 = v2[p]

		if v3 ~= nil and v3.userId == localPlayerUserId then
			return Promise.reject("A pinned outfit write is already in flight for this universe")
		end

		if v3 ~= nil and v3.promise ~= nil then
			v3.promise:cancel()
		end

		local v4 = { userId = localPlayerUserId }
		v2[p] = v4

		local function isCurrent(): boolean -- 2 equivalent calls inferred from this helper
			return v2[p] == v4 and getLocalPlayerUserId() == localPlayerUserId
		end

		local function release() -- 2 equivalent calls inferred from this helper
			if v2[p] == v4 then
				v2[p] = nil
				dataResolver.clearMutation(p)
			end
		end

		local function rollBack() -- 2 equivalent calls inferred from this helper
			local current = isCurrent() -- inferred equivalent call
			release() -- inferred equivalent call

			if current then
				dataResolver.refetchItem(p)
			end
		end

		local setMutation = dataResolver.setMutation
		local outfitId2

		if outfitId == nil then
			outfitId2 = Cryo.None
		else
			outfitId2 = outfitId
		end

		setMutation(p, { outfitId = outfitId2 })

		local promise = Promise.try(fn):andThen(function(): nil
			if isCurrent() then -- inferred equivalent call
				dataCache.replaceItem(p, { outfitId = outfitId })

				if dataResolver.isRequestInQueueOrInFlight(p) then
					dataResolver.refetchItem(p)
				end
			end

			release() -- inferred equivalent call
			return nil
		end, function(p2)
			rollBack() -- inferred equivalent call
			return Promise.reject(p2)
		end)

		v4.promise = promise

		promise:finally(function(p2)
			if p2 == Promise.Status.Cancelled then
				rollBack() -- inferred equivalent call
			end
		end)
		return promise
	end

	return {
		getAndFetchPinnedOutfit = function(p: string)
			return (dataResolver.getOptimisticAndFetchItem(p))
		end,
		pinOutfit = function(p: string, outfitId: string)
			return writePinnedOutfit(p, outfitId, function()
				return pinOutfit(p, outfitId, v)
			end)
		end,
		unpinOutfit = function(p: string, p2: string)
			return writePinnedOutfit(p, nil, function()
				return unpinOutfit(p, p2, v)
			end)
		end,
		clear = dataResolver.clear,
		dispose = dataResolver.dispose
	}
end

return createPinnedOutfitStore
