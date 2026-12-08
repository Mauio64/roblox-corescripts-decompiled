local urlBuilder = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/UrlBuilder").UrlBuilder
local FFlagEnableGroupWebViewAppParam = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Flags/FFlagEnableGroupWebViewAppParam")
local constants = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/constants")

local v5 = urlBuilder.fromString("www:communities/{groupId}#!/{tab}")
local v6 = urlBuilder.fromString("www:communities/{groupId}")

local function getGroupTabUrl(p2, p3)
	if not p3 then
		return v6({ groupId = p2 })
	end

	local v7 = v5({ groupId = p2, tab = p3 })

	if FFlagEnableGroupWebViewAppParam then
		return v7 .. constants.WEB_APP_VIEW_PARAM
	end

	return v7
end

return getGroupTabUrl
