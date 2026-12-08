local React = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedContacts/React")

local NotificationModalsManager = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedContacts/NotificationModalsManager")

local default = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedContacts/ExternalContentSharingProtocol").ExternalContentSharingProtocol.default
local AmpUpsell = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedContacts/AmpUpsell")
local openAmpWizardContainer = AmpUpsell.OpenAmpWizardContainer
local inExpAmpWizardController = AmpUpsell.InExpAmpWizardController
local getFFlagEnableAmpWizardVPCNavigationFix = AmpUpsell.GetFFlagEnableAmpWizardVPCNavigationFix
local navigateBack = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedContacts/NavigationRodux").Thunks.NavigateBack
local useDispatch = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedContacts/RoactUtils").Hooks.RoactRodux.useDispatch
local useOpenWebView = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedContacts/WebViewUtils").useOpenWebView
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedContacts/Localization").Hooks.useLocalization
local fFlagSignalsNavP3Dispatch = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedContacts/SharedFlags").FFlagSignalsNavP3Dispatch

local navigationCommands = if fFlagSignalsNavP3Dispatch then require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedContacts/RobloxAppNavigation").NavigationCommands else nil

local SocialUpsell = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedContacts/SocialUpsell")
local useSocialUpsellOverlayController = SocialUpsell.Hooks.useSocialUpsellOverlayController
local socialUpsellType = SocialUpsell.Enums.SocialUpsellType
local upsellEntrySurfaceType = SocialUpsell.Analytics.Enum.UpsellEntrySurfaceType
local upsellComponent = SocialUpsell.Analytics.Enum.UpsellComponent

local defineFastFlag = game:DefineFastFlag("TCOpenAmpInGame", false)

local FFlagEnableTrustedFriendsWizardVPCPrologue = require("@game/CorePackages/Workspace/Packages/_Index/TrustedContacts/TrustedContacts/Flags/FFlagEnableTrustedFriendsWizardVPCPrologue")
local FFlagLuaAppTrustedContactsVpcUseUfo = require("@game/CorePackages/Workspace/Packages/_Index/TrustedContacts/TrustedContacts/Flags/FFlagLuaAppTrustedContactsVpcUseUfo")

require("@game/CorePackages/Workspace/Packages/_Index/TrustedContacts/TrustedContacts/Common/Types")

local v5 = { Cancel = true, Back = true, Close = true, Acknowledge = true }
local v6 = { Error = true, RateLimited = true, Failure = true }

local function useOpenVpc(callback)
	local v7 = AmpUpsell.useVpcLauncher()
	local somethingIsWrong = useLocalization({
		somethingIsWrong = "Feature.Toast.NetworkingError.SomethingIsWrong"
	}).somethingIsWrong

	return React.useCallback(function(data)
		local v10 = {
			request = {
				requestType = "AddTrustedConnection",
				requestDetails = { targetUserId = data.recourseData.targetUserId }
			},
			legacy = 0,
			legacyUseStandalone = 0,
			popBeforeLegacyCompletion = 0,
			onComplete = 0
		}
		local v11 = {
			featureName = data.featureName,
			nameSpace = data.nameSpace,
			recourseData = data.recourseData,
			extraParameters = data.extraParameters,
			entryPointEventCtx = data.entryPointEventCtx,
			completionCallback = data.completionCallback,
			usePrologue = 0,
			prologueOptions = 0
		}
		local v12 = if FFlagEnableTrustedFriendsWizardVPCPrologue then data.usePrologue else nil
		v11.usePrologue = v12

		local v13 = if FFlagEnableTrustedFriendsWizardVPCPrologue then data.prologueOptions else nil
		v11.prologueOptions = v13
		v10.legacy = v11

		v10.legacyUseStandalone = defineFastFlag
		v10.popBeforeLegacyCompletion = not (defineFastFlag or getFFlagEnableAmpWizardVPCNavigationFix())
		function v10.onComplete(p2)
			local outcome = p2.outcome or ""

			if p2.reason == "Error" or p2.reason == "Completed" and v6[outcome] then
				callback(somethingIsWrong)
			elseif p2.reason == "Completed" and not v5[outcome] then
				data.completionCallback(nil, nil)
			end
		end

		v7(v10)
	end, { v7, callback, somethingIsWrong })
end

local function useExternalNavigationSetUp(p2)
	local v7 = useDispatch()

	local v8 = game.GameId ~= 0
	local v9 = useSocialUpsellOverlayController(v8)

	local v10 = React.useCallback(function(p3)
		NotificationModalsManager.SetUIBloxToast({
			sequenceNumber = DateTime.now().UnixTimestamp,
			toastTitle = p3
		})
	end, {})

	local v11 = useOpenWebView()

	local v12 = React.useCallback(function(data)
		local function fn(p3, p4)
			if not (defineFastFlag or getFFlagEnableAmpWizardVPCNavigationFix()) then
				if fFlagSignalsNavP3Dispatch then
					navigationCommands.back(true)
				else
					v7(navigateBack(true))
				end
			end

			data.completionCallback(p3, p4)
		end

		if FFlagEnableTrustedFriendsWizardVPCPrologue then
			if defineFastFlag then
				inExpAmpWizardController.OpenAmpWizardContainerInExp(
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
				v7(openAmpWizardContainer(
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
			inExpAmpWizardController.OpenAmpWizardContainerInExp(
				data.featureName,
				fn,
				data.recourseData,
				data.entryPointEventCtx,
				data.extraParameters,
				data.nameSpace
			)
		else
			v7(openAmpWizardContainer(
				data.featureName,
				fn,
				data.recourseData,
				data.entryPointEventCtx,
				data.extraParameters,
				data.nameSpace
			))
		end
	end, { v7 })

	local v13 = React.useCallback(function()
		if p2.onClosed then
			p2.onClosed()
		elseif p2.navigation then
			p2.navigation.pop()
		end
	end, { p2, p2.navigation })

	local v14 = React.useCallback(function(p3)
		default:shareUrl(p3)
	end, {})

	local v15 = React.useCallback(function(data)
		local v16

		if v8 then
			v16 = upsellEntrySurfaceType.TrustedFriendsInExperience
		else
			v16 = upsellEntrySurfaceType.TrustedFriends
		end

		v9.openSocialOverlay(socialUpsellType.FacialAgeEstimation, {
			upsellEntrySurface = v16,
			upsellEntryComponent = upsellComponent.Modal,
			entryPointEventCtx = socialUpsellType.FacialAgeEstimation .. v16,
			shouldIncludeVPC = true,
			onSuccess = data and data.onSuccess,
			onFailure = data and data.onFailure,
			onAccept = data and data.onAccept,
			onDismiss = v13
		})
	end, { v13, v8, v9.openSocialOverlay })

	local v16 = if FFlagLuaAppTrustedContactsVpcUseUfo then useOpenVpc(v10) else nil

	return {
		closeModal = v13,
		openAmpWizard = v12,
		openVpc = v16,
		openFacialAgeEstimationUpsell = v15,
		showToast = v10,
		openWebView = v11,
		shareUrl = v14
	}
end

return useExternalNavigationSetUp
