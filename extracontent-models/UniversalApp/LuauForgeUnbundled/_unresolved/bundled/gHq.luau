local module = require("@luauforge/bundled/fJb")
local pioneerAgeRestrictedBlocked = module.Events.pioneerAgeRestrictedBlocked
local pioneerAgeRestrictedInterstitialImpression = module.Events.pioneerAgeRestrictedInterstitialImpression
local pioneerAgeRestrictedActionClicked = module.Events.pioneerAgeRestrictedActionClicked

return {
	reportBlocked = function(p2, p3)
		pioneerAgeRestrictedBlocked("pioneerAgeRestricted", p2, p3)
	end,
	reportInterstitialImpression = function(p2)
		pioneerAgeRestrictedInterstitialImpression("pioneerAgeRestricted", p2)
	end,
	reportAction = function(p2, p3)
		pioneerAgeRestrictedActionClicked("pioneerAgeRestricted", p2, p3)
	end
}
