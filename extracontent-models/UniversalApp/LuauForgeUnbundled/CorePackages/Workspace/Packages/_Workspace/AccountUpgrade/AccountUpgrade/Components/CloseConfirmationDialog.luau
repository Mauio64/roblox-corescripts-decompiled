local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/React")

local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/FocusNavigationUtils")
local focusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot

local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/Foundation")
local dialog = Foundation.Dialog
local view = Foundation.View
local text = Foundation.Text
local icon = Foundation.Icon
local iconSize = Foundation.Enums.IconSize
local iconVariant = Foundation.Enums.IconVariant
local buttonVariant = Foundation.Enums.ButtonVariant
local dialogSize = Foundation.Enums.DialogSize
local orientation = Foundation.Enums.Orientation

local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/Localization").Hooks.useLocalization
local useMobilePage = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/AccountUpgrade/MobilePage/useMobilePage")
local module5 = require("@luauforge/bundled/gFH")

local frozen = table.freeze({})

local function CloseConfirmationDialog(p2)
	local v5 = Foundation.Hooks.useTokens()
	local v6 = useMobilePage()
	local v7 = useFocusRoot({
		surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.PopUp,
		isAutoFocusRoot = true
	})
	local v8 = if module5 then p2 else frozen
	local testId = v8.testId or "account-upgrade-close-dialog"

	local v9 = useLocalization({
		titleText = not v8.titleText and (v8.titleKey or "Authentication.SignUp.Header.CancelAccountCreation") or nil,
		bodyText = not v8.bodyText and (v8.bodyKey or "Authentication.SignUp.Subtitle.YoureAlmostThereClose") or nil,
		continueSetupText = not v8.primaryText and (v8.primaryKey or "Authentication.SignUp.Action.ContinueSetup") or nil,
		cancelText = not v8.secondaryText and (v8.secondaryKey or "Authentication.SignUp.Action.Cancel") or nil
	})

	local v10 = {
		titleText = v8.titleText or v9.titleText,
		bodyText = v8.bodyText or v9.bodyText,
		continueSetupText = v8.primaryText or v9.continueSetupText,
		cancelText = v8.secondaryText or v9.cancelText
	}

	local state, setState = React.useState(false)
	local ref = React.useRef(false)
	local onSignOut = p2.onSignOut
	local v11 = React.useCallback(function()
		if ref.current then
			return
		end

		ref.current = true
		setState(true)
		onSignOut()
	end, { onSignOut })

	local onBack = p2.onBack
	local v12 = React.useCallback(function()
		if not ref.current then
			onBack()
		end
	end, { onBack })

	local formatted = `{testId}--title`
	local v13

	if v8.icon then
		v13 = React.createElement(
			view,
			{ tag = "row align-y-center gap-small size-full-0 auto-y", LayoutOrder = 1 },
			{
				Icon = React.createElement(icon, {
					name = v8.icon,
					variant = iconVariant.Filled,
					size = iconSize.Large,
					style = v5.Color.System.Warning,
					LayoutOrder = 1,
					testId = `{testId}--icon`
				}),
				Title = React.createElement(text, {
					Text = v10.titleText,
					tag = "fill auto-y text-heading-small text-wrap text-align-x-left content-emphasis",
					LayoutOrder = 2,
					testId = formatted
				})
			}
		)
	else
		v13 = React.createElement(text, {
			Text = v10.titleText,
			tag = "size-full-0 auto-y text-heading-small text-wrap text-align-x-left content-emphasis",
			LayoutOrder = 1,
			testId = formatted
		})
	end

	local v14 = {
		{
			text = v10.continueSetupText,
			variant = buttonVariant.Emphasis,
			onActivated = v12,
			isDisabled = state
		},
		{
			text = v10.cancelText,
			variant = buttonVariant.Standard,
			onActivated = v11,
			isLoading = state
		}
	}

	local createElement = React.createElement
	local root = dialog.Root
	local v15 = {
		ref = v7,
		size = dialogSize.Small,
		disablePortal = false,
		hasBackdrop = true,
		testId = testId
	}

	local v16 = {
		Header = React.createElement(view, {
			tag = "col gap-xsmall size-full-0 auto-y",
			padding = {
				top = UDim.new(0, v5.Size.Size_450),
				bottom = UDim.new(0, v5.Padding.Large)
			},
			LayoutOrder = 1,
			testId = `{testId}--header`
		}, {
			Title = v13,
			Body = React.createElement(dialog.Text, {
				Text = v10.bodyText,
				LayoutOrder = 2
			})
		}),
		Actions = 0
	}

	local createElement2 = React.createElement
	local actions = dialog.Actions

	local v18 = if v6 then orientation.Vertical else orientation.Horizontal
	v16.Actions = createElement2(actions, {
		LayoutOrder = 3,
		actions = v14,
		orientation = v18
	})
	return createElement(root, v15, v16)
end

return CloseConfirmationDialog
