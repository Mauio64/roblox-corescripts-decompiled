require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/SignalsReact")
local fFlagKeepSideSheetOpenBesideMenu = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/SharedFlags").FFlagKeepSideSheetOpenBesideMenu

local inviteFriendsBesideSideSheet = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/GameInvite/utils/inviteFriendsBesideSideSheet")

local function getInviteFriendsArea(p2)
	if fFlagKeepSideSheetOpenBesideMenu then
		return (inviteFriendsBesideSideSheet.getInviteFriendsAreaBesideSideSheet(p2))
	end

	return nil
end

return function()
	return SignalsReact.useSignalState(getInviteFriendsArea)
end
