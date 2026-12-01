local InExperienceCloudPlay = script:FindFirstAncestor("InExperienceCloudPlay")
local parent = InExperienceCloudPlay.Parent

local React = require(parent.React)
require(InExperienceCloudPlay.CloudPlayTelemetry)
local RestyleSessionTelemetry = require(script.Parent.RestyleSessionTelemetry)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
require(script.Parent.RestyleTimerView)
local getCloudClientService = require(InExperienceCloudPlay.getCloudClientService)
local useSecondsLeft = require(InExperienceCloudPlay.Hooks.useSecondsLeft)
local useServiceProperty = require(InExperienceCloudPlay.Hooks.useServiceProperty)

local FFlagLuaAppCloudClientRobloxRealityNameParam = require(InExperienceCloudPlay.Flags.FFlagLuaAppCloudClientRobloxRealityNameParam)

local FStringLuaAppCloudClientRobloxRealityName = require(InExperienceCloudPlay.Flags.FStringLuaAppCloudClientRobloxRealityName)

local function formatTimeLeft(p: number) -- 1 equivalent call inferred from this helper
	return string.format("%02d:%02d", p // 60, p % 60)
end

local function useRestyleTimerViewModel(data)
	local v = React.useMemo(getCloudClientService, {})
	local v2 = useServiceProperty(v, "IsRobloxRealityEnvironment")
	local v3 = useServiceProperty(v, "RobloxRealityFilterEnabled")
	local v4 = useServiceProperty(v, "SessionTimeLimit")
	local v5

	if v2 == true then
		v5 = not data.isHidden
	else
		v5 = false
	end

	local v6

	if v5 then
		v6 = v
	end

	if typeof(v4) ~= "number" then
		v4 = nil
	end

	local v7 = useSecondsLeft(v6, v4)

	local state, setState = React.useState(false)

	local ref = React.useRef(nil)
	local v8

	if FFlagLuaAppCloudClientRobloxRealityNameParam then
		v8 = useLocalization(v5 and {
			timeLeft = "Feature.CloudClient.Label.TimeLeft",
			description = {
				"Feature.CloudClient.Description.RobloxRealityPreviewV2",
				productName = FStringLuaAppCloudClientRobloxRealityName
			}
		} or {})
	else
		v8 = useLocalization(v5 and {
			restyle = "Feature.CloudClient.Label.RobloxReality",
			timeLeft = "Feature.CloudClient.Label.TimeLeft",
			description = "Feature.CloudClient.Description.RobloxRealityPreview"
		} or {})
	end

	local onChipActivated = React.useCallback(function()
		ref.current = "chip"
		setState(function(p): boolean
			return not p
		end)
	end, {})
	local onPopoverClosed = React.useCallback(function()
		ref.current = "outside"
		setState(false)
	end, {})
	local onRestyleToggled = React.useCallback(function(robloxRealityFilterEnabled: boolean)
		if v then
			v.RobloxRealityFilterEnabled = robloxRealityFilterEnabled
		end

		RestyleSessionTelemetry.toggled(robloxRealityFilterEnabled)
	end, { v })
	local onAreaChanged = data.onAreaChanged
	local onAreaChanged2 = React.useCallback(function(p)
		if onAreaChanged then
			onAreaChanged("restyle-timer", p.AbsolutePosition, p.AbsoluteSize)
		end
	end, { onAreaChanged })

	local ref2 = React.useRef(data.onAreaRemoved)
	ref2.current = data.onAreaRemoved
	React.useEffect(function()
		if v5 then
			return function()
				local current = ref2.current

				if current then
					current("restyle-timer")
				end
			end
		end

		ref.current = "hidden"
		setState(false)
		return nil
	end, { v5 })

	React.useEffect(function()
		return RestyleSessionTelemetry.mount()
	end, {})
	React.useEffect(function()
		if v5 and data.isTopBarVisible ~= false then
			RestyleSessionTelemetry.chipShown()
		end
	end, { v5, data.isTopBarVisible })
	React.useEffect(function()
		if v2 == true then
			RestyleSessionTelemetry.filterChanged(v3 == true)
		end
	end, { v2, v3 })
	React.useEffect(function()
		if state then
			RestyleSessionTelemetry.popoverOpened()
		else
			RestyleSessionTelemetry.popoverClosed(ref.current or "outside")
		end
	end, { state })
	React.useEffect(function()
		if v7 == 0 then
			RestyleSessionTelemetry.timerExpired()
		end
	end, { v7 })

	if not v5 then
		return nil
	end

	local restyle

	if FFlagLuaAppCloudClientRobloxRealityNameParam then
		restyle = FStringLuaAppCloudClientRobloxRealityName
	else
		restyle = v8.restyle
	end

	local text = { restyle = restyle, timeLeft = v8.timeLeft, description = v8.description }
	local timeLeft

	if v7 then
		timeLeft = formatTimeLeft(v7) -- inferred equivalent call
	end

	return {
		text = text,
		timeLeft = timeLeft,
		isPopoverOpen = state,
		isRestyleEnabled = v3 == true,
		buttonSize = data.buttonSize,
		layoutOrder = data.layoutOrder,
		onChipActivated = onChipActivated,
		onPopoverClosed = onPopoverClosed,
		onRestyleToggled = onRestyleToggled,
		onAreaChanged = onAreaChanged2
	}
end

return useRestyleTimerViewModel
