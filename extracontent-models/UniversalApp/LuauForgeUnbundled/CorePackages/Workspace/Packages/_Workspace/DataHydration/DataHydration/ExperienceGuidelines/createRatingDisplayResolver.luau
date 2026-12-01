require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/HttpClient")

local createDataCache = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/createDataCache")
local createDataResolver = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/createDataResolver")
require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/DataHydrationTypes")

local module3 = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/ExperienceGuidelines/fetchRatingDisplay")
require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/ExperienceGuidelines/ExperienceGuidelinesStoreTypes")

local function toIds(list)
	local ids = table.create(#list)

	for k, item in list do
		ids[k] = tostring(item)
	end

	return ids
end

local function createRatingDisplayResolver(p2)
	local v5 = createDataResolver({
		cache = createDataCache(),
		queueProcessDelaySec = 0,
		replaceItems = true,
		ignoreResponsesAfterTimeout = true,
		fetchFn = function(items)
			local v6 = {}

			for k in items do
				table.insert(v6, (tonumber(k)))
			end

			return module3.fetchBatchRatingDisplay(v6, p2)
		end
	})

	return {
		getRatingDisplay = function(p3)
			return (v5.getCachedItem((tostring(p3))))
		end,
		getAndFetchRatingDisplay = function(p3)
			return (v5.getAndFetchItem((tostring(p3))))
		end,
		getAndFetchRatingDisplays = function(list)
			local getAndFetchItems = v5.getAndFetchItems
			local v6 = table.create(#list)

			for k, item in list do
				v6[k] = tostring(item)
			end

			return getAndFetchItems(v6)
		end,
		fetchRatingDisplay = function(p3)
			return (v5.fetchItem((tostring(p3))))
		end,
		clear = v5.clear,
		dispose = v5.dispose
	}
end

return createRatingDisplayResolver
