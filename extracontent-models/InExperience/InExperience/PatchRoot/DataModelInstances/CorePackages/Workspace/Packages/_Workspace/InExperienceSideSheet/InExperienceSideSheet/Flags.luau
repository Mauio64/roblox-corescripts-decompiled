local parent = script:FindFirstAncestor("InExperienceSideSheet").Parent
local SharedFlags = require(parent.SharedFlags)

return {
	FIntSideSheetLoadBehavior = require(script.FIntSideSheetLoadBehavior),
	FFlagClosePeoplePageWhenNoRoomBesideSideSheet = require(script.FFlagClosePeoplePageWhenNoRoomBesideSideSheet),
	FFlagDeferPeoplePageContentsBesideSideSheet = SharedFlags.FFlagDeferPeoplePageContentsBesideSideSheet,
	FFlagSideSheetEmphasizeLeave = require(script.FFlagSideSheetEmphasizeLeave),
	FFlagSideSheetFullWidthScrollView = require(script.FFlagSideSheetFullWidthScrollView),
	FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu,
	FFlagMoveTraversalButtonToSideSheet = SharedFlags.FFlagMoveTraversalButtonToSideSheet,
	FFlagSideSheetOpenPeoplePage = SharedFlags.FFlagSideSheetOpenPeoplePage,
	FFlagSideSheetOpenPeoplePageRestoreChat = game:DefineFastFlag("SideSheetOpenPeoplePageRestoreChat2", false),
	FFlagPioneerLogoutButtonLabel = game:DefineFastFlag("PioneerLogoutButtonLabel", false),
	FFlagPioneerSwitchServerNextToRespawn = game:DefineFastFlag("PioneerSwitchServerNextToRespawn", false)
}
