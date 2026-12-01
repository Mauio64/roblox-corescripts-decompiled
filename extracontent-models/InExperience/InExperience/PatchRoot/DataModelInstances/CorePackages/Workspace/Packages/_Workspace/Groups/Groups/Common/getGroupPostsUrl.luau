local parent = script:FindFirstAncestor("Groups").Parent
local UrlBuilder = require(parent.UrlBuilder)
local urlBuilder = UrlBuilder.UrlBuilder.fromString("www:communities/{groupId}#!/forums/{category}")

local function getGroupPostsUrl(groupId: string, p: string)
	return urlBuilder({ groupId = groupId, category = `category-{p}` })
end

return getGroupPostsUrl
