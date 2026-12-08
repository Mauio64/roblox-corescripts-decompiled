local urlBuilder = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/UrlBuilder").UrlBuilder
local FFlagEnableGroupWebViewAppParam = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Flags/FFlagEnableGroupWebViewAppParam")

local constants = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/constants")

local v5 = urlBuilder.fromString("www:communities/{groupId}#!/forums/{category}")

local function getGroupPostsUrl(p2, p3)
	local v6 = v5({ groupId = p2, category = `category-{p3}` })

	if FFlagEnableGroupWebViewAppParam then
		return v6 .. constants.WEB_APP_VIEW_PARAM
	end

	return v6
end

return getGroupPostsUrl
