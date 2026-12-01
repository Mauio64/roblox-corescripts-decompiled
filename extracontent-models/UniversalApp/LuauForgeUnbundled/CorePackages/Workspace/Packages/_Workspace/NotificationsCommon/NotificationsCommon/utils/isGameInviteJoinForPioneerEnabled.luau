local fFlagGameInviteEnableJoinForPioneer = require("@game/CorePackages/Workspace/Packages/_Workspace/NotificationsCommon/SharedFlags").FFlagGameInviteEnableJoinForPioneer

local isPioneerLaunch = if fFlagGameInviteEnableJoinForPioneer then require("@game/CorePackages/Workspace/Packages/_Workspace/NotificationsCommon/PioneerUtils").isPioneerLaunch else nil

local v5 = if fFlagGameInviteEnableJoinForPioneer then isPioneerLaunch() else false

local function isGameInviteJoinForPioneerEnabled()
	return v5
end

return isGameInviteJoinForPioneerEnabled
