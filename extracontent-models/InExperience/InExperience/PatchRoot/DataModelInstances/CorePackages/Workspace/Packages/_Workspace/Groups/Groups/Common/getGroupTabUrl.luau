local parent = script:FindFirstAncestor("Groups").Parent
local UrlBuilder = require(parent.UrlBuilder)
local urlBuilder = UrlBuilder.UrlBuilder

local v = urlBuilder.fromString("www:communities/{groupId}#!/{tab}")
local v2 = urlBuilder.fromString("www:communities/{groupId}")

local function getGroupTabUrl(groupId: string, tab: string?)
	if tab then
		return v({ groupId = groupId, tab = tab })
	end

	return v2({ groupId = groupId })
end

return getGroupTabUrl
