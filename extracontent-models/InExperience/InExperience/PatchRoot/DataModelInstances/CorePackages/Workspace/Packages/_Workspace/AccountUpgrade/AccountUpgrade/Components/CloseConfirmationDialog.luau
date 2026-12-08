local AccountUpgrade = script:FindFirstAncestor("AccountUpgrade")
local parent = AccountUpgrade.Parent

local React = require(parent.React)

local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot

local Foundation = require(parent.Foundation)
local Dialog = Foundation.Dialog
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local IconSize = Foundation.Enums.IconSize
local IconVariant = Foundation.Enums.IconVariant
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local Orientation = Foundation.Enums.Orientation

local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local useMobilePage = require(AccountUpgrade.MobilePage.useMobilePage)
local FFlagLuaAppSsoLinkCandidate = require(AccountUpgrade.Flags.FFlagLuaAppSsoLinkCandidate)

local frozen = table.freeze({})

local function CloseConfirmationDialog(p)
	local v = Foundation.Hooks.useTokens()
	local v2 = useMobilePage()
	local ref2 = useFocusRoot({
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
		isAutoFocusRoot = true
	})
	local v3 = if FFlagLuaAppSsoLinkCandidate then p else frozen
	local testId = v3.testId or "account-upgrade-close-dialog"

	local v4 = useLocalization({
		titleText = not v3.titleText and (v3.titleKey or "Authentication.SignUp.Header.CancelAccountCreation") or nil,
		bodyText = not v3.bodyText and (v3.bodyKey or "Authentication.SignUp.Subtitle.YoureAlmostThereClose") or nil,
		continueSetupText = not v3.primaryText and (v3.primaryKey or "Authentication.SignUp.Action.ContinueSetup") or nil,
		cancelText = not v3.secondaryText and (v3.secondaryKey or "Authentication.SignUp.Action.Cancel") or nil
	})

	local v5 = {
		titleText = v3.titleText or v4.titleText,
		bodyText = v3.bodyText or v4.bodyText,
		continueSetupText = v3.primaryText or v4.continueSetupText,
		cancelText = v3.secondaryText or v4.cancelText
	}

	local state, setState = React.useState(false)
	local ref = React.useRef(false)
	local onSignOut = p.onSignOut
	local onActivated = React.useCallback(function()
		if ref.current then
			return
		end

		ref.current = true
		setState(true)
		onSignOut()
	end, { onSignOut })

	local onBack = p.onBack
	local onActivated2 = React.useCallback(function()
		if not ref.current then
			onBack()
		end
	end, { onBack })

	local formatted = `{testId}--title`
	local title

	if v3.icon then
		title = React.createElement(
			View,
			{ tag = "row align-y-center gap-small size-full-0 auto-y", LayoutOrder = 1 },
			{
				Icon = React.createElement(Icon, {
					name = v3.icon,
					variant = IconVariant.Filled,
					size = IconSize.Large,
					style = v.Color.System.Warning,
					LayoutOrder = 1,
					testId = `{testId}--icon`
				}),
				Title = React.createElement(Text, {
					Text = v5.titleText,
					tag = "fill auto-y text-heading-small text-wrap text-align-x-left content-emphasis",
					LayoutOrder = 2,
					testId = formatted
				})
			}
		)
	else
		title = React.createElement(Text, {
			Text = v5.titleText,
			tag = "size-full-0 auto-y text-heading-small text-wrap text-align-x-left content-emphasis",
			LayoutOrder = 1,
			testId = formatted
		})
	end

	local actions2 = {
		{
			text = v5.continueSetupText,
			variant = ButtonVariant.Emphasis,
			onActivated = onActivated2,
			isDisabled = state
		},
		{
			text = v5.cancelText,
			variant = ButtonVariant.Standard,
			onActivated = onActivated,
			isLoading = state
		}
	}

	local createElement = React.createElement
	local root = Dialog.Root
	local v6 = {
		ref = ref2,
		size = DialogSize.Small,
		disablePortal = false,
		hasBackdrop = true,
		testId = testId
	}

	local v7 = {
		Header = React.createElement(View, {
			tag = "col gap-xsmall size-full-0 auto-y",
			padding = { top = UDim.new(0, v.Size.Size_450), bottom = UDim.new(0, v.Padding.Large) },
			LayoutOrder = 1,
			testId = `{testId}--header`
		}, {
			Title = title,
			Body = React.createElement(Dialog.Text, { Text = v5.bodyText, LayoutOrder = 2 })
		}),
		Actions = 0
	}

	local createElement2 = React.createElement
	local actions = Dialog.Actions
	local orientation

	if v2 then
		orientation = Orientation.Vertical
	else
		orientation = Orientation.Horizontal
	end

	v7.Actions = createElement2(actions, {
		LayoutOrder = 3,
		actions = actions2,
		orientation = orientation
	})
	return createElement(root, v6, v7)
end

return CloseConfirmationDialog
