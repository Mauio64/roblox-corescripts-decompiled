local createAppVisibilityTracker = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/createAppVisibilityTracker")
local sendBuildExperienceEvent = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/sendBuildExperienceEvent")
local summarizeSteps = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/summarizeSteps")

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
	local v10 = false
	local count = 0
	local count2 = 0
	local count3 = 0
	local v11 = {}
	local v12 = summarizeSteps.combineStats({})

	local v13 = {}
	local count4 = 0
	local v14 = false

	local total = 0
	local v15 = nil
	local v16 = 0
	local v17 = 0
	local connections = {}

	local function getHiddenSeconds()
		local v18 = v15
		return total + (v18 == nil and 0 or math.max(0, now() - v18))
	end

	local function watchVisibility()
		v17 += 1

		if v17 > 1 then
			return
		end

		if v7() then
			v15 = now()
		end

		if result ~= nil then
			table.insert(connections, result.OnHide:Connect(function()
				if v15 == nil then
					v15 = now()

					if v8 ~= nil and not v9 then
						count += 1
					end
				end
			end))

			table.insert(connections, result.OnUnhide:Connect(function()
				local v18 = v15

				if v18 ~= nil then
					total += math.max(0, now() - v18)
					v15 = nil
				end
			end))
		end
	end

	local function stopWatchingVisibility()
		v17 -= 1

		if v17 > 0 then
			return
		end

		for k, connection in connections do
			connection:Disconnect()
		end

		table.clear(connections)
		total = 0
		v15 = nil
	end

	local function getCurrentStats()
		local v18 = {}

		for k, v19 in v11 do
			table.insert(v18, v19)
		end

		return summarizeSteps.combineStats(v18)
	end

	local function getStats()
		if next(v11) == nil then
			return v12
		end

		return getCurrentStats()
	end

	local function isRunning(): boolean
		return v8 ~= nil and not v10
	end

	local function openSpan(p2, identity)
		if v13[p2] ~= nil then
			return
		end

		watchVisibility()
		local v18 = v13
		local v19 = { openedAt = now(), hiddenSecondsAtOpen = 0, identity = 0 }
		local v20 = v15
		v19.hiddenSecondsAtOpen = total + (v20 == nil and 0 or math.max(0, now() - v20))
		v19.identity = identity
		v18[p2] = v19
	end

	local function closeSpan(p2)
		local v18 = v13[p2]

		if v18 == nil then
			return
		end

		local v19 = now() - v18.openedAt
		local v20 = v15
		local v21 = v19 - (total + (v20 == nil and 0 or math.max(0, now() - v20)) - v18.hiddenSecondsAtOpen)
		v13[p2] = nil
		v17 -= 1

		if not (v17 > 0) then
			for k, connection in connections do
				connection:Disconnect()
			end

			table.clear(connections)
			total = 0
			v15 = nil
		end

		local clone = table.clone(v18.identity)
		clone.openMs = tostring((math.round(math.clamp(v21, 0, 1800) * 1000)))
		local v22 = not (v8 == nil) and not v10

		clone.whileRunning = tostring(v22)
		sendBuildExperienceEvent("TURN_WORK_OPEN_TIME", callback(), clone)
	end

	return {
		start = function()
			if v8 ~= nil or v9 then
				return
			end

			v8 = now()
			watchVisibility()
			local v18 = v15
			v16 = total + (v18 == nil and 0 or math.max(0, now() - v18))

			if v15 ~= nil then
				count += 1
			end
		end,
		finish = function(p2)
			local v18 = v8

			if v18 == nil or v9 then
				return
			end

			local v19 = v15
			local v20 = math.max(0, total + (v19 == nil and 0 or math.max(0, now() - v19)) - v16)
			v9 = true
			v10 = p2 ~= "left"
			v17 -= 1

			if not (v17 > 0) then
				for k, connection in connections do
					connection:Disconnect()
				end

				table.clear(connections)
				total = 0
				v15 = nil
			end

			local v21 = math.max(0, (math.round((now() - v18) * 1000)))
			local v22 = math.min(v21, (math.round(v20 * 1000)))
			local v23

			if next(v11) == nil then
				v23 = v12
			else
				local v24 = {}

				for k, v25 in v11 do
					table.insert(v24, v25)
				end

				v23 = summarizeSteps.combineStats(v24)
			end

			sendBuildExperienceEvent("TURN_WORK_FINISHED", callback(), {
				completed = tostring(p2 == "completed"),
				outcome = tostring(p2),
				turnMs = tostring(v21),
				foregroundMs = tostring(v21 - v22),
				backgroundMs = tostring(v22),
				backgroundCount = tostring(count),
				stepCount = tostring(v23.count),
				titleHeading = tostring(v23.titleSources.heading or 0),
				titleSummary = tostring(v23.titleSources.summary or 0),
				titleFallback = tostring(v23.titleSources.fallback or 0),
				titleFailed = tostring(v23.titleSources.failed or 0),
				titleAskedUser = tostring(v23.titleSources.askedUser or 0),
				fallbackTools = summarizeSteps.joinFallbackTools(v23.fallbackTools),
				headerExpanded = tostring(v14),
				headerToggleCount = tostring(count2),
				stepToggleCount = tostring(count3)
			})
		end,
		setSegmentSteps = function(p2, p3)
			if p3 == nil then
				v11[p2] = nil
				return
			end

			v11[p2] = p3
			local v18 = {}

			for k, v19 in v11 do
				table.insert(v18, v19)
			end

			v12 = summarizeSteps.combineStats(v18)
		end,
		setHeaderExpanded = function(p2)
			v14 = p2
		end,
		recordHeaderToggle = function(p2)
			count2 += 1
			local v20 = callback()
			local v21 = {
				target = "header",
				expanded = tostring(p2),
				whileRunning = 0,
				stepCount = 0
			}
			local v22 = not (v8 == nil) and not v10

			v21.whileRunning = tostring(v22)
			local v23 = {}

			for k, v24 in v11 do
				table.insert(v23, v24)
			end

			v21.stepCount = tostring(summarizeSteps.combineStats(v23).count)
			sendBuildExperienceEvent("TURN_WORK_TOGGLE", v20, v21)
		end,
		recordStepToggle = function(p2, p3)
			count3 += 1
			local v20 = callback()
			local v21 = {
				target = "step",
				stepIndex = tostring(p2),
				expanded = tostring(p3),
				whileRunning = 0,
				stepCount = 0
			}
			local v22 = not (v8 == nil) and not v10

			v21.whileRunning = tostring(v22)
			local v23 = {}

			for k, v24 in v11 do
				table.insert(v23, v24)
			end

			v21.stepCount = tostring(summarizeSteps.combineStats(v23).count)
			sendBuildExperienceEvent("TURN_WORK_TOGGLE", v20, v21)
		end,
		markTurnDone = function()
			v10 = true
		end,
		openHeaderSpan = function()
			if v13.header ~= nil then
				return
			end

			watchVisibility()
			local v19 = v13
			local v20 = { openedAt = now(), hiddenSecondsAtOpen = 0, identity = 0 }
			local v21 = v15
			v20.hiddenSecondsAtOpen = total + (v21 == nil and 0 or math.max(0, now() - v21))
			v20.identity = { target = "header" }
			v19.header = v20
		end,
		closeHeaderSpan = function()
			closeSpan("header")
		end,
		openStepSpan = function(p2)
			count4 += 1
			local formatted = `step{count4}`
			local v18 = { target = "step", stepIndex = tostring(p2) }

			if v13[formatted] ~= nil then
				return count4
			end

			watchVisibility()
			local v19 = v13
			local v20 = { openedAt = now(), hiddenSecondsAtOpen = 0, identity = 0 }
			local v21 = v15
			v20.hiddenSecondsAtOpen = total + (v21 == nil and 0 or math.max(0, now() - v21))
			v20.identity = v18
			v19[formatted] = v20

			return count4
		end,
		closeStepSpan = function(p2)
			closeSpan(`step{p2}`)
		end
	}
end

return createTurnWorkTelemetry
