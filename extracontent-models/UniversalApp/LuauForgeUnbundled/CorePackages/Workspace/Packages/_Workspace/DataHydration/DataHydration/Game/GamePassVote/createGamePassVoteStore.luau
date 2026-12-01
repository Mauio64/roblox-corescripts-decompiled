local DiscoveryUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DiscoveryUtils")
local logResponseError = DiscoveryUtils.logResponseError
local discoveryEventErrorLogger = DiscoveryUtils.DiscoveryEventErrorLogger
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/Signals")
local statusCodes = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/Http").StatusCodes

local createDataCache = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/createDataCache")
require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/DataHydrationTypes")
local DataHydrationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/DataHydrationUtils")
local fFlagDataHydrationAccountReset = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/SharedFlags").FFlagDataHydrationAccountReset

local GamePassVoteDerivedFields = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/Game/GamePassVote/GamePassVoteDerivedFields")
require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/Game/GamePassVote/GamePassVoteStoreTypes")
local requestGamePassVote = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/Game/GamePassVote/requestGamePassVote")

local function countFor(p2, p3): number
	if p2 == p3 then
		return 1
	end

	return 0
end

local function applyUserVote(data, p2)
	return {
		totalUpVotes = math.max(
			0,
			data.totalUpVotes - (data.userVote == true and 1 or 0) + (p2 == true and 1 or 0)
		),
		totalDownVotes = math.max(
			0,
			data.totalDownVotes - (data.userVote == false and 1 or 0) + (p2 == false and 1 or 0)
		),
		userVote = p2
	}
end

local function createGamePassVoteStore(p2)
	local observeLocalPlayerUserId = p2 and p2.observeLocalPlayerUserId or DataHydrationUtils.observeLocalPlayerUserId

	local v5 = createDataCache(nil, nil, fFlagDataHydrationAccountReset and {
		observeLocalUser = false
	} or nil)

	local v6 = {}
	local v7 = {}
	local v8 = {}
	local v9 = {}
	local v10 = {}

	local count = 0

	local function nextSequence(p3)
		local sequence = (v6[p3] or 0) + 1
		v6[p3] = sequence
		return sequence
	end

	local function confirm(p3, p4, p5)
		if (v10[p3] or 0) < p5 then
			v9[p3] = p4
			v10[p3] = p5
		end
	end

	local function showConfirmedUnlessPending(p3)
		local v11 = v9[p3]

		if v11 and not v8[p3] then
			v5.replaceItem(p3, v11)
		end
	end

	local function updateUserVote(p3, p4, p5)
		local signal, v11 = Signals.createSignal(nil)
		local v12 = (v6[p3] or 0) + 1
		v6[p3] = v12

		local v13 = count
		v7[p3] = v12
		v8[p3] = true
		local function settle()
			if v7[p3] == v12 then
				v8[p3] = nil
			end

			local v14 = p3
			local v15 = v9[v14]

			if v15 and not v8[v14] then
				v5.replaceItem(v14, v15)
			end
		end

		local data = v5.getItem(p3).data(false)

		if data and not p5 then
			v5.replaceItem(p3, applyUserVote(data, p4))
		end

		requestGamePassVote(p3, p4):andThen(function(p6)
			local v14 = v7[p3] == v12
			local v15 = p3
			local v16 = {
				totalUpVotes = p6.upVotes,
				totalDownVotes = p6.downVotes,
				userVote = p4
			}
			local v17

			if v14 then
				local v18 = p3
				v17 = (v6[v18] or 0) + 1
				v6[v18] = v17
			else
				v17 = v12
			end

			if (v10[v15] or 0) < v17 then
				v9[v15] = v16
				v10[v15] = v17
			end

			if v7[p3] == v12 then
				v8[p3] = nil
			end

			local v18 = p3
			local v19 = v9[v18]

			if v19 and not v8[v18] then
				v5.replaceItem(v18, v19)
			end

			v11({ type = "success" })
		end, function(data2)
			local v14 = v7[p3] == v12
			local v15 = type(data2) == "table" and data2.refused == true
			local statusCode = if type(data2) == "table" then data2.StatusCode else nil
			local v16

			if statusCode == statusCodes.TOO_MANY_REQUESTS then
				v16 = "FloodCheckThresholdMet"
			elseif type(data2) == "table" then
				v16 = data2.reasonForNotVoteable
			end

			if not v15 then
				logResponseError("voting-api/vote/game-pass", {
					StatusCode = statusCode
				})
				discoveryEventErrorLogger.reportError(
					"GamePassVoteStore",
					"Failed to update game pass vote",
					{ gamePassId = p3, statusCode = statusCode }
				)
			end

			if v7[p3] == v12 then
				v8[p3] = nil
			end

			local v17 = p3
			local v18 = v9[v17]

			if v18 and not v8[v17] then
				v5.replaceItem(v17, v18)
			end

			if v13 ~= count then
				v11({ type = "superseded" })
			elseif v15 or v14 then
				v11({ type = "error", reasonForNotVoteable = v16 })
			else
				v11({ type = "superseded" })
			end
		end)

		return signal
	end

	local function clear()
		count += 1

		for k, v11 in v6 do
			v6[k] = v11 + 1
			v10[k] = v11 + 1
		end

		table.clear(v9)
		table.clear(v7)
		table.clear(v8)
		v5.clear()
	end

	local v11 = observeLocalPlayerUserId(clear)
	return {
		getGamePassVote = function(p3)
			return (v5.getItem(p3))
		end,
		updateGamePassVotes = function(items)
			local v12 = {}

			for k, item in items do
				local v13 = (v6[k] or 0) + 1
				v6[k] = v13

				if (v10[k] or 0) < v13 then
					v9[k] = item
					v10[k] = v13
				end

				if not v8[k] then
					v12[k] = item
				end
			end

			v5.replaceItems(v12)
		end,
		markGamePassVoteUnavailable = function(p3)
			v9[p3] = nil
			local v12 = v10
			local v13 = (v6[p3] or 0) + 1
			v6[p3] = v13

			v12[p3] = v13
			v5.replaceItem(p3, nil)
		end,
		updateUserVote = updateUserVote,
		calculateDerivedField = GamePassVoteDerivedFields.calculateDerivedField,
		clear = clear,
		dispose = function()
			v11()
			v5.dispose()
		end
	}
end

return createGamePassVoteStore
