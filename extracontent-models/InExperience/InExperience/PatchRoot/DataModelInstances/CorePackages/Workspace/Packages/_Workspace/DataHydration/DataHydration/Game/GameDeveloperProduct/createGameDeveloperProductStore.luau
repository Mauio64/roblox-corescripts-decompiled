local DataHydration = script:FindFirstAncestor("DataHydration")
local parent = DataHydration.Parent

local Promise = require(parent.Promise)

local DiscoveryUtils = require(parent.DiscoveryUtils)
local logResponseError = DiscoveryUtils.logResponseError
local DiscoveryEventErrorLogger = DiscoveryUtils.DiscoveryEventErrorLogger

local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)
require(DataHydration.DataHydrationTypes)

require(script.Parent.GameDeveloperProductStoreTypes)
local fetchGameDeveloperProductStatuses = require(script.Parent.fetchGameDeveloperProductStatuses)

local function buildStatusesKey(p: string, p2: string) -- 1 equivalent call inferred from this helper
	return p .. "|" .. p2
end

local function createGameDeveloperProductStore()
	local dataCache = createDataCache()

	local dataCache2 = createDataCache()
	local dataResolver = createDataResolver({
		cache = dataCache2,
		supportsMultiGet = false,
		logError = function(p)
			local statusCode

			if type(p) == "table" and p.StatusCode then
				statusCode = p.StatusCode
			end

			logResponseError("game-transactions/v1/receipts", { StatusCode = statusCode })
			DiscoveryEventErrorLogger.reportError(
				"GameDeveloperProductStore",
				"Failed to fetch developer product statuses",
				{ err = tostring(p) }
			)
		end,
		fetchFn = function(value: string, p)
			local v, v2 = string.match(value, "^(.-)|(.+)$")

			if v == nil or v2 == nil then
				return Promise.reject("Invalid developer product statuses key: " .. tostring(value))
			end

			return fetchGameDeveloperProductStatuses.fetch(v, v2):andThen(function(p2)
				local v3 = {}

				for k, count in p2.counts do
					v3[k] = { pendingReceiptCount = count }
				end

				local v4 = p and p.data(false)

				if v4 and v4.counts then
					for k in v4.counts do
						if p2.counts[k] == nil then
							v3[k] = { pendingReceiptCount = 0 }
						end
					end
				end

				if next(v3) ~= nil then
					dataCache.updateItems(v3)
				end

				return p2
			end)
		end
	})

	return {
		getGameDeveloperProductInfo = dataCache.getItem,
		updateGameDeveloperProductInfos = dataCache.updateItems,
		fetchStatuses = function(p: string, p2: string)
			dataResolver.fetchItem(buildStatusesKey(p, p2)) -- inferred equivalent call
		end,
		clear = function()
			dataCache2.clear()
			dataResolver.clear()
			dataCache.clear()
		end,
		dispose = function()
			dataResolver.dispose()
			dataCache.dispose()
		end
	}
end

return createGameDeveloperProductStore
