local DataHydration = script:FindFirstAncestor("DataHydration")
local parent = DataHydration.Parent

local DiscoveryUtils = require(parent.DiscoveryUtils)
local logResponseError = DiscoveryUtils.logResponseError
local DiscoveryEventErrorLogger = DiscoveryUtils.DiscoveryEventErrorLogger
local Signals = require(parent.Signals)

local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)
require(DataHydration.DataHydrationTypes)

require(script.Parent.GamePassStoreTypes)
local GamePassUrlBuilder = require(script.Parent.GamePassUrlBuilder)
local fetchGamePasses = require(script.Parent.fetchGamePasses)
local requestRevokeGamePassOwnership = require(script.Parent.requestRevokeGamePassOwnership)

local function createGamePassStore()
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

			logResponseError("game-passes/v1/universes/.../game-passes", { StatusCode = statusCode })
			DiscoveryEventErrorLogger.reportError("GamePassStore", "Failed to fetch game passes", {
				err = tostring(p)
			})
		end,
		fetchFn = function(p: string, _)
			return fetchGamePasses(p):andThen(function(p2)
				local ids = {}

				for _, gamePass in p2.gamePasses do
					local id = tostring(gamePass.id)
					table.insert(ids, id)
					dataCache.updateItems({ [id] = gamePass })
				end

				return ids
			end)
		end
	})

	return {
		getPassesForUniverse = dataResolver.getCachedItem,
		getAndFetchPassesForUniverse = dataResolver.getAndFetchItem,
		fetchPassesForUniverse = dataResolver.fetchItem,
		getGamePassInfo = dataCache.getItem,
		updateGamePassInfo = dataCache.updateItem,
		updateGamePassInfos = dataCache.updateItems,
		updateUniversePasses = dataCache2.updateItems,
		revokeOwnership = function(passId: string)
			local signal, v = Signals.createSignal(nil)

			local function readInfo() -- 4 equivalent calls inferred from this helper
				return dataCache.getItem(passId).data(false)
			end

			local info = readInfo() -- inferred equivalent call
			local v2

			if info and info.isOwned == true then
				dataCache.updateItem(passId, { id = info.id, isOwned = false })
				v2 = readInfo() -- inferred equivalent call
			else
				v2 = nil
			end

			local function markRevoked()
				local info2 = readInfo() -- inferred equivalent call

				if info2 and info2.isOwned == true then
					dataCache.updateItem(passId, { id = info2.id, isOwned = false })
				end

				v({ type = "success" })
			end

			requestRevokeGamePassOwnership(passId):andThen(function()
				markRevoked()
			end, function(value)
				local statusCode

				if type(value) == "table" and value.StatusCode then
					statusCode = value.StatusCode
				end

				if statusCode == 409 then
					markRevoked()
					return
				end

				if v2 ~= nil and readInfo() == v2 then -- inferred equivalent call
					dataCache.updateItem(passId, { id = v2.id, isOwned = true })
				end

				local statusMessage

				if type(value) == "table" and value.StatusMessage then
					statusMessage = value.StatusMessage
				elseif type(value) == "string" then
					statusMessage = value
				end

				logResponseError(GamePassUrlBuilder.REVOKE_OWNERSHIP_ENDPOINT, {
					StatusCode = statusCode
				})
				local reportError = DiscoveryEventErrorLogger.reportError
				local v3 = {
					passId = passId,
					statusCode = statusCode,
					statusMessage = statusMessage,
					httpError = 0
				}
				local httpError

				if type(value) == "table" and value.HttpError then
					httpError = tostring(value.HttpError)
				end

				v3.httpError = httpError
				reportError("GamePassStore", "Failed to revoke game pass ownership", v3)

				v({
					type = "error",
					errorType = "NetworkError",
					statusCode = statusCode,
					statusMessage = statusMessage
				})
			end)

			return signal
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

return createGamePassStore
