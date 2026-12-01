local parent = script:FindFirstAncestor("InExperienceShop").Parent

local Foundation = require(parent.Foundation)
local IconName = Foundation.Enums.IconName

return {
	OVERFLOW_ICON = IconName.ThreeDotsHorizontal,
	REPORT_ICON = "icons/actions/feedback",
	REPORT_MENU_ITEM_ID = "report",
	CONTENT_PERSONALIZATION_MENU_ITEM_ID = "personalization",
	CONTENT_PERSONALIZATION_ICON = IconName.Gear
}
