local DataHydration = script:FindFirstAncestor("DataHydration")
local parent = DataHydration.Parent

local HttpClient = require(parent.HttpClient)
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)
require(DataHydration.DataHydrationTypes)
local DataHydrationUtils = require(DataHydration.DataHydrationUtils)
require(script.Parent.MomentsStoreTypes)
local fetchSearchMoments = require(script.Parent.Requests.fetchSearchMoments)
local Promise = require(parent.Promise)

local function createMomentsSearchStore(p)
	local dataCache = createDataCache()
	local count = 0
	local flag = false
	local v = nil
	local dataResolver = createDataResolver({
		cache = dataCache,
		replaceItems = true,
		fetchFn = function(_)
			return Promise.reject("Search results must be fetched through searchAsync")
		end
	})

	local v2 = {}
	local function cancelPendingRequests() -- 2 equivalent calls inferred from this helper
		local v3 = v2
		v2 = {}

		for k in v3 do
			k()
		end
	end
	local function reset() -- 1 equivalent call inferred from this helper
		count += 1
		v = nil
		cancelPendingRequests() -- inferred equivalent call
		dataResolver.clear()
	end
	local v3 = DataHydrationUtils.observeLocalPlayerUserId(reset)

	return {
		searchAsync = function(p2: string, p3: string?)
			assert(not flag, "Search store is disposed")
			local v4

			if p3 == nil then
				v4 = false
			else
				v4 = v == nil
			end

			if v4 then
				p3 = nil
			end

			if p3 == nil then
				reset() -- inferred equivalent call
				v = p2
			else
				assert(p2 == v, "A new query requires an empty search cursor")
			end

			local v5 = count
			local localPlayerUserId = DataHydrationUtils.getLocalPlayerUserId()
			local promise = HttpClient.asPromise(fetchSearchMoments(p2, p3, p))
			local function cancel()
				promise:cancel()
			end
			v2[cancel] = true
			local v6, async = promise:await()
			v2[cancel] = nil

			if not v6 then
				if v4 and v5 == count then
					v = nil
				end

				error(async)
			end

			local v7 = not flag

			if v7 then
				if v5 == count then
					v7 = localPlayerUserId == DataHydrationUtils.getLocalPlayerUserId()
				else
					v7 = false
				end
			end

			assert(v7, "Search request was superseded")

			async.reset = v4 and true or nil
			local momentsByMomentId = {}

			for _, moment in async.moments do
				momentsByMomentId[moment.momentId] = moment
			end

			dataCache.replaceItems(momentsByMomentId)
			return async
		end,
		getMoment = function(p2: string)
			if flag then
				return nil
			end

			return dataResolver.getCachedItem(p2).data(false)
		end,
		dispose = function()
			if flag then
				return
			end

			flag = true
			count += 1
			cancelPendingRequests() -- inferred equivalent call
			v3()
			dataResolver.dispose()
		end
	}
end

return createMomentsSearchStore
