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
local FIntClaimSheetCopyWaitSeconds = require(RobloxSubscriptionPurchaseApp.Flags.FIntClaimSheetCopyWaitSeconds)
local FFlagTTOnboardingSheet = require(RobloxSubscriptionPurchaseApp.Flags.FFlagTTOnboardingSheet)
local SharedFlags = require(parent.SharedFlags)
local FFlagOnboardingSheetLayout = SharedFlags.FFlagOnboardingSheetLayout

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
	local padding

	if FFlagOnboardingSheetLayout then
		local v3 = useTokens()
		local udim = UDim.new(0, v3.Padding.Medium - v3.Margin.Small)
		padding = {
			top = UDim.new(0, v3.Padding.Medium - v3.Padding.Small - v3.Margin.Small),
			bottom = udim,
			left = udim,
			right = udim
		}
	end

	local v3 = SignalsReact.useSignalState(CampaignLocalizations.getCampaignLocalizations)
	local purchaseUIOptions = props.purchaseUIOptions
	local v4, v5, state, ref

	if FFlagClaimSheetWaitForCampaignStrings then
		local v6 = useCampaignStringsLoading(
			v3,
			getRequiredCampaignStrings(purchaseUIOptions),
			FIntClaimSheetCopyWaitSeconds
		)

		v4 = v6.isLoading
		v5 = v6.isMissing
		local setState
		state, setState = React.useState(false)
		local onButtonMounted = props.onButtonMounted
		ref = React.useCallback(function(p)
			setState(p ~= nil)
			onButtonMounted(p)
		end, { onButtonMounted })
	else
		v4 = false
		v5 = false
		state = false
	end

	local v6

	if FFlagClaimSheetWaitForCampaignStrings then
		v6 = getCampaignCopy(v3, v4)
	else
		v6 = usePlaceholderLocalization(v)
	end

	local featureRobloxSubscriptionDisclosureTTClaimTerms = v3["Feature.RobloxSubscription.Disclosure.TTClaimTerms"]
	local title = purchaseUIOptions.title or v6.title
	local description = purchaseUIOptions.description or v6.description

	local ctaText = purchaseUIOptions.ctaText or v6.ctaText
	local v7 = FFlagClaimSheetWaitForCampaignStrings and ctaText == ""

	if FFlagClaimSheetWaitForCampaignStrings then
		React.useEffect(function()
			if v5 and state then
				logRobloxSubscriptionUpsellCounter(RobloxSubscriptionUpsellTelemetry.RobloxSubscriptionTTSheetCopyMissingCounter)

				if v7 then
					transitionToError(ErrorReason.GenericError, "useTTSheetSlots")
				end
			end
		end, { v5, state, v7 })
	end

	local children = {}

	for k, v8 in v2 do
		if not FFlagClaimSheetWaitForCampaignStrings or v6[v8.stringName] ~= "" then
			children[`Benefit{k}`] = React.createElement(FeatureRow, {
				layoutOrder = k,
				iconName = v8.iconName,
				text = v6[v8.stringName]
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

	local v8 = {
		Claim = createElement2(Button, {
			LayoutOrder = 1,
			ref = ref,
			text = ctaText,
			onActivated = props.onActivated,
			isLoading = props.isLoading or FFlagClaimSheetWaitForCampaignStrings and v4,
			isDisabled = FFlagClaimSheetWaitForCampaignStrings and v7 and not v4 and true or nil,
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
		and not (FFlagClaimSheetWaitForCampaignStrings and v7)
	then
		legalDisclosure = React.createElement(LegalDisclosure, {
			layoutOrder = 2,
			ctaText = ctaText,
			textTemplate = featureRobloxSubscriptionDisclosureTTClaimTerms
		})
	end

	v8.LegalDisclosure = legalDisclosure
	local actionsContainer = createElement(View, {
		LayoutOrder = 1,
		tag = {
			["row wrap align-x-center gap-small size-full-0 auto-xy"] = FFlagOnboardingSheetLayout,
			["row wrap align-x-center gap-medium size-full-0 auto-xy"] = not FFlagOnboardingSheetLayout
		}
	}, v8)
	local header

	if not FFlagOnboardingSheetLayout then
		header = React.createElement(Sheet.Header, { hasCloseAffordance = true })
	end

	local fullBleed

	if FFlagOnboardingSheetLayout then
		fullBleed = React.createElement(Sheet.FullBleed, {
			media = "",
			aspectRatio = 16 / 9
		}, {
			Hero = React.createElement(
				View,
				{
					tag = "row align-x-center align-y-center size-full radius-top-large bg-shift-100",
					testId = "BlackbirdSheet--tt-hero"
				},
				{
					Pictogram = React.createElement(PlusHeroContent, {
						layoutOrder = 1,
						pictogram = pictogramsgift,
						accentPictogram = pictogramsplus,
						twoCardPictogramSize = Vector2.new(320, 180)
					})
				}
			)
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

	local children3 = {
		Hero = createElement5(PlusHeroContent, {
			layoutOrder = 1,
			pictogram = pictogramsgift,
			accentPictogram = pictogramsplus,
			title = title,
			subtitle = description,
			omitsMissingTitle = FFlagClaimSheetWaitForCampaignStrings and true or nil
		}),
		CopyLoading = 0,
		Benefits = 0
	}
	local copyLoading

	if FFlagClaimSheetWaitForCampaignStrings and v4 then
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
			["col align-x-left gap-xsmall size-full-0 auto-y"] = FFlagOnboardingSheetLayout,
			["col align-x-left gap-small size-full-0 auto-y"] = not FFlagOnboardingSheetLayout
		}
	}, children)
	local children2 = {
		Header = header,
		FullBleed = fullBleed,
		Content = createElement3(content, {
			isContentFullBleed = FFlagOnboardingSheetLayout and true or nil
		}, {
			Body = createElement4(View, {
				tag = {
					["col gap-medium size-full-0 auto-y padding-x-medium"] = FFlagOnboardingSheetLayout,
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
