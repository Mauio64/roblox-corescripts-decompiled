local parent = script:FindFirstAncestor("Groups").Parent

local SocialLuaAnalytics = require(parent.SocialLuaAnalytics)
local v = {
	communitySidebar = true,
	ItemDetailsPage = true,
	[SocialLuaAnalytics.Analytics.Enums.Sources.ProfilePlatform] = true
}

table.freeze(v)

local function getCommunityEnterFrom(p: string?)
	if p == nil or p == "" then
		return "direct"
	end

	return if v[p] then p else "unknown"
end

return getCommunityEnterFrom
