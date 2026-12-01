local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")

local CloudPlayTelemetry = require(InExperienceCloudPlay.CloudPlayTelemetry)
local getCloudClientService = require(InExperienceCloudPlay.getCloudClientService)

local function getSecondsLeft() -- 2 equivalent calls inferred from this helper
	local cloudClientService = getCloudClientService()

	if cloudClientService and not (cloudClientService.SessionTimeLimit <= 0) then
		return cloudClientService.SessionTimeLimit - cloudClientService:GetSessionElapsedTime()
	end

	return nil
end

local function hasTimeRunOut(): boolean -- 2 equivalent calls inferred from this helper
	local secondsLeft = getSecondsLeft() -- inferred equivalent call
	return secondsLeft ~= nil and secondsLeft <= 0
end

local function createRestyleSessionTelemetry()
	local v = 0
	local flag = false
	local v2 = false
	local count = 0
	local count2 = 0
	local now = nil
	local v3 = nil
	local lastTime = nil
	local total = 0
	local thread = nil

	local function sendSummary(endReason)
		if v2 or not flag then
			return
		end

		v2 = true
		CloudPlayTelemetry.logRestyleSessionSummary({
			endReason = endReason,
			filterEnabledAtEnd = v3 == true,
			secondsWithFilterOff = total + (not lastTime and 0 or os.clock() - lastTime),
			toggleCount = count,
			popoverOpenCount = count2
		})
	end

	local restyleSessionTelemetry = {}
	local function scheduleExpiry()
		if thread then
			task.cancel(thread)
			thread = nil
		end

		local secondsLeft = getSecondsLeft() -- inferred equivalent call

		if secondsLeft and not v2 then
			thread = task.delay(math.max(0, secondsLeft), function()
				thread = nil

				if hasTimeRunOut() then -- inferred equivalent call
					restyleSessionTelemetry.timerExpired()
				else
					scheduleExpiry()
				end
			end)
		end
	end

	function restyleSessionTelemetry.mount()
		v += 1
		return function()
			v -= 1

			restyleSessionTelemetry.popoverClosed("hidden")

			task.defer(function()
				if v == 0 then
					sendSummary(hasTimeRunOut() and "timer_expired" or "left_early") -- inferred equivalent call
				end
			end)
		end
	end

	function restyleSessionTelemetry.chipShown()
		if flag then
			return
		end

		flag = true
		CloudPlayTelemetry.logRestyleChipShown()

		local cloudClientService = getCloudClientService()

		if cloudClientService then
			cloudClientService:GetPropertyChangedSignal("SessionTimeLimit"):Connect(scheduleExpiry)
		end

		scheduleExpiry()
	end

	function restyleSessionTelemetry.popoverOpened()
		if now then
			return
		end

		now = os.clock()
		count2 += 1
		CloudPlayTelemetry.logRestylePopoverOpened()
	end

	function restyleSessionTelemetry.popoverClosed(p)
		local v4 = now

		if not v4 then
			return
		end

		now = nil
		CloudPlayTelemetry.logRestylePopoverClosed(p, (os.clock() - v4) * 1000)
	end

	function restyleSessionTelemetry.toggled(flag2: boolean)
		count += 1
		CloudPlayTelemetry.logRestyleToggled(flag2, count)
	end

	function restyleSessionTelemetry.filterChanged(flag2: boolean)
		if v3 == flag2 then
			return
		end

		v3 = flag2

		if flag2 then
			if lastTime then
				total += os.clock() - lastTime
				lastTime = nil
			end
		else
			lastTime = os.clock()
		end
	end

	function restyleSessionTelemetry.timerExpired()
		sendSummary("timer_expired")
	end

	return restyleSessionTelemetry
end

return createRestyleSessionTelemetry
