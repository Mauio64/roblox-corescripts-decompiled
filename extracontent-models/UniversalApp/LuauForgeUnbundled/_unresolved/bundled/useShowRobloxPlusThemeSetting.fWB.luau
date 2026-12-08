local CorePackages = game:GetService("CorePackages")

local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState

local useAppPolicy = require("@game/CorePackages/Workspace/Packages/UniversalAppPolicy").useAppPolicy

local module = require("@luauforge/bundled/fWC")

local module2 = require("@luauforge/bundled/fWD")

local v5 = if module2 then require("@luauforge/bundled/fWE") else nil

local function useShowRobloxPlusThemeSetting()
	local v6 = useAppPolicy(function(p2)
		local getAccountType = p2.getAccountType

		if getAccountType then
			return (getAccountType())
		end

		return nil
	end)

	local v8 = useSignalState(module.RobloxSubscriptionSignals.get().getHasRobloxSubscription)
	local v9 = v6 == "Kids"

	if not module2 then
		return {
			isRobloxPlusUpsellEligible = not v9,
			hasRobloxPlusSubscription = v8 == true,
			canSeeExclusiveThemes = not v9
		}
	end

	local v10 = v5()

	return {
		isRobloxPlusUpsellEligible = v10 ~= "Disabled",
		hasRobloxPlusSubscription = v10 == "Enabled",
		canSeeExclusiveThemes = v10 ~= "Disabled",
		isKidsAccount = v9
	}
end

return useShowRobloxPlusThemeSetting
