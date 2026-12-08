local RobloxSubscriptionPurchaseApp = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")
local parent = RobloxSubscriptionPurchaseApp.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)
local FoundationCloudAssets = require(parent.FoundationCloudAssets)
local View = Foundation.View
local Sheet = Foundation.Sheet
local Button = Foundation.Button
local Loading = Foundation.Loading
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local FillBehavior = Foundation.Enums.FillBehavior
local ButtonVariant = Foundation.Enums.ButtonVariant
local useTokens = Foundation.Hooks.useTokens
require(RobloxSubscriptionPurchaseApp.types)
local FeatureRow = require(script.Parent.FeatureRow)
local PlusHeroContent = require(script.Parent.PlusHeroContent)
local LegalDisclosure = require(script.Parent.LegalDisclosure)
local usePlaceholderLocalization = require(RobloxSubscriptionPurchaseApp.Hooks.usePlaceholderLocalization)
local useCampaignStringsLoading = require(RobloxSubscriptionPurchaseApp.Hooks.useCampaignStringsLoading)
local CampaignLocalizations = require(RobloxSubscriptionPurchaseApp.Store.CampaignLocalizations)
local transitionToError = require(RobloxSubscriptionPurchaseApp.Actions.transitionToError)
local ErrorReason = require(RobloxSubscriptionPurchaseApp.Enums.ErrorReason)
local logRobloxSubscriptionUpsellCounter = require(RobloxSubscriptionPurchaseApp.Utils.logRobloxSubscriptionUpsellCounter)
local RobloxSubscriptionUpsellTelemetry = require(RobloxSubscriptionPurchaseApp.Events.RobloxSubscriptionUpsellTelemetry)
local FFlagClaimSheetWaitForCampaignStrings = require(RobloxSubscriptionPurchaseApp.Flags.FFlagClaimSheetWaitForCampaignStrings)
local FFlagClaimSheetNoPaymentRequiredPill = require(RobloxSubscriptionPurchaseApp.Flags.FFlagClaimSheetNoPaymentRequiredPill)
local FIntClaimSheetCopyWaitSeconds = require(RobloxSubscriptionPurchaseApp.Flags.FIntClaimSheetCopyWaitSeconds)
local FFlagTTOnboardingSheet = require(RobloxSubscriptionPurchaseApp.Flags.FFlagTTOnboardingSheet)
local SharedFlags = require(parent.SharedFlags)
local FFlagOnboardingSheetLayout = SharedFlags.FFlagOnboardingSheetLayout
local SharedFlags2 = require(parent.SharedFlags)
local FFlagOnboardingSheetCompactHero = SharedFlags2.FFlagOnboardingSheetCompactHero

if FFlagTTOnboardingSheet then
	FoundationCloudAssets.preloadAsset("pictograms/gift")
	FoundationCloudAssets.preloadAsset("pictograms/plus")
end

local v = {
	title = "Feature.RobloxSubscription.Heading.TTGrant",
	description = "Feature.RobloxSubscription.Description.TTGrant",
	ctaText = "Feature.RobloxSubscription.Action.TTClaim",
	benefitCustomize = "Feature.RobloxSubscription.Label.TTBenefitCustomize",
	benefitDiscount = "Feature.RobloxSubscription.Label.TTBenefitDiscount",
	benefitPrivateServer = "Feature.RobloxSubscription.Label.TTBenefitPrivateServer",
	benefitRobux = "Feature.RobloxSubscription.Label.TTBenefitRobux"
}

local function getCampaignCopy(p, flag: boolean)
	local campaignCopy = {}

	for k, v2 in v do
		local v3 = p[v2]
		campaignCopy[k] = (flag or type(v3) ~= "string") and "" or v3
	end

	return campaignCopy
end

local function getRequiredCampaignStrings(purchaseUIOptions)
	local v2 = {
		title = purchaseUIOptions.title,
		description = purchaseUIOptions.description,
		ctaText = purchaseUIOptions.ctaText
	}

	local requiredCampaignStrings = {}

	for k, v3 in v do
		if v2[k] == nil then
			requiredCampaignStrings[k] = v3
		end
	end

	return requiredCampaignStrings
end

local v2 = {
	{ iconName = IconName.PaintBrush, stringName = "benefitCustomize" },
	{ iconName = IconName.Tag, stringName = "benefitDiscount" },
	{ iconName = IconName.Controller, stringName = "benefitPrivateServer" },
	{ iconName = IconName.Robux, stringName = "benefitRobux" }
}

