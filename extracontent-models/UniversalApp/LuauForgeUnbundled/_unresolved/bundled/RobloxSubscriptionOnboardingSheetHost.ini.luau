local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local Signals = require(CorePackages.Packages.Signals)

local fFlagRobloxSubscriptionOnboardingSnackbar = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagRobloxSubscriptionOnboardingSnackbar

local module = require("@luauforge/bundled/gmO")

local v5 = if fFlagRobloxSubscriptionOnboardingSnackbar then require("@luauforge/bundled/inj") else nil

local function RobloxSubscriptionOnboardingSheetHost()
	local state, setState = React.useState(false)

	local v6 = if fFlagRobloxSubscriptionOnboardingSnackbar then v5(state) else nil

	React.useEffect(function()
		local v7 = module.getGeneration(false)
		return Signals.createEffect(function(p2)
			local generation = module.getGeneration(p2)

			if generation ~= v7 then
				v7 = generation
				setState(true)
			end
		end)
	end, {})

	local v7 = React.useCallback(function()
		setState(false)
	end, {})
	local v8

	if state then
		local module2 = require("@luauforge/bundled/ins")
		local createElement = React.createElement

		local v10 = if v6 then v6.show else nil
		v8 = createElement(module2, { onClose = v7, onDismiss = v10 })
	end

	if fFlagRobloxSubscriptionOnboardingSnackbar and v6 then
		return React.createElement(React.Fragment, nil, {
			Sheet = v8,
			Snackbar = v6.element
		})
	end

	return v8
end

return RobloxSubscriptionOnboardingSheetHost
