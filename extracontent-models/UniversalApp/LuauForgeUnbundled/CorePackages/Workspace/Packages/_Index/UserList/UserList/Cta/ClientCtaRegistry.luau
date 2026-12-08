local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/UserList/Foundation")
local Enums = require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Common/Enums")
require("@game/CorePackages/Workspace/Packages/_Index/UserList/UserList/Common/Types")

local iconName = Foundation.Enums.IconName
local buttonVariant = Foundation.Enums.ButtonVariant
local buttonTypes = Enums.ButtonTypes
local clientCtaActions = Enums.ClientCtaActions

return {
	[clientCtaActions.ViewProfile] = {
		buttonType = buttonTypes.View,
		handlerKey = buttonTypes.View,
		variant = buttonVariant.Standard
	},
	[clientCtaActions.RequestFriendship] = {
		buttonType = buttonTypes.Add,
		handlerKey = buttonTypes.Add
	},
	[clientCtaActions.AcceptFriendRequest] = {
		buttonType = buttonTypes.Accept,
		handlerKey = buttonTypes.Accept
	},
	[clientCtaActions.DeclineFriendRequest] = {
		buttonType = buttonTypes.Dismiss,
		handlerKey = buttonTypes.Dismiss,
		icon = iconName.X
	},
	[clientCtaActions.PendingFriendRequest] = {
		buttonType = buttonTypes.Pending,
		isDisabled = true
	}
}
