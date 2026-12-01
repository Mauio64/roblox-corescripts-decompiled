local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/React")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/SignalsReact")
local FoundationCloudAssets = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/FoundationCloudAssets")
local view = Foundation.View
local sheet = Foundation.Sheet
local button = Foundation.Button
local loading = Foundation.Loading
local iconName = Foundation.Enums.IconName
local iconSize = Foundation.Enums.IconSize
local fillBehavior = Foundation.Enums.FillBehavior
local buttonVariant = Foundation.Enums.ButtonVariant
local useTokens = Foundation.Hooks.useTokens
require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/types")
local FeatureRow = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Components/FeatureRow")
local PlusHeroContent = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Components/PlusHeroContent")
local module7 = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Components/LegalDisclosure")
local usePlaceholderLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Hooks/usePlaceholderLocalization")
local useCampaignStringsLoading = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Hooks/useCampaignStringsLoading")
local CampaignLocalizations = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Store/CampaignLocalizations")
local transitionToError = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Actions/transitionToError")
local ErrorReason = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Enums/ErrorReason")
local logRobloxSubscriptionUpsellCounter = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Utils/logRobloxSubscriptionUpsellCounter")
local RobloxSubscriptionUpsellTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Events/RobloxSubscriptionUpsellTelemetry")
local FFlagClaimSheetWaitForCampaignStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Flags/FFlagClaimSheetWaitForCampaignStrings")
local FIntClaimSheetCopyWaitSeconds = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Flags/FIntClaimSheetCopyWaitSeconds")
local FFlagTTOnboardingSheet = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Flags/FFlagTTOnboardingSheet")
local fFlagOnboardingSheetLayout = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/SharedFlags").FFlagOnboardingSheetLayout

if FFlagTTOnboardingSheet then
	FoundationCloudAssets.preloadAsset("pictograms/gift")
	FoundationCloudAssets.preloadAsset("pictograms/plus")
end

local v5 = {
	title = "Feature.RobloxSubscription.Heading.TTGrant",
	description = "Feature.RobloxSubscription.Description.TTGrant",
	ctaText = "Feature.RobloxSubscription.Action.TTClaim",
	benefitCustomize = "Feature.RobloxSubscription.Label.TTBenefitCustomize",
	benefitDiscount = "Feature.RobloxSubscription.Label.TTBenefitDiscount",
	benefitPrivateServer = "Feature.RobloxSubscription.Label.TTBenefitPrivateServer",
	benefitRobux = "Feature.RobloxSubscription.Label.TTBenefitRobux"
}

local function getCampaignCopy(p2, p3)
	local campaignCopy = {}

	for k, v6 in v5 do
		local v7 = p2[v6]
		campaignCopy[k] = (p3 or type(v7) ~= "string") and "" or v7
	end

	return campaignCopy
end

local function getRequiredCampaignStrings(purchaseUIOptions)
	local v6 = {
		title = purchaseUIOptions.title,
		description = purchaseUIOptions.description,
		ctaText = purchaseUIOptions.ctaText
	}

	local requiredCampaignStrings = {}

	for k, v7 in v5 do
		if v6[k] == nil then
			requiredCampaignStrings[k] = v7
		end
	end

	return requiredCampaignStrings
end

local v6 = {
	{ iconName = iconName.PaintBrush, stringName = "benefitCustomize" },
	{ iconName = iconName.Tag, stringName = "benefitDiscount" },
	{ iconName = iconName.Controller, stringName = "benefitPrivateServer" },
	{ iconName = iconName.Robux, stringName = "benefitRobux" }
}

