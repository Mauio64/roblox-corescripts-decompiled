local parent = script.Parent.Parent

local FFlagCapturesGalleryAboveSideSheet = require(parent.SharedFlags.FFlagCapturesGalleryAboveSideSheet)
local purchasePromptDisplayOrder = FFlagCapturesGalleryAboveSideSheet and 16 or 14
return {
	SideSheetDisplayOrder = 12,
	WindowBesideSideSheetDisplayOrder = 13,
	PurchasePromptDisplayOrder = purchasePromptDisplayOrder,
	PurchasePromptTooltipDisplayOrder = purchasePromptDisplayOrder + 1,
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
