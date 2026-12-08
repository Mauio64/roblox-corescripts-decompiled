local BuildExperience = script:FindFirstAncestor("BuildExperience")

local createAppVisibilityTracker = require(BuildExperience.Telemetry.createAppVisibilityTracker)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local summarizeSteps = require(BuildExperience.Telemetry.summarizeSteps)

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
	local v6 = false
	local count = 0
	local count2 = 0
	local count3 = 0
	local v7 = {}
	local v8 = summarizeSteps.combineStats({})

	local v9 = {}
	local count4 = 0
	local v10 = false

	local total = 0
	local v11 = nil
	local v12 = 0
	local v13 = 0
	local connections = {}

	local function getHiddenSeconds() -- 4 equivalent calls inferred from this helper
		local v14 = v11
		return total + (v14 == nil and 0 or math.max(0, now() - v14))
	end

	local function watchVisibility()
		v13 += 1

		if v13 > 1 then
			return
		end

		if v3() then
			v11 = now()
		end

		if result ~= nil then
			table.insert(connections, result.OnHide:Connect(function()
				if v11 == nil then
					v11 = now()

					if v4 ~= nil and not v5 then
						count += 1
					end
				end
			end))

			table.insert(connections, result.OnUnhide:Connect(function()
				local v14 = v11

				if v14 ~= nil then
					total += math.max(0, now() - v14)
					v11 = nil
				end
			end))
		end
	end

	local function stopWatchingVisibility() -- 2 equivalent calls inferred from this helper
		v13 -= 1

		if v13 > 0 then
			return
		end

		for _, connection in connections do
			connection:Disconnect()
		end

		table.clear(connections)
		total = 0
		v11 = nil
	end

	local function getCurrentStats() -- 3 equivalent calls inferred from this helper
		local v14 = {}

		for _, v15 in v7 do
			table.insert(v14, v15)
		end

		return summarizeSteps.combineStats(v14)
	end

	local function getStats() -- 1 equivalent call inferred from this helper
		if next(v7) == nil then
			return v8
		end

		return getCurrentStats()
	end

	local function isRunning(): boolean -- 3 equivalent calls inferred from this helper
		return v4 ~= nil and not v6
	end

	local function openSpan(p: string, identity) -- 2 equivalent calls inferred from this helper
		if v9[p] ~= nil then
			return
		end

		watchVisibility()
		v9[p] = { openedAt = now(), hiddenSecondsAtOpen = getHiddenSeconds(), identity = identity } -- inferred equivalent call
	end

	local function closeSpan(p: string)
		local v14 = v9[p]

		if v14 == nil then
			return
		end

		local v15 = now() - v14.openedAt - (getHiddenSeconds() - v14.hiddenSecondsAtOpen) -- inferred equivalent call
		v9[p] = nil
		stopWatchingVisibility() -- inferred equivalent call
		local clone = table.clone(v14.identity)
		clone.openMs = tostring((math.round(math.clamp(v15, 0, 1800) * 1000)))
		clone.whileRunning = tostring(isRunning()) -- inferred equivalent call
		sendBuildExperienceEvent("TURN_WORK_OPEN_TIME", callback(), clone)
	end

	return {
		start = function()
			if v4 ~= nil or v5 then
				return
			end

			v4 = now()
			watchVisibility()
			v12 = getHiddenSeconds() -- inferred equivalent call

			if v11 ~= nil then
				count += 1
			end
		end,
		finish = function(p: string)
			local v14 = v4

			if v14 == nil or v5 then
				return
			end

			local v15 = math.max(0, getHiddenSeconds() - v12) -- inferred equivalent call
			v5 = true
			v6 = p ~= "left"
			stopWatchingVisibility() -- inferred equivalent call
			local v16 = math.max(0, (math.round((now() - v14) * 1000)))
			local v17 = math.min(v16, (math.round(v15 * 1000)))
			local stats = getStats() -- inferred equivalent call
			sendBuildExperienceEvent("TURN_WORK_FINISHED", callback(), {
				completed = tostring(p == "completed"),
				outcome = tostring(p),
				turnMs = tostring(v16),
				foregroundMs = tostring(v16 - v17),
				backgroundMs = tostring(v17),
				backgroundCount = tostring(count),
				stepCount = tostring(stats.count),
				titleHeading = tostring(stats.titleSources.heading or 0),
				titleSummary = tostring(stats.titleSources.summary or 0),
				titleFallback = tostring(stats.titleSources.fallback or 0),
				titleFailed = tostring(stats.titleSources.failed or 0),
				titleAskedUser = tostring(stats.titleSources.askedUser or 0),
				fallbackTools = summarizeSteps.joinFallbackTools(stats.fallbackTools),
				headerExpanded = tostring(v10),
				headerToggleCount = tostring(count2),
				stepToggleCount = tostring(count3)
			})
		end,
		setSegmentSteps = function(p: string, p2)
			if p2 == nil then
				v7[p] = nil
				return
			end

			v7[p] = p2
			v8 = getCurrentStats() -- inferred equivalent call
		end,
		setHeaderExpanded = function(flag: boolean)
			v10 = flag
		end,
		recordHeaderToggle = function(flag: boolean)
			count2 += 1
			sendBuildExperienceEvent("TURN_WORK_TOGGLE", callback(), {
				target = "header",
				expanded = tostring(flag),
				whileRunning = tostring(isRunning()), -- inferred equivalent call
				stepCount = tostring(getCurrentStats().count) -- inferred equivalent call
			})
		end,
		recordStepToggle = function(p: number, flag: boolean)
			count3 += 1
			sendBuildExperienceEvent("TURN_WORK_TOGGLE", callback(), {
				target = "step",
				stepIndex = tostring(p),
				expanded = tostring(flag),
				whileRunning = tostring(isRunning()), -- inferred equivalent call
				stepCount = tostring(getCurrentStats().count) -- inferred equivalent call
			})
		end,
		markTurnDone = function()
			v6 = true
		end,
		openHeaderSpan = function()
			openSpan("header", { target = "header" }) -- inferred equivalent call
		end,
		closeHeaderSpan = function()
			closeSpan("header")
		end,
		openStepSpan = function(p: number)
			count4 += 1
			openSpan(`step{count4}`, { target = "step", stepIndex = tostring(p) }) -- inferred equivalent call
			return count4
		end,
		closeStepSpan = function(p: number)
			closeSpan(`step{p}`)
		end
	}
end

return createTurnWorkTelemetry
