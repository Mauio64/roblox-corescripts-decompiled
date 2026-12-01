local makeActionCreator = require("@luauforge/bundled/dAv").makeActionCreator
require("@luauforge/bundled/dAo")

return makeActionCreator("ClearFeedItemRenderedRows", function(p2, p3, p4, p5)
	return { appPage = p2, secondaryKey = p3, feedItemPosition = p4, feedItem = p5 }
end)
