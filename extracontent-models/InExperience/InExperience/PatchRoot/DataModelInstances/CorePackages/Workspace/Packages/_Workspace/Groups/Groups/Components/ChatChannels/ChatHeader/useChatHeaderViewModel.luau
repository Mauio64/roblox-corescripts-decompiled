local parent = script:FindFirstAncestor("Groups").Parent

local UserLib = require(parent.UserLib)
require(script.Parent.ChatHeaderView)
local useChatOverflowMenu = require(script.Parent.Parent.useChatOverflowMenu)

local function useChatHeaderViewModel(data)
	local v = useChatOverflowMenu(data.overflowActions)

	local isUserIcon = data.iconType == "user"
	local icon

	if isUserIcon then
		icon = UserLib.Utils.getRbxthumbWithTypeSizeAndOptions(
			tostring(data.iconTargetId),
			UserLib.Utils.Constants.RbxthumbTypes.AvatarHeadShot,
			150
		)
	else
		icon = `rbxassetid://{data.iconTargetId}`
	end

	return {
		title = data.title,
		subtitle = data.subtitle,
		icon = icon,
		isUserIcon = isUserIcon,
		ctaButton = data.ctaButton,
		onClick = data.onClick,
		menuItems = v.menuItems,
		isMenuOpen = v.isMenuOpen,
		onToggleMenu = v.onToggleMenu,
		onCloseMenu = v.onCloseMenu,
		LayoutOrder = data.LayoutOrder,
		testId = data.testId or "--groups-chat-header"
	}
end

return useChatHeaderViewModel
