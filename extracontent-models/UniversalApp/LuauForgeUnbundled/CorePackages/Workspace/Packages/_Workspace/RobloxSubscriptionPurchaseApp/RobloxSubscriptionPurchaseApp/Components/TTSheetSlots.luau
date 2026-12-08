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
local FFlagClaimSheetNoPaymentRequiredPill = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Flags/FFlagClaimSheetNoPaymentRequiredPill")
local FIntClaimSheetCopyWaitSeconds = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Flags/FIntClaimSheetCopyWaitSeconds")
local FFlagTTOnboardingSheet = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/RobloxSubscriptionPurchaseApp/Flags/FFlagTTOnboardingSheet")
local fFlagOnboardingSheetLayout = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/SharedFlags").FFlagOnboardingSheetLayout
local fFlagOnboardingSheetCompactHero = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxSubscriptionPurchaseApp/SharedFlags").FFlagOnboardingSheetCompactHero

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
	local v7 = 0
	local v8

	if fFlagOnboardingSheetLayout then
		local v9 = useTokens()
		local v10 = v9.Padding.Medium

		if fFlagOnboardingSheetCompactHero then
			v7 = 180 * v9.Config.UI.Scale + v9.Padding.XLarge
			v10 = v9.Padding.XLarge
		end

		local udim = UDim.new(0, v10 - v9.Margin.Small)
		v8 = {
			top = UDim.new(0, v9.Padding.Medium - v9.Padding.Small - v9.Margin.Small),
			bottom = udim,
			left = udim,
			right = udim
		}
	end

	local v9 = SignalsReact.useSignalState(CampaignLocalizations.getCampaignLocalizations)
	local purchaseUIOptions = props.purchaseUIOptions
	local v10, v11, state, v12

	if FFlagClaimSheetWaitForCampaignStrings then
		local v13 = useCampaignStringsLoading(v9, getRequiredCampaignStrings(purchaseUIOptions), FIntClaimSheetCopyWaitSeconds)

		v10 = v13.isLoading
		v11 = v13.isMissing
		local setState
		state, setState = React.useState(false)
		local onButtonMounted = props.onButtonMounted
		v12 = React.useCallback(function(p2)
			setState(p2 ~= nil)
			onButtonMounted(p2)
		end, { onButtonMounted })
	else
		v10 = false
		v11 = false
		state = false
	end

	local v13 = if FFlagClaimSheetWaitForCampaignStrings then getCampaignCopy(v9, v10) else usePlaceholderLocalization(v5)

	local featureRobloxSubscriptionDisclosureTTClaimTerms = v9["Feature.RobloxSubscription.Disclosure.TTClaimTerms"]

	local featureRobloxSubscriptionLabelNoPaymentRequired = if FFlagClaimSheetNoPaymentRequiredPill then v9["Feature.RobloxSubscription.Label.NoPaymentRequired"] else nil

	local title = purchaseUIOptions.title or v13.title
	local description = purchaseUIOptions.description or v13.description

	local ctaText = purchaseUIOptions.ctaText or v13.ctaText
	local v14 = FFlagClaimSheetWaitForCampaignStrings and ctaText == ""

	if FFlagClaimSheetWaitForCampaignStrings then
		React.useEffect(function()
			if v11 and state then
				logRobloxSubscriptionUpsellCounter(RobloxSubscriptionUpsellTelemetry.RobloxSubscriptionTTSheetCopyMissingCounter)

				if v14 then
					transitionToError(ErrorReason.GenericError, "useTTSheetSlots")
				end
			end
		end, { v11, state, v14 })
	end

	local children = {}

	for k, v15 in v6 do
		if not FFlagClaimSheetWaitForCampaignStrings or v13[v15.stringName] ~= "" then
			children[`Benefit{k}`] = React.createElement(FeatureRow, {
				layoutOrder = k,
				iconName = v15.iconName,
				text = v13[v15.stringName]
			})
		end
	end

	local pictogramsgift = FoundationCloudAssets.Assets["pictograms/gift"]
	local pictogramsplus = FoundationCloudAssets.Assets["pictograms/plus"]

	local createElement = React.createElement

	local createElement2 = React.createElement

	if not FFlagClaimSheetWaitForCampaignStrings then
		v12 = props.onButtonMounted
	end

	local v17 = {
		Claim = createElement2(button, {
			LayoutOrder = 1,
			ref = v12,
			text = ctaText,
			onActivated = props.onActivated,
			isLoading = props.isLoading or FFlagClaimSheetWaitForCampaignStrings and v10,
			isDisabled = FFlagClaimSheetWaitForCampaignStrings and v14 and not v10 and true or nil,
			fillBehavior = fillBehavior.Fill,
			variant = buttonVariant.Emphasis,
			testId = "BlackbirdSheet--tt-claim"
		}),
		LegalDisclosure = 0
	}

	local v20 = if featureRobloxSubscriptionDisclosureTTClaimTerms and featureRobloxSubscriptionDisclosureTTClaimTerms ~= "" and not (FFlagClaimSheetWaitForCampaignStrings and v14) then React.createElement(module7, {
		layoutOrder = 2,
		ctaText = ctaText,
		textTemplate = featureRobloxSubscriptionDisclosureTTClaimTerms
	}) else nil
	v17.LegalDisclosure = v20
	local v21 = createElement(view, {
		LayoutOrder = 1,
		tag = {
			["row wrap align-x-center gap-small size-full-0 auto-xy"] = fFlagOnboardingSheetLayout and not fFlagOnboardingSheetCompactHero,
			["row wrap align-x-center gap-medium size-full-0 auto-xy"] = not fFlagOnboardingSheetLayout or fFlagOnboardingSheetCompactHero
		}
	}, v17)

	local v22 = if not fFlagOnboardingSheetLayout then React.createElement(sheet.Header, {
		hasCloseAffordance = true
	}) else nil
	local v23

	if fFlagOnboardingSheetLayout then
		local createElement3 = React.createElement
		local fullBleed = sheet.FullBleed

		local v25 = if fFlagOnboardingSheetCompactHero then UDim.new(0, v7) else nil
		v23 = createElement3(fullBleed, {
			media = "",
			height = v25,
			aspectRatio = not fFlagOnboardingSheetCompactHero and 16 / 9 or nil
		}, {
			Hero = React.createElement(view, {
				tag = {
					["row align-x-center align-y-bottom size-full radius-top-large bg-shift-100"] = fFlagOnboardingSheetCompactHero,
					["row align-x-center align-y-center size-full radius-top-large bg-shift-100"] = not fFlagOnboardingSheetCompactHero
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

	local v29 = {
		layoutOrder = 1,
		pictogram = pictogramsgift,
		accentPictogram = pictogramsplus,
		title = title,
		subtitle = description,
		omitsMissingTitle = FFlagClaimSheetWaitForCampaignStrings and true or nil,
		widensTitleGap = fFlagOnboardingSheetLayout and fFlagOnboardingSheetCompactHero and true or nil,
		badgeText = nil
	}

	if v10 or featureRobloxSubscriptionLabelNoPaymentRequired == "" then
		featureRobloxSubscriptionLabelNoPaymentRequired = nil
	end

	v29.badgeText = featureRobloxSubscriptionLabelNoPaymentRequired
	local children3 = {
		Hero = createElement5(PlusHeroContent, v29),
		CopyLoading = 0,
		Benefits = 0
	}

	local v30 = if FFlagClaimSheetWaitForCampaignStrings and v10 then React.createElement(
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
	children3.CopyLoading = v30

	children3.Benefits = React.createElement(view, {
		LayoutOrder = 2,
		tag = {
			["col align-x-left gap-xsmall size-full-0 auto-y"] = fFlagOnboardingSheetLayout and not fFlagOnboardingSheetCompactHero,
			["col align-x-left gap-small size-full-0 auto-y"] = not fFlagOnboardingSheetLayout or fFlagOnboardingSheetCompactHero
		}
	}, children)
	local children2 = {
		Header = v22,
		FullBleed = v23,
		Content = createElement3(content, {
			isContentFullBleed = fFlagOnboardingSheetLayout and true or nil
		}, {
			Body = createElement4(view, {
				tag = {
					["col gap-medium size-full-0 auto-y padding-x-xlarge"] = fFlagOnboardingSheetLayout and fFlagOnboardingSheetCompactHero,
					["col gap-medium size-full-0 auto-y padding-x-medium"] = fFlagOnboardingSheetLayout and not fFlagOnboardingSheetCompactHero,
					["col gap-large size-full-0 auto-y"] = not fFlagOnboardingSheetLayout
				}
			}, children3)
		}),
		Actions = 0
	}

	local createElement6 = React.createElement
	local actions = sheet.Actions

	if fFlagOnboardingSheetLayout then
		v21 = React.createElement(view, {
			LayoutOrder = 1,
			tag = "size-full-0 auto-y",
			padding = v8
		}, {
			ActionsContainer = v21
		})
	end

	children2.Actions = createElement6(actions, nil, { ActionsContainer = v21 })
	return children2
end

return useTTSheetSlots
