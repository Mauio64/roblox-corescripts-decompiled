local module = require("@luauforge/bundled/fOK")
local pioneerAgeRestrictedBlocked = module.Events.pioneerAgeRestrictedBlocked
local pioneerAgeRestrictedInterstitialImpression = module.Events.pioneerAgeRestrictedInterstitialImpression
local pioneerAgeRestrictedActionClicked = module.Events.pioneerAgeRestrictedActionClicked
local pioneerAgeRestrictedLinkOutFailed = module.Events.pioneerAgeRestrictedLinkOutFailed

return {
	reportBlocked = function(p2, p3)
		pioneerAgeRestrictedBlocked("pioneerAgeRestricted", p2, p3)
	end,
	reportInterstitialImpression = function(p2)
		pioneerAgeRestrictedInterstitialImpression("pioneerAgeRestricted", p2)
	end,
	reportAction = function(p2, p3)
		pioneerAgeRestrictedActionClicked("pioneerAgeRestricted", p2, p3)
	end,
	reportLinkOutFailed = function(p2)
		pioneerAgeRestrictedLinkOutFailed("pioneerAgeRestricted", p2)
	end
}
