local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local useLocalization = require("@game/CorePackages/Workspace/Packages/Localization").Hooks.useLocalization
local useModalFocus = require("@luauforge/bundled/gwu").useModalFocus

local module = require("@luauforge/bundled/gNM")
local module2 = require("@luauforge/bundled/gPy")

local dialog = Foundation.Dialog
local dialogSize = Foundation.Enums.DialogSize
local buttonVariant = Foundation.Enums.ButtonVariant
local orientation = Foundation.Enums.Orientation

local v5 = {
	SignInBlocked = "SignInBlocked",
	FaeDownAge = "FaeDownAge",
	SelfDeclared = "SelfDeclared",
	AgeRestricted = "AgeRestricted",
	Ineligible = "Ineligible"
}

local v6 = {
	[v5.SignInBlocked] = {
		title = "Authentication.Pioneer.Heading.GameUnavailable",
		description = "Authentication.Pioneer.Description.MinimumAgeNotMet",
		hasWarningIcon = true
	},
	[v5.FaeDownAge] = {
		title = "Authentication.Pioneer.Heading.PlayOnRoblox",
		description = "Authentication.Pioneer.Description.ProgressSavedOnRoblox",
		hasWarningIcon = false
	},
	[v5.SelfDeclared] = {
		title = "Authentication.Pioneer.Heading.PlayOnRoblox",
		description = "Authentication.Pioneer.Description.AccountReadyOnRoblox",
		hasWarningIcon = true
	},
	[v5.AgeRestricted] = {
		title = "Authentication.Pioneer.Heading.NotAvailableForAge",
		description = "Authentication.Pioneer.Description.MinimumAgeNotMetOtherGames",
		hasWarningIcon = true
	},
	[v5.Ineligible] = {
		title = "Authentication.Pioneer.Heading.GameUnavailable",
		description = "Authentication.Pioneer.Description.GameNotAvailableOtherGames",
		hasWarningIcon = true
	}
}

return {
	BlockedState = v5,
	PioneerAgeRestrictedView = function(props)
		local v7 = useModalFocus()
		local v8 = Foundation.Hooks.useTokens()
		local v9 = v6[props.blockedState] or v6[v5.SignInBlocked]
		local onBack = if module then props.onBack else nil
		local onBrowseOnRoblox = if onBack and module2 then props.onBrowseOnRoblox else nil

		local v10 = useLocalization({
			title = v9.title,
			description = v9.description,
			browseOnRoblox = onBrowseOnRoblox and "Authentication.Pioneer.Action.BrowseOnRoblox" or nil,
			back = onBack and "CommonUI.Controls.Action.Back" or nil
		})
		local v11

		if onBack then
			local v12 = {
				text = v10.back,
				variant = buttonVariant.Standard,
				onActivated = onBack
			}

			v11 = { LayoutOrder = 2, orientation = 0, actions = 0 }

			local v13 = if onBrowseOnRoblox then orientation.Vertical else nil
			v11.orientation = v13
			v11.actions = onBrowseOnRoblox and {
				{
					text = v10.browseOnRoblox,
					variant = buttonVariant.Emphasis,
					onActivated = onBrowseOnRoblox
				},
				v12
			} or { v12 }
		end

		local createElement = React.createElement
		local root = dialog.Root
		local v12 = {
			size = dialogSize.Small,
			hasBackdrop = true,
			disablePortal = not props.portalToFoundationOverlay,
			ref = v7,
			testId = v11 and "pioneer-age-restricted-dialog" or nil
		}

		local createElement2 = React.createElement
		local view = Foundation.View

		local createElement3 = React.createElement
		local view2 = Foundation.View

		local v17 = if v9.hasWarningIcon then React.createElement(Foundation.Icon, {
			name = Foundation.Enums.IconName.TriangleExclamation,
			variant = Foundation.Enums.IconVariant.Filled,
			size = Foundation.Enums.IconSize.Medium,
			style = v8.Color.System.Warning,
			LayoutOrder = 1,
			testId = "pioneer-age-restricted-warning-icon"
		}) else nil
		local v13 = {
			Body = createElement2(view, {
				tag = "col gap-small size-full-0 auto-y padding-top-large"
			}, {
				Heading = createElement3(
					view2,
					{
						LayoutOrder = 1,
						tag = "row align-y-center gap-small size-full-0 auto-y"
					},
					{
						WarningIcon = v17,
						Title = React.createElement(Foundation.Text, {
							LayoutOrder = 2,
							Text = v10.title,
							tag = "fill auto-y text-heading-small text-wrap text-align-x-left content-emphasis"
						})
					}
				),
				Description = React.createElement(dialog.Text, {
					LayoutOrder = 2,
					Text = v10.description
				})
			}),
			Actions = 0
		}

		local v18 = if v11 then React.createElement(dialog.Actions, v11) else nil
		v13.Actions = v18
		return createElement(root, v12, v13)
	end
}
