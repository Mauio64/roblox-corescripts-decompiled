local DataHydration = script:FindFirstAncestor("DataHydration")
local parent = DataHydration.Parent

require(parent.HttpClient)

local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)
require(DataHydration.DataHydrationTypes)

local fetchRatingDisplay = require(script.Parent.fetchRatingDisplay)
require(script.Parent.ExperienceGuidelinesStoreTypes)

local function toIds(list) -- 1 equivalent call inferred from this helper
	local ids = table.create(#list)

	for k, item in list do
		ids[k] = tostring(item)
	end

	return ids
end

local function createRatingDisplayResolver(p)
	local dataResolver = createDataResolver({
		cache = createDataCache(),
		queueProcessDelaySec = 0,
		replaceItems = true,
		ignoreResponsesAfterTimeout = true,
		fetchFn = function(items)
			local v = {}

			for k in items do
				table.insert(v, (tonumber(k)))
			end

			return fetchRatingDisplay.fetchBatchRatingDisplay(v, p)
		end
	})

	return {
		getRatingDisplay = function(p2: number)
			return (dataResolver.getCachedItem((tostring(p2))))
		end,
		getAndFetchRatingDisplay = function(p2: number)
			return (dataResolver.getAndFetchItem((tostring(p2))))
		end,
		getAndFetchRatingDisplays = function(list)
			return dataResolver.getAndFetchItems(toIds(list)) -- inferred equivalent call
		end,
		fetchRatingDisplay = function(p2: number)
			return (dataResolver.fetchItem((tostring(p2))))
		end,
		clear = dataResolver.clear,
		dispose = dataResolver.dispose
	}
end

return createRatingDisplayResolver
