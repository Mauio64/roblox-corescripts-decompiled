local makeActionCreator = require("@luauforge/bundled/dDA").makeActionCreator
require("@luauforge/bundled/dDt")

return makeActionCreator("AddOmniRecommendations", function(p2, isAppend)
	return {
		recommendations = { [p2.pageType] = p2 },
		isAppend = isAppend
	}
end)
