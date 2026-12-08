local CorePackages = game:GetService("CorePackages")

local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState

local useAppPolicy = require("@game/CorePackages/Workspace/Packages/UniversalAppPolicy").useAppPolicy

local module = require("@luauforge/bundled/fWC")

local function useAppThemesAccess()
	local v5 = useAppPolicy(function(p2)
		local getAppThemesAccess = p2.getAppThemesAccess

		if getAppThemesAccess then
			return (getAppThemesAccess())
		end

		return nil
	end)

	local v6 = useAppPolicy(function(p2)
		local getAccountType = p2.getAccountType

		if getAccountType then
			return (getAccountType())
		end

		return nil
	end)

	local v8 = useSignalState(module.RobloxSubscriptionSignals.get().getHasRobloxSubscription) == true

	if v5 == nil then
		if v6 == "Kids" then
			return "Disabled"
		end

		if v8 then
			return "Enabled"
		end

		return "Eligible"
	elseif v5 == "Eligible" and v8 then
		return "Enabled"
	else
		return v5
	end
end

return useAppThemesAccess
