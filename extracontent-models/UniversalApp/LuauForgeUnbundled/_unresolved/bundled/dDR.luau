local makeActionCreator = require("@luauforge/bundled/dDA").makeActionCreator
require("@luauforge/bundled/dDO")

return makeActionCreator("AddTextSearchResults", function(data)
	return { searchUuid = data.searchUuid, topicId = data.topicId, entry = data.entry }
end)
