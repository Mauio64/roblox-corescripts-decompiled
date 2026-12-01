local BuildExperience = script:FindFirstAncestor("BuildExperience")

local createAppVisibilityTracker = require(BuildExperience.Telemetry.createAppVisibilityTracker)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

local function getAppLifecycleObserverService()
	local success, result = pcall(function()
		return game:GetService("AppLifecycleObserverService")
	end)
	return if success then result else nil
end

local v = nil

local function getIsNeverHidden(): boolean
	return false
end

local function getWallClockSeconds()
	return DateTime.now().UnixTimestampMillis / 1000
end

local function createTurnWorkTelemetry(callback, options)
	local v2 = options or {}
	local now = v2.now or getWallClockSeconds
	local result

	if v2.appLifecycleObserverService == nil then
		local success
		success, result = pcall(function()
			return game:GetService("AppLifecycleObserverService")
		end)

		if not success then
			result = nil
		end
	else
		result = v2.appLifecycleObserverService
	end

	local v3

	if v2.isAppHidden == nil then
		if v2.appLifecycleObserverService == nil then
			if v == nil and result ~= nil then
				v = createAppVisibilityTracker(result)
			end

			v3 = v or getIsNeverHidden
		else
			v3 = getIsNeverHidden
		end
	else
		v3 = v2.isAppHidden
	end

	local v4 = nil
	local v5 = false
	local v6 = nil
	local total = 0
	local count = 0
	local count2 = 0
	local count3 = 0
	local v7 = {}
	local v8 = 0
	local v9 = false
	local connections = {}

	local function closeBackground() -- 1 equivalent call inferred from this helper
		if v6 ~= nil then
			total += math.max(0, now() - v6)
			v6 = nil
		end
	end

	local function getStepCount() -- 3 equivalent calls inferred from this helper
		local stepCount = 0

		for _, v10 in v7 do
			stepCount += v10
		end

		return stepCount
	end

	local function isRunning(): boolean -- 2 equivalent calls inferred from this helper
		return v4 ~= nil and not v5
	end

	return {
		start = function()
			if v4 ~= nil or v5 then
				return
			end

			v4 = now()

			if v3() then
				v6 = v4
				count += 1
			end

			if result ~= nil then
				table.insert(connections, result.OnHide:Connect(function()
					if v6 == nil then
						v6 = now()
						count += 1
					end
				end))

				table.insert(connections, result.OnUnhide:Connect(closeBackground))
			end
		end,
		finish = function(p: string)
			local v10 = v4

			if v10 == nil or v5 then
				return
			end

			v5 = true

			for _, connection in connections do
				connection:Disconnect()
			end

			table.clear(connections)
			closeBackground() -- inferred equivalent call
			local v11 = math.max(0, (math.round((now() - v10) * 1000)))
			local v12 = math.min(v11, (math.round(total * 1000)))

			local v13 = callback()
			local v14 = {
				completed = tostring(p == "completed"),
				outcome = tostring(p),
				turnMs = tostring(v11),
				foregroundMs = tostring(v11 - v12),
				backgroundMs = tostring(v12),
				backgroundCount = tostring(count),
				stepCount = 0,
				headerExpanded = 0,
				headerToggleCount = 0,
				stepToggleCount = 0
			}
			local v15

			if next(v7) == nil then
				v15 = v8
			else
				v15 = 0

				for _, v16 in v7 do
					v15 += v16
				end
			end

			v14.stepCount = tostring(v15)
			v14.headerExpanded = tostring(v9)
			v14.headerToggleCount = tostring(count2)
			v14.stepToggleCount = tostring(count3)
			sendBuildExperienceEvent("TURN_WORK_FINISHED", v13, v14)
		end,
		setSegmentStepCount = function(p: string, p2: number?)
			if p2 == nil then
				v7[p] = nil
				return
			end

			v7[p] = p2
			v8 = getStepCount() -- inferred equivalent call
		end,
		setHeaderExpanded = function(flag: boolean)
			v9 = flag
		end,
		recordHeaderToggle = function(flag: boolean)
			count2 += 1
			sendBuildExperienceEvent("TURN_WORK_TOGGLE", callback(), {
				target = "header",
				expanded = tostring(flag),
				whileRunning = tostring(isRunning()), -- inferred equivalent call
				stepCount = tostring(getStepCount()) -- inferred equivalent call
			})
		end,
		recordStepToggle = function(p: number, flag: boolean)
			count3 += 1
			sendBuildExperienceEvent("TURN_WORK_TOGGLE", callback(), {
				target = "step",
				stepIndex = tostring(p),
				expanded = tostring(flag),
				whileRunning = tostring(isRunning()), -- inferred equivalent call
				stepCount = tostring(getStepCount()) -- inferred equivalent call
			})
		end
	}
end

return createTurnWorkTelemetry
