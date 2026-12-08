local BuildExperience = script:FindFirstAncestor("BuildExperience")

local FFlagBuildExperiencePromptIsInExperienceTelemetry = require(BuildExperience.Flags.FFlagBuildExperiencePromptIsInExperienceTelemetry)
local chatConstants = require(BuildExperience.Chat.chatConstants)
local reportPromptFirstResponseLatency = require(BuildExperience.Telemetry.reportPromptFirstResponseLatency)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

local _ = { FirstResponse = "first_response", MidTurn = "mid_turn" }

local function createPromptLifecycleTelemetry(callback)
	local now = nil
	local v = nil
	local v2 = nil
	local v3 = false
	local v4 = false
	local v5 = false
	local thread = nil

	local function cancelStallTimer() -- 2 equivalent calls inferred from this helper
		if thread ~= nil then
			task.cancel(thread)
			thread = nil
		end
	end

	local function getMsSince(p: number?) -- 3 equivalent calls inferred from this helper
		if p == nil then
			return 0
		end

		return (math.max(0, (math.round((os.clock() - p) * 1000))))
	end

	local function getLifecycleParameters()
		local lifecycleParameters = {
			elapsedMs = tostring(getMsSince(now)), -- inferred equivalent call
			receivedResponse = tostring(v2 ~= nil),
			stalled = tostring(v3)
		}

		if v2 ~= nil then
			lifecycleParameters.firstResponseMs = tostring(v2)
		end

		return lifecycleParameters
	end

	local function reportStall(PROMPT_STALL_SECONDS: number)
		v3 = true

		local lifecycleParameters = getLifecycleParameters()
		lifecycleParameters.stage = v2 == nil and "first_response" or "mid_turn"

		lifecycleParameters.idleMs = tostring(getMsSince(v)) -- inferred equivalent call
		lifecycleParameters.thresholdSeconds = tostring(PROMPT_STALL_SECONDS)

		if FFlagBuildExperiencePromptIsInExperienceTelemetry then
			lifecycleParameters.isInExperience = game.GameId == 0 and "false" or "true"
		end

		sendBuildExperienceEvent("SEND_PROMPT_STALLED", callback(), lifecycleParameters)
	end

	local function scheduleStallCheck(duration: number)
		thread = task.delay(duration, function()
			thread = nil

			if v5 or v4 or v == nil then
				return
			end

			local PROMPT_STALL_SECONDS = chatConstants.PROMPT_STALL_SECONDS
			local v6 = PROMPT_STALL_SECONDS - (os.clock() - v)

			if v6 > 0 then
				scheduleStallCheck(v6)
			else
				reportStall(PROMPT_STALL_SECONDS)
			end
		end)
	end

	local function finish() -- 1 equivalent call inferred from this helper
		v5 = true
		cancelStallTimer() -- inferred equivalent call
	end

	return {
		start = function()
			if now ~= nil or v5 then
				return
			end

			now = os.clock()
			v = now
			sendBuildExperienceEvent(
				"SEND_PROMPT_START",
				callback(),
				FFlagBuildExperiencePromptIsInExperienceTelemetry and {
					isInExperience = game.GameId == 0 and "false" or "true"
				} or nil
			)

			local PROMPT_STALL_SECONDS = chatConstants.PROMPT_STALL_SECONDS
			thread = task.delay(PROMPT_STALL_SECONDS, function()
				thread = nil

				if v5 or v4 or v == nil then
					return
				end

				local PROMPT_STALL_SECONDS2 = chatConstants.PROMPT_STALL_SECONDS
				local v6 = PROMPT_STALL_SECONDS2 - (os.clock() - v)

				if v6 > 0 then
					scheduleStallCheck(v6)
				else
					reportStall(PROMPT_STALL_SECONDS2)
				end
			end)
		end,
		markActivity = function(p)
			if now == nil or v5 then
				return
			end

			v = os.clock()
			v4 = p.isWaitingOnUser

			if p.hasResponse and v2 == nil then
				local msSince = getMsSince(now) -- inferred equivalent call
				v2 = msSince

				reportPromptFirstResponseLatency(msSince, v3)
			end

			if v4 then
				cancelStallTimer() -- inferred equivalent call
			elseif thread == nil then
				local PROMPT_STALL_SECONDS = chatConstants.PROMPT_STALL_SECONDS
				thread = task.delay(PROMPT_STALL_SECONDS, function()
					thread = nil

					if v5 or v4 or v == nil then
						return
					end

					local PROMPT_STALL_SECONDS2 = chatConstants.PROMPT_STALL_SECONDS
					local v6 = PROMPT_STALL_SECONDS2 - (os.clock() - v)

					if v6 > 0 then
						scheduleStallCheck(v6)
					else
						reportStall(PROMPT_STALL_SECONDS2)
					end
				end)
			end
		end,
		reportUserStop = function()
			if now == nil or v5 then
				return
			end

			local lifecycleParameters = getLifecycleParameters()

			if FFlagBuildExperiencePromptIsInExperienceTelemetry then
				lifecycleParameters.isInExperience = game.GameId == 0 and "false" or "true"
			end

			sendBuildExperienceEvent("SEND_PROMPT_STOPPED", callback(), lifecycleParameters)
			finish() -- inferred equivalent call
		end,
		finish = finish,
		getLifecycleParameters = getLifecycleParameters
	}
end

return createPromptLifecycleTelemetry
