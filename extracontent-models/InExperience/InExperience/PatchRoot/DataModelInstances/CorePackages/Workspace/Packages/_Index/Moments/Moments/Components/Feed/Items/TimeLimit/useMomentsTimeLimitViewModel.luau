local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local Localization = require(parent.Localization)
local React = require(parent.React)
local RealtimeDelivery = require(parent.RealtimeDelivery)
local SignalsReact = require(parent.SignalsReact)

local GetMomentsUsageStore = require(Moments.Stores.GetMomentsUsageStore)
local logMomentsTimeLimitShown = require(Moments.Analytics.logMomentsTimeLimitShown)
require(script.Parent.MomentsTimeLimitView)

local useLocalization = Localization.Hooks.useLocalization

local v = {
	title = "Feature.Moments.Label.TimeLimitReachedTitle",
	description = "Feature.Moments.Description.TimeLimitReachedBody"
}

local v2 = {
	title = "Feature.Moments.Label.MomentsOffTitle",
	description = "Feature.Moments.Description.MomentsOffBody"
}

local function isLimitChange(p): boolean -- 1 equivalent call inferred from this helper
	local settingsChanged

	if type(p) == "table" then
		settingsChanged = p.SettingsChanged
	end

	return type(settingsChanged) == "table" and table.find(settingsChanged, "MomentsUsageLimit") ~= nil
end

local function useMomentsTimeLimitViewModel()
	local momentsUsageStore = GetMomentsUsageStore(false)
	local v3 = SignalsReact.useSignalState(momentsUsageStore.getLimitSeconds)
	local v4 = v3 == 0
	local v5 = if v4 then v2 else v
	local v6 = useLocalization(v5)

	React.useEffect(function()
		logMomentsTimeLimitShown(v3)
	end, { v4 })

	RealtimeDelivery.useRealtimeNamespace("UserSettingsChanged", function(p)
		if isLimitChange(p) then -- inferred equivalent call
			momentsUsageStore.checkForMoreTime()
		end
	end, { momentsUsageStore })

	RealtimeDelivery.useRealtimeConnectionStateChanged("UserSettingsChanged", function(_, p)
		if p then
			momentsUsageStore.checkForMoreTime()
		end
	end, { momentsUsageStore })

	return { title = v6.title, description = v6.description }
end

return useMomentsTimeLimitViewModel
