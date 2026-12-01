local module = require("@luauforge/deferred/hju")
local module2 = require("@luauforge/deferred/hjz")
local module3 = require("@luauforge/deferred/hjA")
local module4 = require("@luauforge/deferred/hjB")
require("@luauforge/deferred/hjs")
local module5 = require("@luauforge/deferred/hjC")

local function useIsEntryPointVisible(p2)
	local v5 = module.useMemo(function()
		return module2.createComputed(function(p3): boolean
			local v6 = if p2 then module5[p2] else nil

			if v6 == nil then
				return false
			end

			local appPolicy = module4.GetAppPolicyStore(false).getAppPolicy(p3)
			return appPolicy.getShowInContextPersonalizedRecommendationsSettings() == true
				and v6.isRolledOut(appPolicy) == true
		end)
	end, { p2 })

	return module3.useSignalState(v5)
end

return useIsEntryPointVisible
