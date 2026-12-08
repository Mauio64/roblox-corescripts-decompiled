local Groups = script:FindFirstAncestor("Groups")
local parent = Groups.Parent
local UrlBuilder = require(parent.UrlBuilder)
local urlBuilder = UrlBuilder.UrlBuilder
local FFlagEnableGroupWebViewAppParam = require(Groups.Flags.FFlagEnableGroupWebViewAppParam)

local constants = require(Groups.Common.constants)

local v = urlBuilder.fromString("www:communities/{groupId}#!/forums/{category}")

local function getGroupPostsUrl(groupId: string, p: string)
	local v2 = v({ groupId = groupId, category = `category-{p}` })

	if FFlagEnableGroupWebViewAppParam then
		return v2 .. constants.WEB_APP_VIEW_PARAM
	end

	return v2
end

return getGroupPostsUrl
