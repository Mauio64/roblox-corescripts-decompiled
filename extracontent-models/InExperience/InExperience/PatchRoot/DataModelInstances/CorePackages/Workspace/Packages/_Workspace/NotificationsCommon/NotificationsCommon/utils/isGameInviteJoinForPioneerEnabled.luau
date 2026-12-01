local parent = script:FindFirstAncestor("NotificationsCommon").Parent

local SharedFlags = require(parent.SharedFlags)
local FFlagGameInviteEnableJoinForPioneer = SharedFlags.FFlagGameInviteEnableJoinForPioneer
local isPioneerLaunch

if FFlagGameInviteEnableJoinForPioneer then
	local PioneerUtils = require(parent.PioneerUtils)
	isPioneerLaunch = PioneerUtils.isPioneerLaunch
end

local v

if FFlagGameInviteEnableJoinForPioneer then
	v = isPioneerLaunch()
else
	v = false
end

local function isGameInviteJoinForPioneerEnabled()
	return v
end

return isGameInviteJoinForPioneerEnabled
