local React = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/React")
require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/SignalsReact")
local CampaignLocalizations = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Store/CampaignLocalizations")
local CampaignStringsLoadingStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Enums/CampaignStringsLoadingStatus")

local function hasAllStrings(p2, items): boolean
	for k, item in items do
		local v5 = p2[item]

		if type(v5) ~= "string" or v5 == "" then
			return false
		end
	end

	return true
end

local function useCampaignStringsLoading(p2, items, duration)
	local getStringsLoadingStatus = CampaignLocalizations.getStringsLoadingStatus
	local v5 = SignalsReact.useSignalState(getStringsLoadingStatus)
	local flag = true
	local v6

	for k, item in items do
		local v7 = p2[item]

		if type(v7) ~= "string" or v7 == "" then
			v6 = false
			flag = false
			break
		end
	end

	if flag then
		v6 = true
	end

	local v7 = not v6

	if v7 then
		v7 = not (v5 == CampaignStringsLoadingStatus.Ready) and v5 ~= CampaignStringsLoadingStatus.Unavailable
	end

	local state, setState = React.useState(false)

	React.useEffect(function()
		if v5 ~= CampaignStringsLoadingStatus.Idle or not v7 then
			return nil
		end

		setState(false)
		local thread = task.delay(duration, setState, true)
		return function()
			task.cancel(thread)
		end
	end, { v5, v7, duration })

	local v8 = v7 and (v5 == CampaignStringsLoadingStatus.Pending or not state)
	return {
		isLoading = v8,
		isMissing = not (v8 or v6)
	}
end

return useCampaignStringsLoading
