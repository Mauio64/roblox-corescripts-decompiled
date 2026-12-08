local DataHydration = script:FindFirstAncestor("DataHydration")
local parent = DataHydration.Parent

require(parent.HttpClient)
local Http = require(parent.Http)
local StatusCodes = Http.StatusCodes

local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)
require(DataHydration.DataHydrationTypes)

local Promise = require(parent.Promise)

local FFlagAssetUserAuthPollUntilDoneOptions = require(script.Parent.FFlagAssetUserAuthPollUntilDoneOptions)

local fetchAssetUserAuth = require(script.Parent.fetchAssetUserAuth)
require(script.Parent.AssetUserAuthStoreTypes)

local function ALWAYS_REFRESH(): boolean
	return true
end

local function resolvePollSchedule(options)
	local v = options or {}
	local intervalSeconds = v.intervalSeconds or 2
	local timeoutSeconds = v.timeoutSeconds or 60

	if intervalSeconds <= 0 then
		error(`PollOptions.intervalSeconds must be greater than 0, got {intervalSeconds}`)
	end

	if timeoutSeconds <= 0 then
		error(`PollOptions.timeoutSeconds must be greater than 0, got {timeoutSeconds}`)
	end

	return intervalSeconds, timeoutSeconds
end

local function isPermanentFailure(statusCode: number): boolean -- 1 equivalent call inferred from this helper
	return StatusCodes.BAD_REQUEST <= statusCode
		and statusCode < StatusCodes.INTERNAL_SERVER_ERROR
		and statusCode ~= StatusCodes.REQUEST_TIMEOUT
		and statusCode ~= StatusCodes.TOO_MANY_REQUESTS
end

local function createAssetUserAuthStore(options)
	local v = options or {}
	local v2 = { network = v.network, baseUrl = v.baseUrl }

	local v3 = { network = v.network, baseUrl = v.baseUrl, retry = false }

	local dataCache = createDataCache()
	local dataResolver = createDataResolver({
		cache = dataCache,
		supportsMultiGet = false,
		fetchFn = function(p: string, _)
			return fetchAssetUserAuth.fetchOperation(p, v2)
		end
	})

	local function refreshOperation(value: string) -- 1 equivalent call inferred from this helper
		return fetchAssetUserAuth.fetchOperation(value, v2):andThen(function(p)
			dataCache.updateItem(value, p)
			return p
		end)
	end

	local function seedAndReturn(p)
		local path = p.path

		if typeof(path) == "string" and #path > 0 then
			local v4 = string.match(path, "operations/(.+)$") or path
			dataCache.updateItem(v4, p)
		end

		return p
	end

	return {
		patchAssetIcon = function(p: string, p2)
			return fetchAssetUserAuth.patchAssetIcon(p, p2, v2):andThen(function(p3)
				local path = p3.path

				if typeof(path) == "string" and #path > 0 then
					local v4 = string.match(path, "operations/(.+)$") or path
					dataCache.updateItem(v4, p3)
				end

				return p3
			end)
		end,
		updateIcon = function(p: string, p2: string)
			return fetchAssetUserAuth.updateIcon(p, p2, v2):andThen(seedAndReturn)
		end,
		getAsset = function(p: string, p2: string?)
			return fetchAssetUserAuth.getAsset(p, p2, v2)
		end,
		getPreviews = function(p: string)
			return fetchAssetUserAuth.getPreviews(p, v2)
		end,
		updatePreviews = function(p: string, p2)
			return fetchAssetUserAuth.updatePreviews(p, p2, v2):andThen(seedAndReturn)
		end,
		createImageAsset = function(p: string, p2: string, p3)
			return fetchAssetUserAuth.createImageAsset(p, p2, p3, v2):andThen(seedAndReturn)
		end,
		pollUntilDone = function(operationId, p)
			local v4, v5

			if FFlagAssetUserAuthPollUntilDoneOptions then
				local v6
				v4, v6 = resolvePollSchedule(p)

				v5 = math.max(1, (math.ceil(v6 / v4)))
			else
				v5 = 30
				v4 = 2
			end

			if typeof(operationId) ~= "string" then
				local path = operationId.path or ""
				operationId = string.match(path, "operations/(.+)$") or operationId.operationId or path
			end

			return Promise.new(function(callback, callback2)
				local count = 0
				local count2 = 0
				local function poll()
					count += 1

					refreshOperation(operationId):andThen(function(operation) -- inferred equivalent call
						count2 = 0

						if operation.done then
							if operation.error then
								callback2(operation.error.message or "Operation failed")
							else
								callback({ status = "done", operation = operation })
							end
						elseif v5 <= count then
							callback({ status = "timed_out", operationId = operationId })
						else
							task.delay(v4, poll)
						end
					end):catch(function(p2)
						count2 += 1

						if count2 <= 3 then
							local v6 = v4 * math.pow(2, count2 - 1)
							task.delay(v6, poll)
						else
							callback2(p2)
						end
					end)
				end

				poll()
			end)
		end,
		pollModeration = function(assetId: string, p)
			local pollSchedule, v4 = resolvePollSchedule(p)

			return Promise.new(function(callback, _, callback2)
				local flag = false
				local v5 = nil
				local thread = nil
				local total = 0
				local count = 0

				callback2(function()
					flag = true

					if v5 ~= nil then
						v5:cancel()
					end

					if thread ~= nil then
						task.cancel(thread)
					end
				end)

				local fn

				local function pollAfter(duration: number) -- 2 equivalent calls inferred from this helper
					if v4 <= total + duration then
						callback({ status = "timed_out", assetId = assetId })
						return
					end

					total += duration
					thread = task.delay(duration, fn)
				end

				local function retryAfterFailure() -- 2 equivalent calls inferred from this helper
					count += 1
					pollAfter(pollSchedule * math.pow(2, math.min(count, 3) - 1)) -- inferred equivalent call
				end

				fn = function()
					thread = nil

					if flag then
						return
					end

					local asset = fetchAssetUserAuth.getAsset(assetId, "moderationResult", v3)
					v5 = asset
					asset:andThen(function(asset2)
						if flag then
							return
						end

						if typeof(asset2) == "table" then
							count = 0
							local moderationResult = asset2.moderationResult
							local moderationState

							if moderationResult then
								moderationState = moderationResult.moderationState
							end

							if moderationState == "Approved" then
								callback({ status = "approved", asset = asset2 })
								return
							end

							if moderationState ~= nil and moderationState ~= "Reviewing" then
								callback({ status = "rejected", asset = asset2 })

								return
							end

							pollAfter(pollSchedule) -- inferred equivalent call
						else
							retryAfterFailure() -- inferred equivalent call
						end
					end, function(p2)
						if flag then
							return
						end

						local response

						if typeof(p2) == "table" then
							response = p2.response
						end

						if response ~= nil and isPermanentFailure(response.statusCode) then -- inferred equivalent call
							callback({
								status = "failed",
								assetId = assetId,
								statusCode = response.statusCode
							})

							return
						end

						retryAfterFailure() -- inferred equivalent call
					end)
				end

				fn()
			end)
		end,
		getOperation = dataResolver.getCachedItem,
		fetchOperation = dataResolver.fetchItem,
		getAndFetchOperation = function(p: string)
			return dataResolver.getAndFetchItem(p, ALWAYS_REFRESH)
		end,
		refreshOperation = refreshOperation,
		updateOperation = dataCache.updateItem,
		clear = dataResolver.clear,
		dispose = dataResolver.dispose
	}
end

return createAssetUserAuthStore
