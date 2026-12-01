local module = require("@luauforge/bundled/inl")

local function useRobloxSubscriptionOnboardingSnackbar(p2)
	local state, setState = module.useState(nil)

	module.useEffect(function()
		if p2 then
			setState(nil)
		end
	end, { p2 })

	local v5 = module.useCallback(function()
		setState({})
	end, {})

	module.useEffect(function()
		if state == nil then
			return nil
		end

		local thread = task.delay(5, setState, nil)
		return function()
			task.cancel(thread)
		end
	end, { state })
	local v6

	if state and not p2 then
		local module2 = require("@luauforge/bundled/inm")
		v6 = module.createElement(module2)
	end

	return { show = v5, element = v6 }
end

return useRobloxSubscriptionOnboardingSnackbar
