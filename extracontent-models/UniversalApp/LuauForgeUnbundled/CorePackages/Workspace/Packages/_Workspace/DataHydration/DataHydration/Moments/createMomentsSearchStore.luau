local HttpClient = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/HttpClient")
local createDataCache = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/createDataCache")
local createDataResolver = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/createDataResolver")
require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/DataHydrationTypes")
local DataHydrationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/DataHydrationUtils")
require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/Moments/MomentsStoreTypes")
local fetchSearchMoments = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/Moments/Requests/fetchSearchMoments")
local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/Promise")

local function createMomentsSearchStore(p2)
	local v5 = createDataCache()
	local count = 0
	local flag = false
	local v6 = nil
	local v7 = createDataResolver({
		cache = v5,
		replaceItems = true,
		fetchFn = function(p3)
			return Promise.reject("Search results must be fetched through searchAsync")
		end
	})

	local v8 = {}
	local function cancelPendingRequests()
		local v9 = v8
		v8 = {}

		for k in v9 do
			k()
		end
	end
	local function reset()
		count += 1
		v6 = nil
		local v9 = v8
		v8 = {}

		for k in v9 do
			k()
		end

		v7.clear()
	end
	local v9 = DataHydrationUtils.observeLocalPlayerUserId(reset)

	return {
		searchAsync = function(p3, p4)
			assert(not flag, "Search store is disposed")

			local v10 = not (p4 == nil) and v6 == nil

			if v10 then
				p4 = nil
			end

			if p4 == nil then
				count += 1
				v6 = nil
				local v11 = v8
				v8 = {}

				for k in v11 do
					k()
				end

				v7.clear()

				v6 = p3
			else
				assert(p3 == v6, "A new query requires an empty search cursor")
			end

			local v11 = count
			local localPlayerUserId = DataHydrationUtils.getLocalPlayerUserId()
			local promise = HttpClient.asPromise(fetchSearchMoments(p3, p4, p2))
			local function cancel()
				promise:cancel()
			end
			v8[cancel] = true
			local v12, async = promise:await()
			v8[cancel] = nil

			if not v12 then
				if v10 and v11 == count then
					v6 = nil
				end

				error(async)
			end

			local v13 = not flag

			if v13 then
				v13 = v11 == count and localPlayerUserId == DataHydrationUtils.getLocalPlayerUserId()
			end

			assert(v13, "Search request was superseded")

			async.reset = v10 and true or nil
			local momentsByMomentId = {}

			for k, moment in async.moments do
				momentsByMomentId[moment.momentId] = moment
			end

			v5.replaceItems(momentsByMomentId)
			return async
		end,
		getMoment = function(p3)
			if flag then
				return nil
			end

			return v7.getCachedItem(p3).data(false)
		end,
		dispose = function()
			if flag then
				return
			end

			flag = true
			count += 1
			local v10 = v8
			v8 = {}

			for k in v10 do
				k()
			end

			v9()
			v7.dispose()
		end
	}
end

return createMomentsSearchStore
