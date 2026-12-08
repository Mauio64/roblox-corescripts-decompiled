local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local buttonVariant = Foundation.Enums.ButtonVariant
local buttonSize = Foundation.Enums.ButtonSize
local inputSize = Foundation.Enums.InputSize

local module = require("@luauforge/bundled/dPm")
local useSetDrawerVisible = require("@luauforge/bundled/ivi").Hooks.useSetDrawerVisible
local module2 = require("@luauforge/bundled/ilP")

local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local module4 = require("@luauforge/bundled/fVq")
local fFlagCTAChangeMorePageFlyoutButtonText = SharedFlags.FFlagCTAChangeMorePageFlyoutButtonText
local fFlagFlyoutMediumBottomActionButtons = SharedFlags.FFlagFlyoutMediumBottomActionButtons

local function FlyoutLogoutButton(p2)
	local v5 = useSetDrawerVisible()
	local v6 = React.useCallback(function()
		v5(false)
	end, {})

	local createElement = React.createElement
	local v8 = {
		item = {
			badgeCount = 0,
			context = { page = module.LogoutConfirmation },
			itemType = "LogOut",
			textKey = (fFlagCTAChangeMorePageFlyoutButtonText or module4) and "Feature.AccountLock.Action.Signout" or "Application.Logout.Action.Logout"
		},
		willActivate = v6,
		layoutOrder = p2.layoutOrder,
		foundationButtonType = buttonVariant.Standard,
		foundationButtonSize = 0
	}
	local v9 = if fFlagFlyoutMediumBottomActionButtons then inputSize.Medium else buttonSize.Large
	v8.foundationButtonSize = v9
	return createElement(module2, v8)
end

return FlyoutLogoutButton
