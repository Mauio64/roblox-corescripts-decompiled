local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local parent = TimeToInteractiveTracker.Parent
local Logger = require(TimeToInteractiveTracker.Logger)
local v = Logger:new(script.Name)

require(script.Parent.Parent.types)

local now = require(script.Parent.Parent.Parent.Utils.now)
local sendTTIStat = require(TimeToInteractiveTracker.Utils.sendTTIStat)
local sendTTIStatAtFirstFrame = require(TimeToInteractiveTracker.Utils.sendTTIStatAtFirstFrame)
local buildTTIStatArgs = require(TimeToInteractiveTracker.Utils.buildTTIStatArgs)
local Util = require(TimeToInteractiveTracker.Utils.Util)
local SharedFlags = require(parent.SharedFlags)
local FFlagLuaAppNavTTIMeasurementV2 = SharedFlags.FFlagLuaAppNavTTIMeasurementV2
local SharedFlags2 = require(parent.SharedFlags)
local FFlagTTIEventStreamPlaySessionContext = SharedFlags2.FFlagTTIEventStreamPlaySessionContext

return function(callback, p)
	local function endEvent(statName: string, data, flag: boolean) -- 2 equivalent calls inferred from this helper
		local v2 = nil
		local v3 = nil
		local v4 = false
		local v5 = not data or data.cleanupAfterSend == nil or data.cleanupAfterSend
		local samplingRateOverride

		if data then
			samplingRateOverride = data.samplingRateOverride
		else
			samplingRateOverride = nil
		end

		callback(function(p2)
			local v6 = p2[statName]

			if v6 == nil then
				if FFlagLuaAppNavTTIMeasurementV2 and p and p[statName] then
					return p2
				end

				v:warning(`called before trackStart for eventName={statName}`)
				return p2
			else
				if v6.startTime == nil then
					v:warning(`called before trackStart for eventName={statName}`)
					return p2
				end

				local endTime = now()

				local deltaMs = (endTime - v6.startTime) * 1000
				v4 = v6.sent ~= true

				if v4 then
					v2 = endTime
					local v7 = {
						statName = statName,
						startTime = v6.startTime,
						metaData = v6.metadata,
						milestones = v6.milestones,
						samplingRateOverride = samplingRateOverride,
						playSessionId = 0,
						universeId = 0
					}
					local playSessionId

					if FFlagTTIEventStreamPlaySessionContext and data then
						playSessionId = data.playSessionId
					end

					v7.playSessionId = playSessionId
					local universeId

					if FFlagTTIEventStreamPlaySessionContext and data then
						universeId = data.universeId
					end

					v7.universeId = universeId
					v3 = v7
				end

				local clone = table.clone(p2)

				if v4 and v5 then
					clone[statName] = nil
					return clone
				end

				local v7 = {
					startTime = v6.startTime,
					endTime = endTime,
					deltaMs = deltaMs,
					sent = true,
					metadata = table.clone(v6.metadata),
					milestones = 0
				}
				local milestones

				if v6.milestones then
					milestones = Util.deepCloneMilestones(v6.milestones)
				end

				v7.milestones = milestones
				clone[statName] = v7

				return clone
			end
		end)

		if v3 == nil or v2 == nil then
			return
		end

		if not flag then
			sendTTIStat(buildTTIStatArgs(v3, v2))
			return
		end

		local v6 = v3
		local v7

		if not v5 then
			v7 = callback
		end

		sendTTIStatAtFirstFrame(v6, v7)
	end

	local function trackEnd(statName: string, data)
		endEvent(statName, data, false) -- inferred equivalent call
	end

	local function trackEndAtNextFrame(statName: string, data)
		endEvent(statName, data, true) -- inferred equivalent call
	end

	return trackEnd, trackEndAtNextFrame
end
