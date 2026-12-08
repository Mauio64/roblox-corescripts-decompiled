local Groups = script:FindFirstAncestor("Groups")
local parent = Groups.Parent
local UrlBuilder = require(parent.UrlBuilder)
local urlBuilder = UrlBuilder.UrlBuilder
local FFlagEnableGroupWebViewAppParam = require(Groups.Flags.FFlagEnableGroupWebViewAppParam)
local constants = require(Groups.Common.constants)

local v = urlBuilder.fromString("www:communities/{groupId}#!/{tab}")
local v2 = urlBuilder.fromString("www:communities/{groupId}")

local function getGroupTabUrl(groupId: string, tab: string?)
	if not tab then
		return v2({ groupId = groupId })
	end

	local v3 = v({ groupId = groupId, tab = tab })

	if FFlagEnableGroupWebViewAppParam then
		return v3 .. constants.WEB_APP_VIEW_PARAM
	end

	return v3
end

return getGroupTabUrl
