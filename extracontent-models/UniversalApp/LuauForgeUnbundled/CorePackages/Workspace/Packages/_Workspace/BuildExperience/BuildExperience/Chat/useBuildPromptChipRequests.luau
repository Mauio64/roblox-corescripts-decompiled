local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetBuildPromptChipsStore")
local promptChipsStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Stores/GetBuildPromptChipsStore/promptChipsStatus")
local sendBuildExperienceEvent = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/sendBuildExperienceEvent")

local FIntBuildPromptChipEditDebounceMs = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FIntBuildPromptChipEditDebounceMs")

local FFlagBuildExperienceEventContextTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceEventContextTelemetry")

local FFlagBuildExperienceFTUXChipExhaustedTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceFTUXChipExhaustedTelemetry")
local FFlagBuildFTUXChipInfiniteScroll = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildFTUXChipInfiniteScroll")

local PROMPT_CHIPS_STATUS = promptChipsStatus.PROMPT_CHIPS_STATUS
local v5 = FIntBuildPromptChipEditDebounceMs / 1000
local function getChipClickParameters(data, value, p2)
	local chips = data.getChips()
	local index = table.find(chips, p2)
	local chipClickParameters = {
		chipText = p2.value,
		index = 0,
		chipCount = 0,
		hasPrompt = 0
	}
	local v6 = if index ~= nil then tostring(index) else nil
	chipClickParameters.index = v6
	chipClickParameters.chipCount = tostring(#chips)
	chipClickParameters.hasPrompt = tostring(string.find(value, "%S") ~= nil)
	return chipClickParameters
end

local function createChipLoadCallback(p2, p3)
	local lastTime = os.clock()
	return function(p4)
		local v6 = math.max(0, (math.round((os.clock() - lastTime) * 1000)))
		local v10 = {
			elapsedMs = tostring(v6),
			succeeded = tostring(p4),
			isContinuation = 0
		}
		local v11 = if FFlagBuildFTUXChipInfiniteScroll then tostring(p3) else nil
		v10.isContinuation = v11
		sendBuildExperienceEvent("CHIP_LOAD", p2, v10)
	end
end

local function useBuildPromptChipRequests(data, data2)
	local isActive = data2.isActive
	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)
	local ref3 = React.useRef(nil)
	local ref4 = React.useRef(nil)
	local ref5 = React.useRef(isActive)
	local telemetryGranularity = data2.telemetryGranularity

	local v6 = React.useCallback(function(p2, p3)
		if FFlagBuildFTUXChipInfiniteScroll then
			local requestChips = data.requestChips
			local v7 = telemetryGranularity
			local lastTime = os.clock()
			local v8 = false
			requestChips(p2, p3, function(p4)
				local v9 = math.max(0, (math.round((os.clock() - lastTime) * 1000)))
				local v13 = {
					elapsedMs = tostring(v9),
					succeeded = tostring(p4),
					isContinuation = 0
				}
				local v14 = if FFlagBuildFTUXChipInfiniteScroll then tostring(v8) else nil
				v13.isContinuation = v14
				sendBuildExperienceEvent("CHIP_LOAD", v7, v13)
			end)
		else
			local lastTime = os.clock()
			data.requestChips(p2, p3, function(p4)
				local v7 = math.max(0, (math.round((os.clock() - lastTime) * 1000)))
				sendBuildExperienceEvent("CHIP_LOAD", telemetryGranularity, {
					elapsedMs = tostring(v7),
					succeeded = tostring(p4)
				})
			end)
		end
	end, { data, telemetryGranularity })
	local v7

	if FFlagBuildFTUXChipInfiniteScroll then
		v7 = React.useCallback(function(callback)
			local v8 = telemetryGranularity
			local lastTime = os.clock()
			local v9 = true
			local function fn(p2)
				local v10 = math.max(0, (math.round((os.clock() - lastTime) * 1000)))
				local v14 = {
					elapsedMs = tostring(v10),
					succeeded = tostring(p2),
					isContinuation = 0
				}
				local v15 = if FFlagBuildFTUXChipInfiniteScroll then tostring(v9) else nil
				v14.isContinuation = v15
				sendBuildExperienceEvent("CHIP_LOAD", v8, v14)
			end

			data.requestNextPage(function(p2)
				fn(p2)
				callback(p2)
			end)
		end, { data, telemetryGranularity })
	else
		v7 = nil
	end

	local v8 = React.useCallback(function()
		local current = ref.current

		if current ~= nil then
			task.cancel(current)
			ref.current = nil
		end
	end, {})

	React.useEffect(function()
		if isActive then
			ref5.current = true
			return
		end

		v8()
		ref2.current = nil
		ref3.current = nil
		ref4.current = nil

		if ref5.current then
			ref5.current = false
			data.reset()
		end
	end, { data, isActive, v8 })

	React.useEffect(function()
		if not isActive then
			return
		end

		if ref4.current ~= nil and ref4.current ~= data2.sessionKey then
			v8()
			ref2.current = nil
			ref3.current = nil
			data.reset()
		end

		ref4.current = data2.sessionKey

		if not (data2.shouldRequestInitialChips and ref3.current ~= data2.sessionKey) then
			return
		end

		v8()
		ref3.current = data2.sessionKey
		ref2.current = ""
		v6({ prompt = "" })
	end, { data, isActive, data2.sessionKey, data2.shouldRequestInitialChips, v8, v6 })

	React.useEffect(function()
		return function()
			v8()
			ref2.current = nil
			ref3.current = nil
			ref4.current = nil
			ref5.current = false
			data.reset()
		end
	end, { data, v8 })

	local v9 = React.useCallback(function(value)
		if not isActive then
			return
		end

		v8()

		local v10 = string.match(value, "^%s*(.-)%s*$") or ""

		if v10 == ref2.current then
			local status = data.getStatus()

			if status ~= PROMPT_CHIPS_STATUS.Idle and status ~= PROMPT_CHIPS_STATUS.Failed then
				return
			end
		end

		ref.current = task.delay(v5, function()
			ref.current = nil
			ref2.current = v10

			sendBuildExperienceEvent("CHIP_PROMPT_EDIT", telemetryGranularity)
			v6({ prompt = v10 })
		end)
	end, { data, isActive, v8, v6, telemetryGranularity })

	local function fn(p2, p3, p4)
		if not isActive then
			return
		end

		v8()
		ref2.current = nil

		local v13 = if FFlagBuildExperienceEventContextTelemetry then getChipClickParameters(data, p2, p3) else nil
		sendBuildExperienceEvent("CHIP_CLICK", telemetryGranularity, v13)

		v6({ prompt = p2, selectedChip = p3 }, p4)
	end

	local v12 = React.useCallback(fn, {
		isActive,
		v8,
		v6,
		telemetryGranularity,
		if FFlagBuildExperienceEventContextTelemetry then data else nil
	})
	local v13

	if FFlagBuildExperienceFTUXChipExhaustedTelemetry or FFlagBuildFTUXChipInfiniteScroll then
		v13 = React.useCallback(function(p2)
			if isActive then
				if FFlagBuildExperienceFTUXChipExhaustedTelemetry then
					sendBuildExperienceEvent("CHIP_EXHAUSTED", telemetryGranularity)
				end

				if FFlagBuildFTUXChipInfiniteScroll and v7 ~= nil then
					v7(p2)
				end
			end
		end, { isActive, telemetryGranularity, v7 })
	end

	return {
		requestChipsForEdit = v9,
		requestChipsForSelection = v12,
		onChipExhausted = v13
	}
end

return useBuildPromptChipRequests
