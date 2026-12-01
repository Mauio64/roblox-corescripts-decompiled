local DataHydration = script:FindFirstAncestor("DataHydration")
local parent = DataHydration.Parent

local DiscoveryUtils = require(parent.DiscoveryUtils)
local logResponseError = DiscoveryUtils.logResponseError
local DiscoveryEventErrorLogger = DiscoveryUtils.DiscoveryEventErrorLogger
local Signals = require(parent.Signals)
local Http = require(parent.Http)
local StatusCodes = Http.StatusCodes

local createDataCache = require(DataHydration.createDataCache)
require(DataHydration.DataHydrationTypes)
local DataHydrationUtils = require(DataHydration.DataHydrationUtils)
local SharedFlags = require(parent.SharedFlags)
local FFlagDataHydrationAccountReset = SharedFlags.FFlagDataHydrationAccountReset

local GamePassVoteDerivedFields = require(script.Parent.GamePassVoteDerivedFields)
require(script.Parent.GamePassVoteStoreTypes)
local requestGamePassVote = require(script.Parent.requestGamePassVote)

local function countFor(flag: boolean?, flag2: boolean): number -- 4 equivalent calls inferred from this helper
	return if flag == flag2 then 1 else 0
end

local function applyUserVote(data, userVote: boolean?)
	return {
		totalUpVotes = math.max(0, data.totalUpVotes - countFor(data.userVote, true) + countFor(userVote, true)), -- inferred equivalent call
		totalDownVotes = math.max(0, data.totalDownVotes - countFor(data.userVote, false) + countFor(userVote, false)), -- inferred equivalent call
		userVote = userVote
	}
end

local function createGamePassVoteStore(p)
	local observeLocalPlayerUserId = p and p.observeLocalPlayerUserId or DataHydrationUtils.observeLocalPlayerUserId

	local dataCache = createDataCache(nil, nil, FFlagDataHydrationAccountReset and {
		observeLocalUser = false
	} or nil)

	local v = {}
	local v2 = {}
	local v3 = {}
	local v4 = {}
	local v5 = {}

	local count = 0

	local function nextSequence(p2: string) -- 3 equivalent calls inferred from this helper
		local sequence = (v[p2] or 0) + 1
		v[p2] = sequence
		return sequence
	end

	local function confirm(p2: string, p3, p4: number) -- 2 equivalent calls inferred from this helper
		if (v5[p2] or 0) < p4 then
			v4[p2] = p3
			v5[p2] = p4
		end
	end

	local function showConfirmedUnlessPending(p2: string) -- 1 equivalent call inferred from this helper
		local v6 = v4[p2]

		if v6 and not v3[p2] then
			dataCache.replaceItem(p2, v6)
		end
	end

	local function updateUserVote(gamePassId: string, userVote: boolean?, flag: boolean?)
		local signal, v6 = Signals.createSignal(nil)
		local sequence = nextSequence(gamePassId) -- inferred equivalent call
		local v7 = count
		v2[gamePassId] = sequence
		v3[gamePassId] = true
		local function settle() -- 2 equivalent calls inferred from this helper
			if v2[gamePassId] == sequence then
				v3[gamePassId] = nil
			end

			showConfirmedUnlessPending(gamePassId) -- inferred equivalent call
		end

		local data = dataCache.getItem(gamePassId).data(false)

		if data and not flag then
			dataCache.replaceItem(gamePassId, applyUserVote(data, userVote))
		end

		requestGamePassVote(gamePassId, userVote):andThen(function(p2)
			local v8 = v2[gamePassId] == sequence
			local v9 = {
				totalUpVotes = p2.upVotes,
				totalDownVotes = p2.downVotes,
				userVote = userVote
			}
			local v10

			if v8 then
				local gamePassId2 = gamePassId
				v10 = (v[gamePassId2] or 0) + 1
				v[gamePassId2] = v10
			else
				v10 = sequence
			end

			confirm(gamePassId, v9, v10) -- inferred equivalent call
			settle() -- inferred equivalent call
			v6({ type = "success" })
		end, function(data2)
			local v8 = v2[gamePassId] == sequence
			local v9

			if type(data2) == "table" then
				v9 = data2.refused == true
			else
				v9 = false
			end

			local statusCode

			if type(data2) == "table" then
				statusCode = data2.StatusCode
			end

			local reasonForNotVoteable

			if statusCode == StatusCodes.TOO_MANY_REQUESTS then
				reasonForNotVoteable = "FloodCheckThresholdMet"
			elseif type(data2) == "table" then
				reasonForNotVoteable = data2.reasonForNotVoteable
			end

			if not v9 then
				logResponseError("voting-api/vote/game-pass", { StatusCode = statusCode })
				DiscoveryEventErrorLogger.reportError("GamePassVoteStore", "Failed to update game pass vote", {
					gamePassId = gamePassId,
					statusCode = statusCode
				})
			end

			settle() -- inferred equivalent call

			if v7 ~= count then
				v6({ type = "superseded" })
			elseif v9 or v8 then
				v6({ type = "error", reasonForNotVoteable = reasonForNotVoteable })
			else
				v6({ type = "superseded" })
			end
		end)

		return signal
	end

	local function clear()
		count += 1

		for k, v6 in v do
			v[k] = v6 + 1
			v5[k] = v6 + 1
		end

		table.clear(v4)
		table.clear(v2)
		table.clear(v3)
		dataCache.clear()
	end

	local v6 = observeLocalPlayerUserId(clear)
	return {
		getGamePassVote = function(p2: string)
			return (dataCache.getItem(p2))
		end,
		updateGamePassVotes = function(items)
			local v7 = {}

			for k, item in items do
				confirm(k, item, nextSequence(k)) -- inferred equivalent call

				if not v3[k] then
					v7[k] = item
				end
			end

			dataCache.replaceItems(v7)
		end,
		markGamePassVoteUnavailable = function(p2: string)
			v4[p2] = nil
			v5[p2] = nextSequence(p2) -- inferred equivalent call
			dataCache.replaceItem(p2, nil)
		end,
		updateUserVote = updateUserVote,
		calculateDerivedField = GamePassVoteDerivedFields.calculateDerivedField,
		clear = clear,
		dispose = function()
			v6()
			dataCache.dispose()
		end
	}
end

return createGamePassVoteStore
