local urlBuilder = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/UrlBuilder").UrlBuilder

local v5 = urlBuilder.fromString("www:communities/{groupId}#!/{tab}")
local v6 = urlBuilder.fromString("www:communities/{groupId}")

local function getGroupTabUrl(p2, p3)
	if p3 then
		return v5({ groupId = p2, tab = p3 })
	end

	return v6({ groupId = p2 })
end

return getGroupTabUrl
