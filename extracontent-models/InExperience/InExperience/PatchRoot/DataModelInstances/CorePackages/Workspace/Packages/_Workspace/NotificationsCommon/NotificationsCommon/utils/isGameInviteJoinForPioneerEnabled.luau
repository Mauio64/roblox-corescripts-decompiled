local parent = script:FindFirstAncestor("NotificationsCommon").Parent

local SharedFlags = require(parent.SharedFlags)
local FFlagGameInviteEnableJoinForPioneer = SharedFlags.FFlagGameInviteEnableJoinForPioneer
local isPioneerLaunch

if FFlagGameInviteEnableJoinForPioneer then
	local PioneerUtils = require(parent.PioneerUtils)
	isPioneerLaunch = PioneerUtils.isPioneerLaunch
end

if FFlagGameInviteEnableJoinForPioneer then
	return (isPioneerLaunch())
end

return false
