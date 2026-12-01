local parent = script:FindFirstAncestor("ProfilePlatform").Parent

local DataHydration = require(parent.DataHydration)

local function notifyCommunityMembershipChanged()
	DataHydration.Group.getGroupInfoStore(false).notifyMembershipChanged()
end

return notifyCommunityMembershipChanged
