local Players = game:GetService("Players")

local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local parent = AvatarExperienceSearch.Parent

local Signals = require(parent.Signals)
local Loggers = require(parent.Loggers)
local mutedError = Loggers.mutedError

local getTrendingSearchQueries = require(AvatarExperienceSearch.Api.GetTrendingSearchQueries.getTrendingSearchQueries)
local getLocalUserId = require(AvatarExperienceSearch.Utils.getLocalUserId)
local FIntAXMaxTrendingSearchQueries = require(AvatarExperienceSearch.Flags.FIntAXMaxTrendingSearchQueries)

local function capQueries(list)
	if #list <= FIntAXMaxTrendingSearchQueries then
		return list
	end

	return table.move(list, 1, FIntAXMaxTrendingSearchQueries, 1, {})
end

local function createTrendingSearchQueriesStore()
	local signal, v = Signals.createSignal({})

	local lastTime = nil
	local v2 = nil
	local v3 = false

	local function isCacheFresh(): boolean -- 1 equivalent call inferred from this helper
		return lastTime ~= nil and os.clock() - lastTime < 3600
	end

	local function fetchQueriesIfNeeded(p)
		local localUserId = getLocalUserId(Players)

		if lastTime ~= nil and localUserId ~= v2 then
			lastTime = nil
			v2 = nil
			v({})
		end

		if not v3 and not isCacheFresh() then -- inferred equivalent call
			v3 = true

			local flag = false
			local v4 = false
			local trendingSearchQueries, v5 = getTrendingSearchQueries(p)

			trendingSearchQueries:andThen(function(p2)
				if flag then
					return
				end

				v4 = true
				v3 = false
				lastTime = os.clock()
				v2 = localUserId
				v(capQueries(p2))
			end, function(p2)
				if flag then
					return
				end

				v4 = true
				v3 = false
				mutedError(`Failed to fetch trending search queries: {tostring(p2)}`)
			end)

			return function()
				if flag or v4 then
					return
				end

				flag = true
				v3 = false
				v5()
			end
		end

		return function() end
	end

	return { getQueries = signal, fetchQueriesIfNeeded = fetchQueriesIfNeeded }
end

return createTrendingSearchQueriesStore