local function useTTSheetSlots(props)
	local v7

	if fFlagOnboardingSheetLayout then
		local v8 = useTokens()
		local udim = UDim.new(0, v8.Padding.Medium - v8.Margin.Small)
		v7 = {
			top = UDim.new(0, v8.Padding.Medium - v8.Padding.Small - v8.Margin.Small),
			bottom = udim,
			left = udim,
			right = udim
		}
	end

	local v8 = SignalsReact.useSignalState(CampaignLocalizations.getCampaignLocalizations)
	local purchaseUIOptions = props.purchaseUIOptions
	local v9, v10, state, v11

	if FFlagClaimSheetWaitForCampaignStrings then
		local v12 = useCampaignStringsLoading(v8, getRequiredCampaignStrings(purchaseUIOptions), FIntClaimSheetCopyWaitSeconds)

		v9 = v12.isLoading
		v10 = v12.isMissing
		local setState
		state, setState = React.useState(false)
		local onButtonMounted = props.onButtonMounted
		v11 = React.useCallback(function(p2)
			setState(p2 ~= nil)
			onButtonMounted(p2)
		end, { onButtonMounted })
	else
		v9 = false
		v10 = false
		state = false
	end

	local v12 = if FFlagClaimSheetWaitForCampaignStrings then getCampaignCopy(v8, v9) else usePlaceholderLocalization(v5)

	local featureRobloxSubscriptionDisclosureTTClaimTerms = v8["Feature.RobloxSubscription.Disclosure.TTClaimTerms"]
	local title = purchaseUIOptions.title or v12.title
	local description = purchaseUIOptions.description or v12.description

	local ctaText = purchaseUIOptions.ctaText or v12.ctaText
	local v13 = FFlagClaimSheetWaitForCampaignStrings and ctaText == ""

	if FFlagClaimSheetWaitForCampaignStrings then
		React.useEffect(function()
			if v10 and state then
				logRobloxSubscriptionUpsellCounter(RobloxSubscriptionUpsellTelemetry.RobloxSubscriptionTTSheetCopyMissingCounter)

				if v13 then
					transitionToError(ErrorReason.GenericError, "useTTSheetSlots")
				end
			end
		end, { v10, state, v13 })
	end

	local children = {}

	for k, v14 in v6 do
		if not FFlagClaimSheetWaitForCampaignStrings or v12[v14.stringName] ~= "" then
			children[`Benefit{k}`] = React.createElement(FeatureRow, {
				layoutOrder = k,
				iconName = v14.iconName,
				text = v12[v14.stringName]
			})
		end
	end

	local pictogramsgift = FoundationCloudAssets.Assets["pictograms/gift"]
	local pictogramsplus = FoundationCloudAssets.Assets["pictograms/plus"]

	local createElement = React.createElement

	local createElement2 = React.createElement

	if not FFlagClaimSheetWaitForCampaignStrings then
		v11 = props.onButtonMounted
	end

	local v16 = {
		Claim = createElement2(button, {
			LayoutOrder = 1,
			ref = v11,
			text = ctaText,
			onActivated = props.onActivated,
			isLoading = props.isLoading or FFlagClaimSheetWaitForCampaignStrings and v9,
			isDisabled = FFlagClaimSheetWaitForCampaignStrings and v13 and not v9 and true or nil,
			fillBehavior = fillBehavior.Fill,
			variant = buttonVariant.Emphasis,
			testId = "BlackbirdSheet--tt-claim"
		}),
		LegalDisclosure = 0
	}

	local v19 = if featureRobloxSubscriptionDisclosureTTClaimTerms and featureRobloxSubscriptionDisclosureTTClaimTerms ~= "" and not (FFlagClaimSheetWaitForCampaignStrings and v13) then React.createElement(module7, {
		layoutOrder = 2,
		ctaText = ctaText,
		textTemplate = featureRobloxSubscriptionDisclosureTTClaimTerms
	}) else nil
	v16.LegalDisclosure = v19
	local v20 = createElement(view, {
		LayoutOrder = 1,
		tag = {
			["row wrap align-x-center gap-small size-full-0 auto-xy"] = fFlagOnboardingSheetLayout,
			["row wrap align-x-center gap-medium size-full-0 auto-xy"] = not fFlagOnboardingSheetLayout
		}
	}, v16)

	local v21 = if not fFlagOnboardingSheetLayout then React.createElement(sheet.Header, {
		hasCloseAffordance = true
	}) else nil

	local v22 = if fFlagOnboardingSheetLayout then React.createElement(sheet.FullBleed, {
		media = "",
		aspectRatio = 16 / 9
	}, {
		Hero = React.createElement(
			view,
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
	}) else nil

	local createElement3 = React.createElement
	local content = sheet.Content

	local createElement4 = React.createElement

	local createElement5 = React.createElement

	if fFlagOnboardingSheetLayout then
		pictogramsgift = nil
	end

	if fFlagOnboardingSheetLayout then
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

	local v29 = if FFlagClaimSheetWaitForCampaignStrings and v9 then React.createElement(
		view,
		{
			LayoutOrder = 2,
			tag = "align-x-center size-full-0 auto-y",
			testId = "BlackbirdSheet--tt-copy-loading"
		},
		{
			Spinner = React.createElement(loading, { size = iconSize.Large })
		}
	) else nil
	children3.CopyLoading = v29

	children3.Benefits = React.createElement(view, {
		LayoutOrder = 2,
		tag = {
			["col align-x-left gap-xsmall size-full-0 auto-y"] = fFlagOnboardingSheetLayout,
			["col align-x-left gap-small size-full-0 auto-y"] = not fFlagOnboardingSheetLayout
		}
	}, children)
	local children2 = {
		Header = v21,
		FullBleed = v22,
		Content = createElement3(content, {
			isContentFullBleed = fFlagOnboardingSheetLayout and true or nil
		}, {
			Body = createElement4(view, {
				tag = {
					["col gap-medium size-full-0 auto-y padding-x-medium"] = fFlagOnboardingSheetLayout,
					["col gap-large size-full-0 auto-y"] = not fFlagOnboardingSheetLayout
				}
			}, children3)
		}),
		Actions = 0
	}

	local createElement6 = React.createElement
	local actions = sheet.Actions

	if fFlagOnboardingSheetLayout then
		v20 = React.createElement(view, {
			LayoutOrder = 1,
			tag = "size-full-0 auto-y",
			padding = v7
		}, {
			ActionsContainer = v20
		})
	end

	children2.Actions = createElement6(actions, nil, { ActionsContainer = v20 })
	return children2
end

return useTTSheetSlots
