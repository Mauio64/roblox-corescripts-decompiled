local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local parent = RobloxSubscriptionPurchaseApp.Parent
local React = require(parent.React)
require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local CampaignLocalizations = require(RobloxSubscriptionPurchaseApp.Store.CampaignLocalizations)
local CampaignStringsLoadingStatus = require(RobloxSubscriptionPurchaseApp.Enums.CampaignStringsLoadingStatus)

local function hasAllStrings(p, items): boolean -- 1 equivalent call inferred from this helper
	for _, item in items do
		local v = p[item]

		if type(v) ~= "string" or v == "" then
			return false
		end
	end

	return true
end

local function useCampaignStringsLoading(p, items, duration: number)
	local getStringsLoadingStatus = CampaignLocalizations.getStringsLoadingStatus
	local v = SignalsReact.useSignalState(getStringsLoadingStatus)
	local allStrings = hasAllStrings(p, items) -- inferred equivalent call
	local v2 = not allStrings

	if v2 then
		if v == CampaignStringsLoadingStatus.Ready then
			v2 = false
		else
			v2 = v ~= CampaignStringsLoadingStatus.Unavailable
		end
	end

	local state, setState = React.useState(false)

	React.useEffect(function()
		if v ~= CampaignStringsLoadingStatus.Idle or not v2 then
			return nil
		end

		setState(false)
		local thread = task.delay(duration, setState, true)
		return function()
			task.cancel(thread)
		end
	end, { v, v2, duration })

	local isLoading = v2 and (v == CampaignStringsLoadingStatus.Pending or not state)
	return {
		isLoading = isLoading,
		isMissing = not (isLoading or allStrings)
	}
end

return useCampaignStringsLoading
