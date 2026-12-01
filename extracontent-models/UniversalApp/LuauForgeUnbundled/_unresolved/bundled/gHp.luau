local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local useLocalization = require("@game/CorePackages/Workspace/Packages/Localization").Hooks.useLocalization
local useModalFocus = require("@luauforge/bundled/gpt").useModalFocus

local module = require("@luauforge/bundled/gDL")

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
		local onBrowseOnRoblox = props.onBrowseOnRoblox
		local onBack = props.onBack
		local v10 = module

		if v10 then
			v10 = not (onBrowseOnRoblox == nil) and onBack ~= nil
		end

		local v11 = useLocalization({
			title = v9.title,
			description = v9.description,
			browseOnRoblox = v10 and "Authentication.Pioneer.Action.BrowseOnRoblox" or nil,
			back = v10 and "CommonUI.Controls.Action.Back" or nil
		})

		local v12 = v10 and onBrowseOnRoblox and onBack and {
			LayoutOrder = 2,
			orientation = orientation.Vertical,
			actions = {
				{
					text = v11.browseOnRoblox,
					variant = buttonVariant.Emphasis,
					onActivated = onBrowseOnRoblox
				},
				{
					text = v11.back,
					variant = buttonVariant.Standard,
					onActivated = onBack
				}
			}
		} or nil

		local createElement = React.createElement
		local root = dialog.Root
		local v13 = {
			size = dialogSize.Small,
			hasBackdrop = true,
			disablePortal = not props.portalToFoundationOverlay,
			ref = v7,
			testId = v10 and "pioneer-age-restricted-dialog" or nil
		}

		local createElement2 = React.createElement
		local view = Foundation.View

		local createElement3 = React.createElement
		local view2 = Foundation.View

		local v18 = if v9.hasWarningIcon then React.createElement(Foundation.Icon, {
			name = Foundation.Enums.IconName.TriangleExclamation,
			variant = Foundation.Enums.IconVariant.Filled,
			size = Foundation.Enums.IconSize.Medium,
			style = v8.Color.System.Warning,
			LayoutOrder = 1,
			testId = "pioneer-age-restricted-warning-icon"
		}) else nil
		local v14 = {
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
						WarningIcon = v18,
						Title = React.createElement(Foundation.Text, {
							LayoutOrder = 2,
							Text = v11.title,
							tag = "fill auto-y text-heading-small text-wrap text-align-x-left content-emphasis"
						})
					}
				),
				Description = React.createElement(dialog.Text, {
					LayoutOrder = 2,
					Text = v11.description
				})
			}),
			Actions = 0
		}

		local v19 = if v12 then React.createElement(dialog.Actions, v12) else nil
		v14.Actions = v19
		return createElement(root, v13, v14)
	end
}
