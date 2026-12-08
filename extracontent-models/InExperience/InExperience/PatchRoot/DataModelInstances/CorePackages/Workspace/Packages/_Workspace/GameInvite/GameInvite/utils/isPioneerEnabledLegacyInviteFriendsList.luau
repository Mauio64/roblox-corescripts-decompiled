local GameInvite = script:FindFirstAncestor("GameInvite")
local parent = GameInvite.Parent

local FFlagPioneerEnabledLegacyInviteFriendsList = require(GameInvite.Flags.FFlagPioneerEnabledLegacyInviteFriendsList)
local isPioneerLaunch

if FFlagPioneerEnabledLegacyInviteFriendsList then
	local PioneerUtils = require(parent.PioneerUtils)
	isPioneerLaunch = PioneerUtils.isPioneerLaunch
end

local v

if FFlagPioneerEnabledLegacyInviteFriendsList then
	v = isPioneerLaunch()
else
	v = false
end

local function isPioneerEnabledLegacyInviteFriendsList()
	return v
end

return isPioneerEnabledLegacyInviteFriendsList
