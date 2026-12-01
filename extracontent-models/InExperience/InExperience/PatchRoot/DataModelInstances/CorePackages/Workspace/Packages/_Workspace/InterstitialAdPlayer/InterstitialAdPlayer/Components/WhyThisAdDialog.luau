local parent = script:FindFirstAncestor("InterstitialAdPlayer").Parent

local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local Foundation = require(parent.Foundation)
local Localization = require(parent.Localization)
local React = require(parent.React)
local Responsive = require(parent.Responsive)

local Button = Foundation.Button
local Dialog = Foundation.Dialog
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize
local InputSize = Foundation.Enums.InputSize
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local useLocalization = Localization.Hooks.useLocalization

local function WhyThisAdDialog(props)
	local v = useLocalization({
		Title = "CoreScripts.Ads.Label.WhyThisAd",
		LearnMore = "InGame.CommonUI.Badge.Popup.LearnMoreLink"
	})

	local ref = useFocusRoot({
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
		isAutoFocusRoot = true
	})

	local v2 = Responsive.usePreferredInput() == Responsive.Input.Directional
	local v3 = props.learnMoreUrl ~= ""
	local v4

	if props.payerName == "" then
		v4 = props.advertiserName
	else
		v4 = props.payerName
	end

	local text = v4 == ""
		and "You are seeing this ad based on non-personalized factors that may include device info, location, and age to serve you appropriate content. To change your Ad Preferences, visit the \"Privacy & Content Maturity\" page under account settings."
		or `You are seeing this ad based on non-personalized factors that may include device info, location, and age to serve you appropriate content. To change your Ad Preferences, visit the "Privacy & Content Maturity" page under account settings. This sponsorship was paid for by {v4}.`

	local createElement = React.createElement
	local root = Dialog.Root
	local v5 = {
		ref = ref,
		size = DialogSize.Small,
		disablePortal = false,
		hasBackdrop = true,
		onClose = 0
	}
	local onClose

	if not v2 then
		onClose = props.onClose
	end

	v5.onClose = onClose
	local v6 = {
		Title = React.createElement(Dialog.Title, { text = v.Title }),
		Content = 0
	}
	local createElement2 = React.createElement
	local content = Dialog.Content
	local createElement3 = React.createElement
	local v7 = {
		Body = React.createElement(Dialog.Text, { LayoutOrder = 1, Text = text }),
		LearnMore = 0
	}
	local learnMore

	if v3 then
		learnMore = React.createElement(View, {
			LayoutOrder = 2,
			tag = "col gap-medium size-full-0 auto-y"
		}, {
			Button = React.createElement(Button, {
				LayoutOrder = 1,
				text = v.LearnMore,
				icon = "arrow-up-right-from-square",
				variant = ButtonVariant.Utility,
				size = InputSize.Medium,
				onActivated = function()
					props.onLearnMore(props.learnMoreUrl)
				end
			}),
			LeaveWarning = React.createElement(Text, {
				LayoutOrder = 2,
				tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default",
				Text = "This may disconnect you from current experience and prevent you from rejoining the same server with your friends later."
			})
		})
	end

	v7.LearnMore = learnMore
	v6.Content = createElement2(content, nil, {
		Column = createElement3(View, { tag = "col gap-large size-full-0 auto-y" }, v7)
	})
	return createElement(root, v5, v6)
end

return WhyThisAdDialog
