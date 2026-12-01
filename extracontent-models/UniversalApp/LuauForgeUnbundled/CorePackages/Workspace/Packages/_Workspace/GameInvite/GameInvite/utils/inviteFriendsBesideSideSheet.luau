require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/Signals")

local function getInviteFriendsIntegrationId()
	return require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/InExperienceSideSheetStore/Constants").IntegrationIds.InviteFriends
end

local function getSideSheetStore()
	return require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/InExperienceSideSheetStore/GetSideSheetStore")(false)
end

return {
	getInviteFriendsAreaBesideSideSheet = function(p2)
		return require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/InExperienceSideSheetStore/getClaimedWindowAreaBesideSideSheet")(require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/InExperienceSideSheetStore/Constants").IntegrationIds.InviteFriends, p2)
	end,
	isInviteFriendsClaimedBesideSideSheet = function(): boolean
		return require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/InExperienceSideSheetStore/GetSideSheetStore")(false).getWindowShownBesideSideSheet(false) == require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/InExperienceSideSheetStore/Constants").IntegrationIds.InviteFriends
	end,
	releaseInviteFriendsBesideSideSheet = function()
		local inviteClosed = require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/InExperienceSideSheetStore/AnalyticsConstants").Source.InviteClosed
		require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/InExperienceSideSheetStore/releaseWindowBesideSideSheet")(require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/InExperienceSideSheetStore/Constants").IntegrationIds.InviteFriends, inviteClosed)
	end,
	dropInviteFriendsClaimBesideSideSheet = function()
		if require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/InExperienceSideSheetStore/GetSideSheetStore")(false).getWindowShownBesideSideSheet(false) == require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/InExperienceSideSheetStore/Constants").IntegrationIds.InviteFriends then
			require("@game/CorePackages/Workspace/Packages/_Workspace/GameInvite/InExperienceSideSheetStore/GetSideSheetStore")(false).setWindowShownBesideSideSheet(nil)
		end
	end
}
