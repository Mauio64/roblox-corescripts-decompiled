local appPage = require("@luauforge/bundled/exj").AppPage

local function getActivitiesTabConfig()
	return {
		id = appPage.FriendsActivityFeed,
		textKey = "Feature.Friends.Heading.Activities",
		getScreen = function()
			return require("@luauforge/deferred/evJ")
		end
	}
end

return getActivitiesTabConfig
