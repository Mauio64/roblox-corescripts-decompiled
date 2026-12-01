local Localization = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Localization")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local RealtimeDelivery = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/RealtimeDelivery")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SignalsReact")

local GetMomentsUsageStore = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Stores/GetMomentsUsageStore")
local logMomentsTimeLimitShown = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Analytics/logMomentsTimeLimitShown")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/Items/TimeLimit/MomentsTimeLimitView")

local useLocalization = Localization.Hooks.useLocalization

local v5 = {
	title = "Feature.Moments.Label.TimeLimitReachedTitle",
	description = "Feature.Moments.Description.TimeLimitReachedBody"
}

local v6 = {
	title = "Feature.Moments.Label.MomentsOffTitle",
	description = "Feature.Moments.Description.MomentsOffBody"
}

local function isLimitChange(p2): boolean
	local settingsChanged = if type(p2) == "table" then p2.SettingsChanged else nil
	return type(settingsChanged) == "table" and table.find(settingsChanged, "MomentsUsageLimit") ~= nil
end

local function useMomentsTimeLimitViewModel()
	local v7 = GetMomentsUsageStore(false)
	local v8 = SignalsReact.useSignalState(v7.getLimitSeconds)
	local v9 = v8 == 0
	local v11 = if v9 then v6 else v5
	local v12 = useLocalization(v11)

	React.useEffect(function()
		logMomentsTimeLimitShown(v8)
	end, { v9 })

	RealtimeDelivery.useRealtimeNamespace("UserSettingsChanged", function(p2)
		local settingsChanged = if type(p2) == "table" then p2.SettingsChanged else nil
		local v13

		if type(settingsChanged) == "table" then
			v13 = table.find(settingsChanged, "MomentsUsageLimit") ~= nil
		else
			v13 = false
		end

		if v13 then
			v7.checkForMoreTime()
		end
	end, { v7 })

	RealtimeDelivery.useRealtimeConnectionStateChanged("UserSettingsChanged", function(p2, p3)
		if p3 then
			v7.checkForMoreTime()
		end
	end, { v7 })

	return { title = v12.title, description = v12.description }
end

return useMomentsTimeLimitViewModel
