local module = require("@luauforge/bundled/dPm")
local module2 = require("@luauforge/bundled/eAc")

return function()
	return module2({
		name = module.AddFriendsPage,
		extraProps = { titleKey = "Feature.Friends.Feature.Friends.Heading.AddFriends" }
	})
end
