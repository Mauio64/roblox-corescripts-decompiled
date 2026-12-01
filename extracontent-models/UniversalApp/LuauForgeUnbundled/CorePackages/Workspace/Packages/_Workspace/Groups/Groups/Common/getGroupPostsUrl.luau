local urlBuilder = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/UrlBuilder").UrlBuilder.fromString("www:communities/{groupId}#!/forums/{category}")

local function getGroupPostsUrl(p2, p3)
	return urlBuilder({ groupId = p2, category = `category-{p3}` })
end

return getGroupPostsUrl
