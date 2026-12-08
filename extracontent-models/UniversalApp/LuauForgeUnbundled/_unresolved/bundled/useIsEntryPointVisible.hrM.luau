local module = require("@luauforge/bundled/hrI")
local module2 = require("@luauforge/bundled/hrN")
local module3 = require("@luauforge/bundled/hrO")
local module4 = require("@luauforge/bundled/hrP")
require("@luauforge/bundled/hrG")
local module5 = require("@luauforge/bundled/hrQ")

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
