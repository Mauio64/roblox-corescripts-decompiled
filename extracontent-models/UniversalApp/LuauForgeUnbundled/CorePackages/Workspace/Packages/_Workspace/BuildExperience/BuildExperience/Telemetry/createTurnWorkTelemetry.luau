local createAppVisibilityTracker = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/createAppVisibilityTracker")
local sendBuildExperienceEvent = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/sendBuildExperienceEvent")

local function getAppLifecycleObserverService()
	local success, result = pcall(function()
		return game:GetService("AppLifecycleObserverService")
	end)

	if success then
		return result
	end

	return nil
end

local v5 = nil

local function getIsNeverHidden(): boolean
	return false
end

local function getWallClockSeconds()
	return DateTime.now().UnixTimestampMillis / 1000
end

local function createTurnWorkTelemetry(callback, options)
	local v6 = options or {}
	local now = v6.now or getWallClockSeconds
	local result

	if v6.appLifecycleObserverService == nil then
		local success
		success, result = pcall(function()
			return game:GetService("AppLifecycleObserverService")
		end)

		if not success then
			result = nil
		end
	else
		result = v6.appLifecycleObserverService
	end

	local v7

	if v6.isAppHidden == nil then
		if v6.appLifecycleObserverService == nil then
			if v5 == nil and result ~= nil then
				v5 = createAppVisibilityTracker(result)
			end

			v7 = v5 or getIsNeverHidden
		else
			v7 = getIsNeverHidden
		end
	else
		v7 = v6.isAppHidden
	end

	local v8 = nil
	local v9 = false
	local v10 = nil
	local total = 0
	local count = 0
	local count2 = 0
	local count3 = 0
	local v11 = {}
	local v12 = 0
	local v13 = false
	local connections = {}

	local function closeBackground()
		if v10 ~= nil then
			total += math.max(0, now() - v10)
			v10 = nil
		end
	end

	local function getStepCount()
		local stepCount = 0

		for k, v14 in v11 do
			stepCount += v14
		end

		return stepCount
	end

	local function isRunning(): boolean
		return v8 ~= nil and not v9
	end

	return {
		start = function()
			if v8 ~= nil or v9 then
				return
			end

			v8 = now()

			if v7() then
				v10 = v8
				count += 1
			end

			if result ~= nil then
				table.insert(connections, result.OnHide:Connect(function()
					if v10 == nil then
						v10 = now()
						count += 1
					end
				end))

				table.insert(connections, result.OnUnhide:Connect(closeBackground))
			end
		end,
		finish = function(p2)
			local v14 = v8

			if v14 == nil or v9 then
				return
			end

			v9 = true

			for k, connection in connections do
				connection:Disconnect()
			end

			table.clear(connections)

			if v10 ~= nil then
				total += math.max(0, now() - v10)
				v10 = nil
			end

			local v15 = math.max(0, (math.round((now() - v14) * 1000)))
			local v16 = math.min(v15, ((math.round)(total * 1000)))

			local v19 = callback()
			local v20 = {
				completed = tostring(p2 == "completed"),
				outcome = tostring(p2),
				turnMs = tostring(v15),
				foregroundMs = tostring(v15 - v16),
				backgroundMs = tostring(v16),
				backgroundCount = tostring(count),
				stepCount = 0,
				headerExpanded = 0,
				headerToggleCount = 0,
				stepToggleCount = 0
			}
			local v21

			if next(v11) == nil then
				v21 = v12
			else
				v21 = 0

				for k, v22 in v11 do
					v21 += v22
				end
			end

			v20.stepCount = tostring(v21)
			v20.headerExpanded = tostring(v13)
			v20.headerToggleCount = tostring(count2)
			v20.stepToggleCount = tostring(count3)
			sendBuildExperienceEvent("TURN_WORK_FINISHED", v19, v20)
		end,
		setSegmentStepCount = function(p2, p3)
			if p3 == nil then
				v11[p2] = nil
				return
			end

			v11[p2] = p3
			local total2 = 0

			for k, v14 in v11 do
				total2 += v14
			end

			v12 = total2
		end,
		setHeaderExpanded = function(p2)
			v13 = p2
		end,
		recordHeaderToggle = function(p2)
			count2 += 1
			local v16 = callback()
			local v17 = {
				target = "header",
				expanded = tostring(p2),
				whileRunning = 0,
				stepCount = 0
			}
			local v18 = not (v8 == nil) and not v9

			v17.whileRunning = tostring(v18)
			local total2 = 0

			for k, v19 in v11 do
				total2 += v19
			end

			v17.stepCount = tostring(total2)
			sendBuildExperienceEvent("TURN_WORK_TOGGLE", v16, v17)
		end,
		recordStepToggle = function(p2, p3)
			count3 += 1
			local v16 = callback()
			local v17 = {
				target = "step",
				stepIndex = tostring(p2),
				expanded = tostring(p3),
				whileRunning = 0,
				stepCount = 0
			}
			local v18 = not (v8 == nil) and not v9

			v17.whileRunning = tostring(v18)
			local total2 = 0

			for k, v19 in v11 do
				total2 += v19
			end

			v17.stepCount = tostring(total2)
			sendBuildExperienceEvent("TURN_WORK_TOGGLE", v16, v17)
		end
	}
end

return createTurnWorkTelemetry
