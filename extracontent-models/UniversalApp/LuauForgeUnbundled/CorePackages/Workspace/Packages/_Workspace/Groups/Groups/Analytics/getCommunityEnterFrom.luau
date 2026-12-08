local v5 = {
	communitySidebar = true,
	ItemDetailsPage = true,
	[require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SocialLuaAnalytics").Analytics.Enums.Sources.ProfilePlatform] = true
}

table.freeze(v5)

local function getCommunityEnterFrom(p2)
	if p2 == nil or p2 == "" then
		return "direct"
	end

	if v5[p2] then
		return p2
	end

	return "unknown"
end

return getCommunityEnterFrom
