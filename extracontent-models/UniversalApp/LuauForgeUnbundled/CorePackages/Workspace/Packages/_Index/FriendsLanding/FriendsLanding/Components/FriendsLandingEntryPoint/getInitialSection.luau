local filterStates = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Friends/filterStates")
local v5 = {
	candidates = {
		section = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Friends/pageSections").TrustedFriendCandidates,
		filter = filterStates.Trusted
	}
}

local function getInitialSection(value, p2)
	if value == nil then
		return nil
	end

	local v6 = v5[string.lower(value)]

	if v6 == nil or v6.filter ~= p2 then
		return nil
	end

	return v6.section
end

return getInitialSection