local function useTTSheetSlots(props)
	local v3 = 0
	local padding

	if FFlagOnboardingSheetLayout then
		local v4 = useTokens()
		local v5 = v4.Padding.Medium

		if FFlagOnboardingSheetCompactHero then
			v3 = 180 * v4.Config.UI.Scale + v4.Padding.XLarge
			v5 = v4.Padding.XLarge
		end

		local udim = UDim.new(0, v5 - v4.Margin.Small)
		padding = {
			top = UDim.new(0, v4.Padding.Medium - v4.Padding.Small - v4.Margin.Small),
			bottom = udim,
			left = udim,
			right = udim
		}
	end

	local v4 = SignalsReact.useSignalState(CampaignLocalizations.getCampaignLocalizations)
	local purchaseUIOptions = props.purchaseUIOptions
	local v5, v6, state, ref

	if FFlagClaimSheetWaitForCampaignStrings then
		local v7 = useCampaignStringsLoading(
			v4,
			getRequiredCampaignStrings(purchaseUIOptions),
			FIntClaimSheetCopyWaitSeconds
		)

		v5 = v7.isLoading
		v6 = v7.isMissing
		local setState
		state, setState = React.useState(false)
		local onButtonMounted = props.onButtonMounted
		ref = React.useCallback(function(p)
			setState(p ~= nil)
			onButtonMounted(p)
		end, { onButtonMounted })
	else
		v5 = false
		v6 = false
		state = false
	end

	local v7

	if FFlagClaimSheetWaitForCampaignStrings then
		v7 = getCampaignCopy(v4, v5)
	else
		v7 = usePlaceholderLocalization(v)
	end

	local featureRobloxSubscriptionDisclosureTTClaimTerms = v4["Feature.RobloxSubscription.Disclosure.TTClaimTerms"]
	local featureRobloxSubscriptionLabelNoPaymentRequired

	if FFlagClaimSheetNoPaymentRequiredPill then
		featureRobloxSubscriptionLabelNoPaymentRequired = v4["Feature.RobloxSubscription.Label.NoPaymentRequired"]
	end

	local title = purchaseUIOptions.title or v7.title
	local description = purchaseUIOptions.description or v7.description

	local ctaText = purchaseUIOptions.ctaText or v7.ctaText
	local v8 = FFlagClaimSheetWaitForCampaignStrings and ctaText == ""

	if FFlagClaimSheetWaitForCampaignStrings then
		React.useEffect(function()
			if v6 and state then
				logRobloxSubscriptionUpsellCounter(RobloxSubscriptionUpsellTelemetry.RobloxSubscriptionTTSheetCopyMissingCounter)

				if v8 then
					transitionToError(ErrorReason.GenericError, "useTTSheetSlots")
				end
			end
		end, { v6, state, v8 })
	end

	local children = {}

	for k, v9 in v2 do
		if not FFlagClaimSheetWaitForCampaignStrings or v7[v9.stringName] ~= "" then
			children[`Benefit{k}`] = React.createElement(FeatureRow, {
				layoutOrder = k,
				iconName = v9.iconName,
				text = v7[v9.stringName]
			})
		end
	end

	local pictogramsgift = FoundationCloudAssets.Assets["pictograms/gift"]
	local pictogramsplus = FoundationCloudAssets.Assets["pictograms/plus"]

	local createElement = React.createElement

	local createElement2 = React.createElement

	if not FFlagClaimSheetWaitForCampaignStrings then
		ref = props.onButtonMounted
	end

	local v9 = {
		Claim = createElement2(Button, {
			LayoutOrder = 1,
			ref = ref,
			text = ctaText,
			onActivated = props.onActivated,
			isLoading = props.isLoading or FFlagClaimSheetWaitForCampaignStrings and v5,
			isDisabled = FFlagClaimSheetWaitForCampaignStrings and v8 and not v5 and true or nil,
			fillBehavior = FillBehavior.Fill,
			variant = ButtonVariant.Emphasis,
			testId = "BlackbirdSheet--tt-claim"
		}),
		LegalDisclosure = 0
	}
	local legalDisclosure

	if
		featureRobloxSubscriptionDisclosureTTClaimTerms
		and featureRobloxSubscriptionDisclosureTTClaimTerms ~= ""
		and not (FFlagClaimSheetWaitForCampaignStrings and v8)
	then
		legalDisclosure = React.createElement(LegalDisclosure, {
			layoutOrder = 2,
			ctaText = ctaText,
			textTemplate = featureRobloxSubscriptionDisclosureTTClaimTerms
		})
	end

	v9.LegalDisclosure = legalDisclosure
	local actionsContainer = createElement(View, {
		LayoutOrder = 1,
		tag = {
			["row wrap align-x-center gap-small size-full-0 auto-xy"] = FFlagOnboardingSheetLayout and not FFlagOnboardingSheetCompactHero,
			["row wrap align-x-center gap-medium size-full-0 auto-xy"] = not FFlagOnboardingSheetLayout or FFlagOnboardingSheetCompactHero
		}
	}, v9)
	local header

	if not FFlagOnboardingSheetLayout then
		header = React.createElement(Sheet.Header, { hasCloseAffordance = true })
	end

	local fullBleed2

	if FFlagOnboardingSheetLayout then
		local createElement3 = React.createElement
		local fullBleed = Sheet.FullBleed
		local height

		if FFlagOnboardingSheetCompactHero then
			height = UDim.new(0, v3)
		end

		fullBleed2 = createElement3(fullBleed, {
			media = "",
			height = height,
			aspectRatio = not FFlagOnboardingSheetCompactHero and 16 / 9 or nil
		}, {
			Hero = React.createElement(View, {
				tag = {
					["row align-x-center align-y-bottom size-full radius-top-large bg-shift-100"] = FFlagOnboardingSheetCompactHero,
					["row align-x-center align-y-center size-full radius-top-large bg-shift-100"] = not FFlagOnboardingSheetCompactHero
				},
				testId = "BlackbirdSheet--tt-hero"
			}, {
				Pictogram = React.createElement(PlusHeroContent, {
					layoutOrder = 1,
					pictogram = pictogramsgift,
					accentPictogram = pictogramsplus,
					twoCardPictogramSize = Vector2.new(320, 180)
				})
			})
		})
	end

	local createElement3 = React.createElement
	local content = Sheet.Content

	local createElement4 = React.createElement

	local createElement5 = React.createElement

	if FFlagOnboardingSheetLayout then
		pictogramsgift = nil
	end

	if FFlagOnboardingSheetLayout then
		pictogramsplus = nil
	end

	if FFlagClaimSheetWaitForCampaignStrings and title == "" then
		title = nil
	end

	if FFlagClaimSheetWaitForCampaignStrings and description == "" then
		description = nil
	end

	local v10 = {
		layoutOrder = 1,
		pictogram = pictogramsgift,
		accentPictogram = pictogramsplus,
		title = title,
		subtitle = description,
		omitsMissingTitle = FFlagClaimSheetWaitForCampaignStrings and true or nil,
		widensTitleGap = FFlagOnboardingSheetLayout and FFlagOnboardingSheetCompactHero and true or nil,
		badgeText = nil
	}

	if v5 or featureRobloxSubscriptionLabelNoPaymentRequired == "" then
		featureRobloxSubscriptionLabelNoPaymentRequired = nil
	end

	v10.badgeText = featureRobloxSubscriptionLabelNoPaymentRequired
	local children3 = {
		Hero = createElement5(PlusHeroContent, v10),
		CopyLoading = 0,
		Benefits = 0
	}
	local copyLoading

	if FFlagClaimSheetWaitForCampaignStrings and v5 then
		copyLoading = React.createElement(
			View,
			{
				LayoutOrder = 2,
				tag = "align-x-center size-full-0 auto-y",
				testId = "BlackbirdSheet--tt-copy-loading"
			},
			{
				Spinner = React.createElement(Loading, { size = IconSize.Large })
			}
		)
	end

	children3.CopyLoading = copyLoading

	children3.Benefits = React.createElement(View, {
		LayoutOrder = 2,
		tag = {
			["col align-x-left gap-xsmall size-full-0 auto-y"] = FFlagOnboardingSheetLayout and not FFlagOnboardingSheetCompactHero,
			["col align-x-left gap-small size-full-0 auto-y"] = not FFlagOnboardingSheetLayout or FFlagOnboardingSheetCompactHero
		}
	}, children)
	local children2 = {
		Header = header,
		FullBleed = fullBleed2,
		Content = createElement3(content, {
			isContentFullBleed = FFlagOnboardingSheetLayout and true or nil
		}, {
			Body = createElement4(View, {
				tag = {
					["col gap-medium size-full-0 auto-y padding-x-xlarge"] = FFlagOnboardingSheetLayout and FFlagOnboardingSheetCompactHero,
					["col gap-medium size-full-0 auto-y padding-x-medium"] = FFlagOnboardingSheetLayout and not FFlagOnboardingSheetCompactHero,
					["col gap-large size-full-0 auto-y"] = not FFlagOnboardingSheetLayout
				}
			}, children3)
		}),
		Actions = 0
	}

	local createElement6 = React.createElement
	local actions = Sheet.Actions

	if FFlagOnboardingSheetLayout then
		actionsContainer = React.createElement(
			View,
			{ LayoutOrder = 1, tag = "size-full-0 auto-y", padding = padding },
			{ ActionsContainer = actionsContainer }
		)
	end

	children2.Actions = createElement6(actions, nil, { ActionsContainer = actionsContainer })
	return children2
end

return useTTSheetSlots
