local TrustedContacts = script:FindFirstAncestor("TrustedContacts")
local parent = TrustedContacts.Parent

local React = require(parent.React)

local NotificationModalsManager = require(parent.NotificationModalsManager)

local ExternalContentSharingProtocol = require(parent.ExternalContentSharingProtocol)
local default = ExternalContentSharingProtocol.ExternalContentSharingProtocol.default
local AmpUpsell = require(parent.AmpUpsell)
local OpenAmpWizardContainer = AmpUpsell.OpenAmpWizardContainer
local InExpAmpWizardController = AmpUpsell.InExpAmpWizardController
local GetFFlagEnableAmpWizardVPCNavigationFix = AmpUpsell.GetFFlagEnableAmpWizardVPCNavigationFix
local NavigationRodux = require(parent.NavigationRodux)
local NavigateBack = NavigationRodux.Thunks.NavigateBack
local RoactUtils = require(parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local WebViewUtils = require(parent.WebViewUtils)
local useOpenWebView = WebViewUtils.useOpenWebView
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local SharedFlags = require(parent.SharedFlags)
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local navigationCommands

if FFlagSignalsNavP3Dispatch then
	local RobloxAppNavigation = require(parent.RobloxAppNavigation)
	navigationCommands = RobloxAppNavigation.NavigationCommands
else
	navigationCommands = nil
end

local SocialUpsell = require(parent.SocialUpsell)
local useSocialUpsellOverlayController = SocialUpsell.Hooks.useSocialUpsellOverlayController
local SocialUpsellType = SocialUpsell.Enums.SocialUpsellType
local UpsellEntrySurfaceType = SocialUpsell.Analytics.Enum.UpsellEntrySurfaceType
local UpsellComponent = SocialUpsell.Analytics.Enum.UpsellComponent

local defineFastFlag = game:DefineFastFlag("TCOpenAmpInGame", false)

local FFlagEnableTrustedFriendsWizardVPCPrologue = require(TrustedContacts.Flags.FFlagEnableTrustedFriendsWizardVPCPrologue)
local FFlagLuaAppTrustedContactsVpcUseUfo = require(TrustedContacts.Flags.FFlagLuaAppTrustedContactsVpcUseUfo)

require(TrustedContacts.Common.Types)

local v = { Cancel = true, Back = true, Close = true, Acknowledge = true }
local v2 = { Error = true, RateLimited = true, Failure = true }

local function useOpenVpc(callback)
	local v3 = AmpUpsell.useVpcLauncher()
	local somethingIsWrong = useLocalization({
		somethingIsWrong = "Feature.Toast.NetworkingError.SomethingIsWrong"
	}).somethingIsWrong

	return React.useCallback(function(data)
		local v4 = {
			request = {
				requestType = "AddTrustedConnection",
				requestDetails = { targetUserId = data.recourseData.targetUserId }
			},
			legacy = 0,
			legacyUseStandalone = 0,
			popBeforeLegacyCompletion = 0,
			onComplete = 0
		}
		local legacy = {
			featureName = data.featureName,
			nameSpace = data.nameSpace,
			recourseData = data.recourseData,
			extraParameters = data.extraParameters,
			entryPointEventCtx = data.entryPointEventCtx,
			completionCallback = data.completionCallback,
			usePrologue = 0,
			prologueOptions = 0
		}
		local usePrologue

		if FFlagEnableTrustedFriendsWizardVPCPrologue then
			usePrologue = data.usePrologue
		end

		legacy.usePrologue = usePrologue
		local prologueOptions

		if FFlagEnableTrustedFriendsWizardVPCPrologue then
			prologueOptions = data.prologueOptions
		end

		legacy.prologueOptions = prologueOptions
		v4.legacy = legacy

		v4.legacyUseStandalone = defineFastFlag
		v4.popBeforeLegacyCompletion = not (defineFastFlag or GetFFlagEnableAmpWizardVPCNavigationFix())
		function v4.onComplete(p)
			local outcome = p.outcome or ""

			if p.reason == "Error" or p.reason == "Completed" and v2[outcome] then
				callback(somethingIsWrong)
			elseif p.reason == "Completed" and not v[outcome] then
				data.completionCallback(nil, nil)
			end
		end

		v3(v4)
	end, { v3, callback, somethingIsWrong })
end

local function useExternalNavigationSetUp(p)
	local v3 = useDispatch()

	local v4 = game.GameId ~= 0
	local v5 = useSocialUpsellOverlayController(v4)

	local showToast = React.useCallback(function(toastTitle: string)
		NotificationModalsManager.SetUIBloxToast({
			sequenceNumber = DateTime.now().UnixTimestamp,
			toastTitle = toastTitle
		})
	end, {})

	local openWebView = useOpenWebView()

	local openAmpWizard = React.useCallback(function(data)
		local function fn(p2, p3)
			if not (defineFastFlag or GetFFlagEnableAmpWizardVPCNavigationFix()) then
				if FFlagSignalsNavP3Dispatch then
					navigationCommands.back(true)
				else
					v3(NavigateBack(true))
				end
			end

			data.completionCallback(p2, p3)
		end

		if FFlagEnableTrustedFriendsWizardVPCPrologue then
			if defineFastFlag then
				InExpAmpWizardController.OpenAmpWizardContainerInExp(
					data.featureName,
					fn,
					data.recourseData,
					data.entryPointEventCtx,
					data.extraParameters,
					data.nameSpace,
					nil,
					nil,
					nil,
					data.usePrologue,
					data.prologueOptions
				)
			else
				v3(OpenAmpWizardContainer(
					data.featureName,
					fn,
					data.recourseData,
					data.entryPointEventCtx,
					data.extraParameters,
					data.nameSpace,
					nil,
					nil,
					nil,
					data.usePrologue,
					data.prologueOptions
				))
			end
		elseif defineFastFlag then
			InExpAmpWizardController.OpenAmpWizardContainerInExp(
				data.featureName,
				fn,
				data.recourseData,
				data.entryPointEventCtx,
				data.extraParameters,
				data.nameSpace
			)
		else
			v3(OpenAmpWizardContainer(
				data.featureName,
				fn,
				data.recourseData,
				data.entryPointEventCtx,
				data.extraParameters,
				data.nameSpace
			))
		end
	end, { v3 })

	local v6 = React.useCallback(function()
		if p.onClosed then
			p.onClosed()
		elseif p.navigation then
			p.navigation.pop()
		end
	end, { p, p.navigation })

	local shareUrl = React.useCallback(function(p2)
		default:shareUrl(p2)
	end, {})

	local openFacialAgeEstimationUpsell = React.useCallback(function(data)
		local upsellEntrySurface

		if v4 then
			upsellEntrySurface = UpsellEntrySurfaceType.TrustedFriendsInExperience
		else
			upsellEntrySurface = UpsellEntrySurfaceType.TrustedFriends
		end

		v5.openSocialOverlay(SocialUpsellType.FacialAgeEstimation, {
			upsellEntrySurface = upsellEntrySurface,
			upsellEntryComponent = UpsellComponent.Modal,
			entryPointEventCtx = SocialUpsellType.FacialAgeEstimation .. upsellEntrySurface,
			shouldIncludeVPC = true,
			onSuccess = data and data.onSuccess,
			onFailure = data and data.onFailure,
			onAccept = data and data.onAccept,
			onDismiss = v6
		})
	end, { v6, v4, v5.openSocialOverlay })
	local openVpc

	if FFlagLuaAppTrustedContactsVpcUseUfo then
		openVpc = useOpenVpc(showToast)
	end

	return {
		closeModal = v6,
		openAmpWizard = openAmpWizard,
		openVpc = openVpc,
		openFacialAgeEstimationUpsell = openFacialAgeEstimationUpsell,
		showToast = showToast,
		openWebView = openWebView,
		shareUrl = shareUrl
	}
end

return useExternalNavigationSetUp
