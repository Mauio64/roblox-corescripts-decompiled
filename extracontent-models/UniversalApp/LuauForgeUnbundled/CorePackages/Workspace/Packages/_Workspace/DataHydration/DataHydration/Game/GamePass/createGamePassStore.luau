local DiscoveryUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DiscoveryUtils")
local logResponseError = DiscoveryUtils.logResponseError
local discoveryEventErrorLogger = DiscoveryUtils.DiscoveryEventErrorLogger
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/Signals")

local createDataCache = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/createDataCache")
local createDataResolver = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/createDataResolver")
require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/DataHydrationTypes")

require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/Game/GamePass/GamePassStoreTypes")
local GamePassUrlBuilder = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/Game/GamePass/GamePassUrlBuilder")
local fetchGamePasses = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/Game/GamePass/fetchGamePasses")
local requestRevokeGamePassOwnership = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/Game/GamePass/requestRevokeGamePassOwnership")

local function createGamePassStore()
	local v5 = createDataCache()

	local v6 = createDataCache()
	local v7 = createDataResolver({
		cache = v6,
		supportsMultiGet = false,
		logError = function(p2)
			local v8 = if type(p2) == "table" and p2.StatusCode then p2.StatusCode else nil
			logResponseError("game-passes/v1/universes/.../game-passes", {
				StatusCode = v8
			})
			discoveryEventErrorLogger.reportError("GamePassStore", "Failed to fetch game passes", {
				err = tostring(p2)
			})
		end,
		fetchFn = function(p2, p3)
			return fetchGamePasses(p2):andThen(function(p4)
				local ids = {}

				for k, gamePass in p4.gamePasses do
					local id = tostring(gamePass.id)
					table.insert(ids, id)
					v5.updateItems({ [id] = gamePass })
				end

				return ids
			end)
		end
	})

	return {
		getPassesForUniverse = v7.getCachedItem,
		getAndFetchPassesForUniverse = v7.getAndFetchItem,
		fetchPassesForUniverse = v7.fetchItem,
		getGamePassInfo = v5.getItem,
		updateGamePassInfo = v5.updateItem,
		updateGamePassInfos = v5.updateItems,
		updateUniversePasses = v6.updateItems,
		revokeOwnership = function(p2)
			local signal, v8 = Signals.createSignal(nil)

			local function readInfo()
				return v5.getItem(p2).data(false)
			end
			local data = v5.getItem(p2).data(false)
			local v9

			if data and data.isOwned == true then
				v5.updateItem(p2, { id = data.id, isOwned = false })
				v9 = v5.getItem(p2).data(false)
			else
				v9 = nil
			end

			local function markRevoked()
				local data2 = v5.getItem(p2).data(false)

				if data2 and data2.isOwned == true then
					v5.updateItem(p2, { id = data2.id, isOwned = false })
				end

				v8({ type = "success" })
			end

			requestRevokeGamePassOwnership(p2):andThen(function()
				markRevoked()
			end, function(value)
				local statusCode = if type(value) == "table" and value.StatusCode then value.StatusCode else nil

				if statusCode == 409 then
					markRevoked()
					return
				end

				if v9 ~= nil and v5.getItem(p2).data(false) == v9 then
					v5.updateItem(p2, { id = v9.id, isOwned = true })
				end

				local v10

				if type(value) == "table" and value.StatusMessage then
					v10 = value.StatusMessage
				elseif type(value) == "string" then
					v10 = value
				end

				logResponseError(GamePassUrlBuilder.REVOKE_OWNERSHIP_ENDPOINT, {
					StatusCode = statusCode
				})
				local reportError = discoveryEventErrorLogger.reportError
				local v13 = {
					passId = p2,
					statusCode = statusCode,
					statusMessage = v10,
					httpError = 0
				}

				local v14 = if type(value) == "table" and value.HttpError then tostring(value.HttpError) else nil
				v13.httpError = v14
				reportError("GamePassStore", "Failed to revoke game pass ownership", v13)

				v8({
					type = "error",
					errorType = "NetworkError",
					statusCode = statusCode,
					statusMessage = v10
				})
			end)

			return signal
		end,
		clear = function()
			v6.clear()
			v7.clear()
			v5.clear()
		end,
		dispose = function()
			v7.dispose()
			v5.dispose()
		end
	}
end

return createGamePassStore
