local module = require("@luauforge/bundled/ica")
require("@luauforge/bundled/ice")

local function trackBuyRobuxPageContentShown(p2)
	local impressionMetadata = p2.getImpressionMetadata()
	p2.trackFlow(module.ViewName.ProductPurchase, module.EventType.ViewShown, nil, impressionMetadata)
	return impressionMetadata
end

return trackBuyRobuxPageContentShown
