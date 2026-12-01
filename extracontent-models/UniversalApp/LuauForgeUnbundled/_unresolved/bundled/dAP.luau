local makeActionCreator = require("@luauforge/bundled/dAv").makeActionCreator
require("@luauforge/bundled/dAo")

return makeActionCreator("AddOmniRecommendations", function(p2, isAppend)
	return {
		recommendations = { [p2.pageType] = p2 },
		isAppend = isAppend
	}
end)
