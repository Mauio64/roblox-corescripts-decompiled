local makeActionCreator = require("@luauforge/bundled/dAv").makeActionCreator
require("@luauforge/bundled/dAJ")

return makeActionCreator("AddTextSearchResults", function(data)
	return { searchUuid = data.searchUuid, topicId = data.topicId, entry = data.entry }
end)
