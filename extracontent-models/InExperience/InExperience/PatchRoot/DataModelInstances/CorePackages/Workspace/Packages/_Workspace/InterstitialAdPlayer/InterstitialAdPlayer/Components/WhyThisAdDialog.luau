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

local defineFastFlag = game:DefineFastFlag("LuaAppInterstitialAdLocalizedCopy", false)
local v = not defineFastFlag
	and "You are seeing this ad based on non-personalized factors that may include device info, location, and age to serve you appropriate content. To change your Ad Preferences, visit the \"Privacy & Content Maturity\" page under account settings."
	or nil
local v2 = not defineFastFlag
	and "This may disconnect you from current experience and prevent you from rejoining the same server with your friends later."
	or nil

local function WhyThisAdDialog(props)
	local payerName

	if props.payerName == "" then
		payerName = props.advertiserName
	else
		payerName = props.payerName
	end

	local v3 = useLocalization(defineFastFlag and {
		Title = "CoreScripts.Ads.Label.WhyThisAd",
		LearnMore = "InGame.CommonUI.Badge.Popup.LearnMoreLink",
		Disclosure = "CoreScripts.Ads.Label.InterstitialAdDisclosure",
		PaidForBy = {
			"CoreScripts.Ads.Label.InterstitialAdPaidForBy",
			PayerName = payerName
		},
		LeaveWarning = "CoreScripts.Ads.Label.InterstitialLeaveWarning"
	} or {
		Title = "CoreScripts.Ads.Label.WhyThisAd",
		LearnMore = "InGame.CommonUI.Badge.Popup.LearnMoreLink"
	})

	local ref = useFocusRoot({
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
		isAutoFocusRoot = true
	})

	local v4 = Responsive.usePreferredInput() == Responsive.Input.Directional
	local v5 = props.learnMoreUrl ~= ""
	local text

	if defineFastFlag then
		if payerName == "" then
			text = v3.Disclosure
		else
			text = `{v3.Disclosure} {v3.PaidForBy}`
		end
	elseif payerName == "" then
		text = v
	else
		text = `{v} This sponsorship was paid for by {payerName}.`
	end

	local createElement = React.createElement
	local root = Dialog.Root
	local v6 = {
		ref = ref,
		size = DialogSize.Small,
		disablePortal = false,
		hasBackdrop = true,
		onClose = 0
	}
	local onClose

	if not v4 then
		onClose = props.onClose
	end

	v6.onClose = onClose
	local v7 = {
		Title = React.createElement(Dialog.Title, { text = v3.Title }),
		Content = 0
	}
	local createElement2 = React.createElement
	local content = Dialog.Content
	local createElement3 = React.createElement
	local v8 = {
		Body = React.createElement(Dialog.Text, { LayoutOrder = 1, Text = text }),
		LearnMore = 0
	}
	local learnMore

	if v5 then
		local createElement4 = React.createElement
		local v9 = {
			Button = React.createElement(Button, {
				LayoutOrder = 1,
				text = v3.LearnMore,
				icon = "arrow-up-right-from-square",
				variant = ButtonVariant.Utility,
				size = InputSize.Medium,
				onActivated = function()
					props.onLearnMore(props.learnMoreUrl)
				end
			}),
			LeaveWarning = 0
		}

		local createElement5 = React.createElement

		local text2 = if defineFastFlag then v3.LeaveWarning else v2
		v9.LeaveWarning = createElement5(Text, {
			LayoutOrder = 2,
			tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-default",
			Text = text2
		})
		learnMore = createElement4(View, {
			LayoutOrder = 2,
			tag = "col gap-medium size-full-0 auto-y"
		}, v9)
	end

	v8.LearnMore = learnMore
	v7.Content = createElement2(content, nil, {
		Column = createElement3(View, { tag = "col gap-large size-full-0 auto-y" }, v8)
	})
	return createElement(root, v6, v7)
end

return WhyThisAdDialog
