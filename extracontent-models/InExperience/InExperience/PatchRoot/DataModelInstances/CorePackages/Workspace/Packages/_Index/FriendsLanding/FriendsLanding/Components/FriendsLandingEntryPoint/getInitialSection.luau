local FriendsLanding = script:FindFirstAncestor("FriendsLanding")

local filterStates = require(FriendsLanding.Friends.filterStates)
local pageSections = require(FriendsLanding.Friends.pageSections)

local v = {
	candidates = { section = pageSections.TrustedFriendCandidates, filter = filterStates.Trusted }
}

local function getInitialSection(value: string?, p: string)
	if value == nil then
		return nil
	end

	local v2 = v[string.lower(value)]

	return if not (v2 == nil or v2.filter ~= p) then v2.section else nil
end

return getInitialSection
