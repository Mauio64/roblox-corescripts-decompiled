local parent = script:FindFirstAncestor("GameInvite").Parent

require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local SharedFlags = require(parent.SharedFlags)
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu

local inviteFriendsBesideSideSheet = require(script.Parent.inviteFriendsBesideSideSheet)

local function getInviteFriendsArea(p)
	if FFlagKeepSideSheetOpenBesideMenu then
		return (inviteFriendsBesideSideSheet.getInviteFriendsAreaBesideSideSheet(p))
	end

	return nil
end

return function()
	return SignalsReact.useSignalState(getInviteFriendsArea)
end
