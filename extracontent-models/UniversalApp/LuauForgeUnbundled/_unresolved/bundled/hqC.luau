local CorePackages = game:GetService("CorePackages")

local module = require("@luauforge/bundled/ehr")

local module2 = require("@luauforge/bundled/hqD")
local module3 = require("@luauforge/bundled/hqI")

require("@luauforge/bundled/eoZ")

require(CorePackages.Packages.LuauPolyfill)

local organicTTIMilestoneManager = require("@luauforge/bundled/hcB").OrganicTTIMilestoneManager

return function(p2, p3)
	return function(object)
		if (p3 and p3.categoryInfo or {}).ShowSponsored then
			organicTTIMilestoneManager.L3.sponsoredSearchStarted()

			local v5 = object:dispatch(module3(
				p2,
				module.SponsoredItemsCategoryRecommended,
				module.SponsoredItemsToFetch
			))

			if v5 and v5.andThen then
				v5:andThen(function()
					organicTTIMilestoneManager.L3.sponsoredSearchCompleted()
				end)
			end
		end

		return object:dispatch(module2(p3, p2))
	end
end
