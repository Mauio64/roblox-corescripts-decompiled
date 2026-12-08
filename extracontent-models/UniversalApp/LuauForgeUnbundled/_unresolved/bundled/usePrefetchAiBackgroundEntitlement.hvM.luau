local module = require("@luauforge/bundled/huL")
local module2 = require("@luauforge/bundled/hvC")
local module3 = require("@luauforge/bundled/hvD")

local module4 = require("@luauforge/bundled/hvH")

local function usePrefetchAiBackgroundEntitlement()
	local v5 = module2.RobloxSubscriptionSignals.get()
	local v6 = module3.useSignalState(v5.getHasRobloxSubscription)

	module.useEffect(function()
		module4(false).refresh(v6)
	end, { v6 })
end

return usePrefetchAiBackgroundEntitlement
