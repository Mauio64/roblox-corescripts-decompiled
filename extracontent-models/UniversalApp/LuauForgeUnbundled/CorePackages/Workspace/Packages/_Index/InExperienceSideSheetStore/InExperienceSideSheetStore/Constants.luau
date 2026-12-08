local v5 = require("@game/CorePackages/Workspace/Packages/_Index/InExperienceSideSheetStore/SharedFlags/FFlagCapturesGalleryAboveSideSheet") and 16 or 14

return {
	SideSheetDisplayOrder = 12,
	WindowBesideSideSheetDisplayOrder = 13,
	PurchasePromptDisplayOrder = v5,
	PurchasePromptTooltipDisplayOrder = v5 + 1,
	GalleryCarouselDisplayOrder = 14,
	GalleryCreationFlowDisplayOrder = 15,
	FriendsChatFrameDisplayOrder = 20,
	FriendsChatDisplayOrder = 30,
	FriendsChatOverlayDisplayOrder = 40,
	IntegrationIds = {
		People = "people",
		InviteFriends = "invite_friends",
		ConnectDropdown = "connect_dropdown"
	}
}
