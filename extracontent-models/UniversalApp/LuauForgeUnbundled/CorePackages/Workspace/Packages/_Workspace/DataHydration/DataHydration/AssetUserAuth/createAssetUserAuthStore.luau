require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/HttpClient")
local statusCodes = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/Http").StatusCodes

local createDataCache = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/createDataCache")
local createDataResolver = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/createDataResolver")
require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/DataHydrationTypes")

local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/Promise")

local FFlagAssetUserAuthPollUntilDoneOptions = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/AssetUserAuth/FFlagAssetUserAuthPollUntilDoneOptions")

local fetchAssetUserAuth = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/AssetUserAuth/fetchAssetUserAuth")
require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/AssetUserAuth/AssetUserAuthStoreTypes")

local function ALWAYS_REFRESH(): boolean
	return true
end

local function resolvePollSchedule(options)
	local v5 = options or {}
	local intervalSeconds = v5.intervalSeconds or 2
	local timeoutSeconds = v5.timeoutSeconds or 60

	if intervalSeconds <= 0 then
		error(`PollOptions.intervalSeconds must be greater than 0, got {intervalSeconds}`)
	end

	if timeoutSeconds <= 0 then
		error(`PollOptions.timeoutSeconds must be greater than 0, got {timeoutSeconds}`)
	end

	return intervalSeconds, timeoutSeconds
end

local function isPermanentFailure(p2): boolean
	return statusCodes.BAD_REQUEST <= p2
		and p2 < statusCodes.INTERNAL_SERVER_ERROR
		and p2 ~= statusCodes.REQUEST_TIMEOUT
		and p2 ~= statusCodes.TOO_MANY_REQUESTS
end

