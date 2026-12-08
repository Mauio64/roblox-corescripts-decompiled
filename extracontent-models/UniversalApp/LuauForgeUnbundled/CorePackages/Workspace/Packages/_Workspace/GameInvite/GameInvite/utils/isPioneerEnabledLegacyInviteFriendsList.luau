local FFlagPioneerEnabledLegacyInviteFriendsList = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/Flags/FFlagPioneerEnabledLegacyInviteFriendsList")

local isPioneerLaunch = if FFlagPioneerEnabledLegacyInviteFriendsList then require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/PioneerUtils").isPioneerLaunch else nil

local v5 = if FFlagPioneerEnabledLegacyInviteFriendsList then isPioneerLaunch() else false

local function isPioneerEnabledLegacyInviteFriendsList()
	return v5
end

return isPioneerEnabledLegacyInviteFriendsList
