local UserList = script:FindFirstAncestor("UserList")
local parent = UserList.Parent

local Foundation = require(parent.Foundation)
local Enums = require(UserList.Common.Enums)
require(UserList.Common.Types)

local IconName = Foundation.Enums.IconName
local ButtonVariant = Foundation.Enums.ButtonVariant
local ButtonTypes = Enums.ButtonTypes
local ClientCtaActions = Enums.ClientCtaActions

return {
	[ClientCtaActions.ViewProfile] = {
		buttonType = ButtonTypes.View,
		handlerKey = ButtonTypes.View,
		variant = ButtonVariant.Standard
	},
	[ClientCtaActions.RequestFriendship] = {
		buttonType = ButtonTypes.Add,
		handlerKey = ButtonTypes.Add
	},
	[ClientCtaActions.AcceptFriendRequest] = {
		buttonType = ButtonTypes.Accept,
		handlerKey = ButtonTypes.Accept
	},
	[ClientCtaActions.DeclineFriendRequest] = {
		buttonType = ButtonTypes.Dismiss,
		handlerKey = ButtonTypes.Dismiss,
		icon = IconName.X
	},
	[ClientCtaActions.PendingFriendRequest] = {
		buttonType = ButtonTypes.Pending,
		isDisabled = true
	}
}
