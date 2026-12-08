local fFlagGameInviteEnableJoinForPioneer = require("@game/CorePackages/Workspace/Packages/_Workspace/NotificationsCommon/SharedFlags").FFlagGameInviteEnableJoinForPioneer

local isPioneerLaunch = if fFlagGameInviteEnableJoinForPioneer then require("@game/CorePackages/Workspace/Packages/_Workspace/NotificationsCommon/PioneerUtils").isPioneerLaunch else nil

if fFlagGameInviteEnableJoinForPioneer then
	return (isPioneerLaunch())
end

return false
