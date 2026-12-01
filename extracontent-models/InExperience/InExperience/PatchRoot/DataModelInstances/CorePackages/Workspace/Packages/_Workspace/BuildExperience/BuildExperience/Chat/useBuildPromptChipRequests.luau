local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local React = require(parent.React)

require(BuildExperience.Chat.chatTypes)
require(BuildExperience.Stores.GetBuildPromptChipsStore)
local promptChipsStatus = require(BuildExperience.Stores.GetBuildPromptChipsStore.promptChipsStatus)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

local FIntBuildPromptChipEditDebounceMs = require(BuildExperience.Flags.FIntBuildPromptChipEditDebounceMs)

local FFlagBuildExperienceEventContextTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceEventContextTelemetry)

local FFlagBuildExperienceFTUXChipExhaustedTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipExhaustedTelemetry)
local FFlagBuildFTUXChipInfiniteScroll = require(BuildExperience.Flags.FFlagBuildFTUXChipInfiniteScroll)

local PROMPT_CHIPS_STATUS = promptChipsStatus.PROMPT_CHIPS_STATUS
local v = FIntBuildPromptChipEditDebounceMs / 1000
local function getChipClickParameters(data, value: string, p)
	local chips = data.getChips()
	local index = table.find(chips, p)
	local chipClickParameters = { chipText = p.value, index = 0, chipCount = 0, hasPrompt = 0 }
	local v2

	if index ~= nil then
		v2 = tostring(index)
	end

	chipClickParameters.index = v2
	chipClickParameters.chipCount = tostring(#chips)
	chipClickParameters.hasPrompt = tostring(string.find(value, "%S") ~= nil)
	return chipClickParameters
end

local function createChipLoadCallback(telemetryGranularity, flag: boolean) -- 2 equivalent calls inferred from this helper
	local lastTime = os.clock()
	return function(p)
		local v2 = math.max(0, (math.round((os.clock() - lastTime) * 1000)))
		local v3 = { elapsedMs = tostring(v2), succeeded = tostring(p), isContinuation = 0 }
		local isContinuation

		if FFlagBuildFTUXChipInfiniteScroll then
			isContinuation = tostring(flag)
		end

		v3.isContinuation = isContinuation
		sendBuildExperienceEvent("CHIP_LOAD", telemetryGranularity, v3)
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

	local v2 = React.useCallback(function(p, callback)
		if FFlagBuildFTUXChipInfiniteScroll then
			data.requestChips(p, callback, createChipLoadCallback(telemetryGranularity, false)) -- inferred equivalent call
		else
			local lastTime = os.clock()
			data.requestChips(p, callback, function(p2)
				local v2 = math.max(0, (math.round((os.clock() - lastTime) * 1000)))
				sendBuildExperienceEvent("CHIP_LOAD", telemetryGranularity, {
					elapsedMs = tostring(v2),
					succeeded = tostring(p2)
				})
			end)
		end
	end, { data, telemetryGranularity })
	local v3

	if FFlagBuildFTUXChipInfiniteScroll then
		v3 = React.useCallback(function(callback)
			local chipLoadCallback = createChipLoadCallback(telemetryGranularity, true) -- inferred equivalent call
			data.requestNextPage(function(p)
				chipLoadCallback(p)
				callback(p)
			end)
		end, { data, telemetryGranularity })
	else
		v3 = nil
	end

	local v4 = React.useCallback(function()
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

		v4()
		ref2.current = nil
		ref3.current = nil
		ref4.current = nil

		if ref5.current then
			ref5.current = false
			data.reset()
		end
	end, { data, isActive, v4 })

	React.useEffect(function()
		if not isActive then
			return
		end

		if ref4.current ~= nil and ref4.current ~= data2.sessionKey then
			v4()
			ref2.current = nil
			ref3.current = nil
			data.reset()
		end

		ref4.current = data2.sessionKey

		if not (data2.shouldRequestInitialChips and ref3.current ~= data2.sessionKey) then
			return
		end

		v4()
		ref3.current = data2.sessionKey
		ref2.current = ""
		v2({ prompt = "" })
	end, { data, isActive, data2.sessionKey, data2.shouldRequestInitialChips, v4, v2 })

	React.useEffect(function()
		return function()
			v4()
			ref2.current = nil
			ref3.current = nil
			ref4.current = nil
			ref5.current = false
			data.reset()
		end
	end, { data, v4 })

	local requestChipsForEdit = React.useCallback(function(value: string)
		if not isActive then
			return
		end

		v4()

		local v5 = string.match(value, "^%s*(.-)%s*$") or ""

		if v5 == ref2.current then
			local status = data.getStatus()

			if status ~= PROMPT_CHIPS_STATUS.Idle and status ~= PROMPT_CHIPS_STATUS.Failed then
				return
			end
		end

		ref.current = task.delay(v, function()
			ref.current = nil
			ref2.current = v5

			sendBuildExperienceEvent("CHIP_PROMPT_EDIT", telemetryGranularity)
			v2({ prompt = v5 })
		end)
	end, { data, isActive, v4, v2, telemetryGranularity })

	local useCallback = React.useCallback
	local function fn(prompt: string, selectedChip, callback)
		if not isActive then
			return
		end

		v4()
		ref2.current = nil
		local v5

		if FFlagBuildExperienceEventContextTelemetry then
			v5 = getChipClickParameters(data, prompt, selectedChip)
		end

		sendBuildExperienceEvent("CHIP_CLICK", telemetryGranularity, v5)

		v2({ prompt = prompt, selectedChip = selectedChip }, callback)
	end

	local v5

	if FFlagBuildExperienceEventContextTelemetry then
		v5 = data
	end

	local requestChipsForSelection = useCallback(fn, { isActive, v4, v2, telemetryGranularity, v5 })
	local onChipExhausted

	if FFlagBuildExperienceFTUXChipExhaustedTelemetry or FFlagBuildFTUXChipInfiniteScroll then
		onChipExhausted = React.useCallback(function(callback)
			if isActive then
				if FFlagBuildExperienceFTUXChipExhaustedTelemetry then
					sendBuildExperienceEvent("CHIP_EXHAUSTED", telemetryGranularity)
				end

				if FFlagBuildFTUXChipInfiniteScroll and v3 ~= nil then
					v3(callback)
				end
			end
		end, { isActive, telemetryGranularity, v3 })
	end

	return {
		requestChipsForEdit = requestChipsForEdit,
		requestChipsForSelection = requestChipsForSelection,
		onChipExhausted = onChipExhausted
	}
end

return useBuildPromptChipRequests
