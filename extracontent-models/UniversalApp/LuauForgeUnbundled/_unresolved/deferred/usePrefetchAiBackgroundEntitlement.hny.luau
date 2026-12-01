local module = require("@luauforge/deferred/hmx")
local module2 = require("@luauforge/deferred/hno")
local module3 = require("@luauforge/deferred/hnp")

local module4 = require("@luauforge/deferred/hnt")

local function usePrefetchAiBackgroundEntitlement()
	local v5 = module2.RobloxSubscriptionSignals.get()
	local v6 = module3.useSignalState(v5.getHasRobloxSubscription)

	module.useEffect(function()
		module4(false).refresh(v6)
	end, { v6 })
end

return usePrefetchAiBackgroundEntitlement