local function createAssetUserAuthStore(options)
	local v5 = options or {}
	local v6 = { network = v5.network, baseUrl = v5.baseUrl }

	local v7 = { network = v5.network, baseUrl = v5.baseUrl, retry = false }

	local v8 = createDataCache()
	local v9 = createDataResolver({
		cache = v8,
		supportsMultiGet = false,
		fetchFn = function(p2, p3)
			return fetchAssetUserAuth.fetchOperation(p2, v6)
		end
	})

	local function seedAndReturn(p2)
		local path = p2.path

		if typeof(path) == "string" and #path > 0 then
			local v10 = string.match(path, "operations/(.+)$") or path
			v8.updateItem(v10, p2)
		end

		return p2
	end

	return {
		patchAssetIcon = function(p2, p3)
			return fetchAssetUserAuth.patchAssetIcon(p2, p3, v6):andThen(function(p4)
				local path = p4.path

				if typeof(path) == "string" and #path > 0 then
					local v10 = string.match(path, "operations/(.+)$") or path
					v8.updateItem(v10, p4)
				end

				return p4
			end)
		end,
		updateIcon = function(p2, p3)
			return fetchAssetUserAuth.updateIcon(p2, p3, v6):andThen(seedAndReturn)
		end,
		getAsset = function(p2, p3)
			return fetchAssetUserAuth.getAsset(p2, p3, v6)
		end,
		getPreviews = function(p2)
			return fetchAssetUserAuth.getPreviews(p2, v6)
		end,
		updatePreviews = function(p2, p3)
			return fetchAssetUserAuth.updatePreviews(p2, p3, v6):andThen(seedAndReturn)
		end,
		createImageAsset = function(p2, p3, p4)
			return fetchAssetUserAuth.createImageAsset(p2, p3, p4, v6):andThen(seedAndReturn)
		end,
		pollUntilDone = function(value, p2)
			local v10, v11

			if FFlagAssetUserAuthPollUntilDoneOptions then
				local v12
				v10, v12 = resolvePollSchedule(p2)

				v11 = math.max(1, (math.ceil(v12 / v10)))
			else
				v11 = 30
				v10 = 2
			end

			if typeof(value) ~= "string" then
				local path = value.path or ""
				value = string.match(path, "operations/(.+)$") or value.operationId or path
			end

			return Promise.new(function(callback, callback2)
				local count = 0
				local count2 = 0
				local function poll()
					count += 1
					local v12 = value
					fetchAssetUserAuth.fetchOperation(v12, v6):andThen(function(p3)
						v8.updateItem(v12, p3)
						return p3
					end):andThen(function(p3)
						count2 = 0

						if p3.done then
							if p3.error then
								callback2(p3.error.message or "Operation failed")
							else
								callback({ status = "done", operation = p3 })
							end
						elseif v11 <= count then
							callback({ status = "timed_out", operationId = value })
						else
							task.delay(v10, poll)
						end
					end):catch(function(p3)
						count2 += 1

						if count2 <= 3 then
							local v13 = v10 * (math.pow)(2, count2 - 1)
							task.delay(v13, poll)
						else
							callback2(p3)
						end
					end)
				end

				poll()
			end)
		end,
		pollModeration = function(p2, p3)
			local pollSchedule, v10 = resolvePollSchedule(p3)

			return Promise.new(function(callback, p4, callback2)
				local flag = false
				local v11 = nil
				local thread = nil
				local total = 0
				local count = 0

				callback2(function()
					flag = true

					if v11 ~= nil then
						v11:cancel()
					end

					if thread ~= nil then
						task.cancel(thread)
					end
				end)

				local fn

				local function pollAfter(duration)
					if v10 <= total + duration then
						callback({ status = "timed_out", assetId = p2 })
						return
					end

					total += duration
					thread = task.delay(duration, fn)
				end

				local function retryAfterFailure()
					count += 1
					local v12 = pollSchedule * math.pow(2, (math.min)(count, 3) - 1)

					if v10 <= total + v12 then
						callback({ status = "timed_out", assetId = p2 })
						return
					end

					total += v12
					thread = task.delay(v12, fn)
				end

				fn = function()
					thread = nil

					if flag then
						return
					end

					local asset = fetchAssetUserAuth.getAsset(p2, "moderationResult", v7)
					v11 = asset
					asset:andThen(function(p5)
						if flag then
							return
						end

						if typeof(p5) == "table" then
							count = 0
							local moderationResult = p5.moderationResult
							local moderationState = if moderationResult then moderationResult.moderationState else nil

							if moderationState == "Approved" then
								callback({ status = "approved", asset = p5 })
								return
							end

							if moderationState ~= nil and moderationState ~= "Reviewing" then
								callback({ status = "rejected", asset = p5 })

								return
							end

							local v12 = pollSchedule

							if v10 <= total + v12 then
								callback({ status = "timed_out", assetId = p2 })
								return
							end

							total += v12
							thread = task.delay(v12, fn)
						else
							count += 1
							local v12 = pollSchedule * math.pow(2, (math.min)(count, 3) - 1)

							if v10 <= total + v12 then
								callback({ status = "timed_out", assetId = p2 })
								return
							end

							total += v12
							thread = task.delay(v12, fn)
						end
					end, function(p5)
						if flag then
							return
						end

						local response = if typeof(p5) == "table" then p5.response else nil

						if response ~= nil then
							local statusCode = response.statusCode
							local v12

							if
								statusCodes.BAD_REQUEST <= statusCode
								and statusCode < statusCodes.INTERNAL_SERVER_ERROR
								and statusCode ~= statusCodes.REQUEST_TIMEOUT
							then
								v12 = statusCode ~= statusCodes.TOO_MANY_REQUESTS
							else
								v12 = false
							end

							if v12 then
								callback({
									status = "failed",
									assetId = p2,
									statusCode = response.statusCode
								})

								return
							end
						end

						count += 1
						local v12 = pollSchedule * math.pow(2, (math.min)(count, 3) - 1)

						if v10 <= total + v12 then
							callback({ status = "timed_out", assetId = p2 })
							return
						end

						total += v12
						thread = task.delay(v12, fn)
					end)
				end

				fn()
			end)
		end,
		getOperation = v9.getCachedItem,
		fetchOperation = v9.fetchItem,
		getAndFetchOperation = function(p2)
			return v9.getAndFetchItem(p2, ALWAYS_REFRESH)
		end,
		refreshOperation = function(p2)
			return fetchAssetUserAuth.fetchOperation(p2, v6):andThen(function(p3)
				v8.updateItem(p2, p3)
				return p3
			end)
		end,
		updateOperation = v8.updateItem,
		clear = v9.clear,
		dispose = v9.dispose
	}
end

return createAssetUserAuthStore
