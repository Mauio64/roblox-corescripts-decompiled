local module = require("@luauforge/bundled/fYY")
local module2 = require("@luauforge/bundled/fYZ")
local module3 = require("@luauforge/bundled/fZo")
local useSignalState = require("@luauforge/bundled/fZp").useSignalState

local module4 = require("@luauforge/bundled/fZj")
local module5 = require("@luauforge/bundled/fZq")
local module6 = require("@luauforge/bundled/fZr")
local module7 = require("@luauforge/bundled/fZl")

local function useRefetchCampaignOnSubscriptionChange(p2)
	local v5 = module3.RobloxSubscriptionSignals.get()
	local v6 = useSignalState(v5.getHasRobloxSubscription)
	local ref = module2.useRef(nil)

	module2.useEffect(function()
		local current = ref.current
		ref.current = v6

		if current ~= nil and current ~= v6 then
			module4.markAllStale()

			module.retryWithDelay(p2, module5, module6 / 1000):catch(function() end)
		end
	end, { v6, p2 })

	if module7 then
		local v7 = useSignalState(v5.getExistingSubscriptionUpgradedThisSession)

		module2.useEffect(function()
			local v8 = module4.swapLastSeenExistingSubscriptionUpgraded(v7)

			if v7 and not v8 then
				module4.markAllStale()
				module.retryWithDelay(p2, module5, module6 / 1000):catch(function() end)
			end
		end, { v7, p2 })
	end
end

return useRefetchCampaignOnSubscriptionChange
