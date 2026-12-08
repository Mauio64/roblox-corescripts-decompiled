local appPage = require("@luauforge/bundled/eHB").AppPage

local function getActivitiesTabConfig()
	return {
		id = appPage.FriendsActivityFeed,
		textKey = "Feature.Friends.Heading.Activities",
		getScreen = function()
			return require("@luauforge/deferred/eGb")
		end
	}
end

return getActivitiesTabConfig
