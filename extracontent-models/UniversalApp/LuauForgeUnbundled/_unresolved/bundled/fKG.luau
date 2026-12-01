local module = require("@luauforge/bundled/dMt")
local module2 = require("@luauforge/bundled/epT")

return function()
	return module2({
		name = module.AddFriendsPage,
		extraProps = { titleKey = "Feature.Friends.Feature.Friends.Heading.AddFriends" }
	})
end
