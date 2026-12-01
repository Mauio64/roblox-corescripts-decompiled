local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/DataHydration")

local function notifyCommunityMembershipChanged()
	DataHydration.Group.getGroupInfoStore(false).notifyMembershipChanged()
end

return notifyCommunityMembershipChanged
