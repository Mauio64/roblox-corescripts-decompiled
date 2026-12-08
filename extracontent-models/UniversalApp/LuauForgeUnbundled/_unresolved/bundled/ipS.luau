local CorePackages = game:GetService("CorePackages")

local module = require("@luauforge/bundled/ezM")
local RoactUtils = require("@game/CorePackages/Workspace/Packages/RoactUtils")
require(CorePackages.Packages.React)
local createLazyComponent = RoactUtils.Components.createLazyComponent

local module3 = require("@luauforge/bundled/ipT")
local module4 = require("@luauforge/bundled/iiR")
local module5 = require("@luauforge/bundled/iiT")

local getFFlagEdpPlayerFeedbackEnabled = require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagEdpPlayerFeedbackEnabled

local module6 = require("@luauforge/bundled/fOn")
local getFFlagIsSquadEnabled = require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagIsSquadEnabled

local fFlagLuaAppCloudClientPlayButtonOffer = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppCloudClientPlayButtonOffer

local fFlagLuaAppRobloxRealitySurvey = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppRobloxRealitySurvey
local module7 = require("@luauforge/bundled/iiX")

local fFlagDeprecatePeopleListContextualMenu = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagDeprecatePeopleListContextualMenu

local module8 = require("@luauforge/bundled/gxj")
local module9 = require("@luauforge/bundled/gNr")

local getFFlagUseUpdatedVNGAgreementsWorkflow = require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagUseUpdatedVNGAgreementsWorkflow
local fFlagLuaAppHomeVngAppUpsell = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppHomeVngAppUpsell

local getFFlagEnableInAppBugReporting = require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagEnableInAppBugReporting

local fFlagEnableAbuseReportRevampFlow = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableAbuseReportRevampFlow
local fFlagEnableMagicLogin = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableMagicLogin

local fFlagLuaAppsServerTriggeredModals = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppsServerTriggeredModals
local fFlagEnableSystemTrayModals = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableSystemTrayModals

local fFlagLuaAppTextFeedbackFormModal = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagLuaAppTextFeedbackFormModal

local fFlagEnableAccountIneligibleLoginModal = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableAccountIneligibleLoginModal

local fFlagPinShortcutEnableOnCompleteCallback = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagPinShortcutEnableOnCompleteCallback

local v5 = {
	[module.VerifyPhoneNumber] = createLazyComponent(function()
		return require("@luauforge/deferred/ipU")
	end),
	[module.VerifiedEnableVoice] = createLazyComponent(function()
		return require("@luauforge/deferred/iqb")
	end),
	[module.UserAgreementsUpdatedPopup] = createLazyComponent(function()
		return require("@luauforge/deferred/iqg")
	end),
	[module.VNGUserAgreementsPopup] = createLazyComponent(function()
		return require("@luauforge/deferred/iqn")
	end),
	[module.UserAgreementsSecondPrompt] = createLazyComponent(function()
		return require("@luauforge/deferred/iqq")
	end),
	[module.UserAgreementsPrompt] = createLazyComponent(function()
		return require("@luauforge/deferred/iqr")
	end),
	[module.TencentNoticePopup] = createLazyComponent(function()
		return require("@luauforge/deferred/iqs")
	end),
	[module.SimpleTextAlertPrompt] = createLazyComponent(function()
		return require("@luauforge/deferred/iqv")
	end),
	[module.SignUpBirthdayPickerOverlay] = createLazyComponent(function()
		return require("@luauforge/deferred/iqw")
	end),
	[module.PurchaseGameRobuxShortfall] = createLazyComponent(function()
		return require("@luauforge/deferred/iqy")
	end),
	[module.PurchaseGame] = createLazyComponent(function()
		return require("@luauforge/deferred/iqA")
	end),
	[module.PlacesList] = createLazyComponent(function()
		return require("@luauforge/deferred/iqG")
	end)
}

local peopleList = module.PeopleList
local v6

if not fFlagDeprecatePeopleListContextualMenu then
	v6 = createLazyComponent(function()
		return require("@luauforge/deferred/iqS")
	end)
end

v5[peopleList] = v6

v5[module.LoginPasswordResetPrompt] = createLazyComponent(function()
	return require("@luauforge/deferred/iqU")
end)

v5[module.LoginEmailVerificationPrompt] = createLazyComponent(function()
	return require("@luauforge/deferred/iqV")
end)

v5[module.UpdateRequiredPrompt] = createLazyComponent(function()
	return require("@luauforge/deferred/iqY")
end)

v5[module.LeaveRobloxAlert] = createLazyComponent(function()
	return require("@luauforge/deferred/ira")
end)

v5[module.ReportLogsOverlay] = createLazyComponent(function()
	return require("@luauforge/deferred/irb")
end)

v5[module.GameDetailsPlayWithFriends] = createLazyComponent(function()
	return require("@luauforge/deferred/irh")
end)

v5[module.GameDetailMore] = createLazyComponent(function()
	return require("@luauforge/deferred/irj")
end)

local gameDetailsSquad = module.GameDetailsSquad
local v7

if getFFlagIsSquadEnabled() then
	v7 = createLazyComponent(function()
		return require("@luauforge/deferred/irr")
	end)
end

v5[gameDetailsSquad] = v7

v5[module.ExperienceGuidelinesExplained] = createLazyComponent(function()
	return require("@luauforge/deferred/irs")
end)

v5[module.FindFriendsModal] = createLazyComponent(function()
	return require("@luauforge/bundled/cyt").FindFriendsModal
end)

v5[module.EmailVerificationUpsellOverlay] = createLazyComponent(function()
	return require("@luauforge/deferred/irw")
end)

v5[module.PhoneVerificationUpsellOverlay] = createLazyComponent(function()
	return require("@luauforge/deferred/hoz").PhoneVerificationUpsellOverlay
end)

v5[module.PhoneVerificationUpsellOverlayWrapper] = createLazyComponent(function()
	return require("@luauforge/deferred/hoz").PhoneVerificationUpsellOverlayWrapper
end)

v5[module.VoicePhoneVerificationUpsellOverlayWrapper] = createLazyComponent(function()
	return require("@luauforge/deferred/hoz").VoicePhoneVerificationUpsellOverlayWrapper
end)

v5[module.DevSubMore] = createLazyComponent(function()
	return require("@luauforge/deferred/irE")
end)

v5[module.DevSubConfirmCancel] = createLazyComponent(function()
	return require("@luauforge/deferred/irH")
end)

v5[module.CrossDeviceLoginConfirmation] = createLazyComponent(function()
	return require("@luauforge/deferred/irI")
end)

v5[module.CrossDeviceCodePrompt] = createLazyComponent(function()
	return require("@luauforge/bundled/gPb")
end)

v5[module.ContactsList] = createLazyComponent(function()
	return require("@luauforge/bundled/cyt").ContactsList
end)

v5[module.ConfirmSignOut] = createLazyComponent(function()
	if module3() then
		return require("@luauforge/deferred/irJ")
	end

	return require("@luauforge/deferred/irK")
end)

v5[module.CameraPermissionPrompt] = createLazyComponent(function()
	return require("@luauforge/deferred/irL")
end)

v5[module.AgreeToPhoneNumberVerification] = createLazyComponent(function()
	return require("@luauforge/deferred/irM")
end)

v5[module.AccountAuthenticationFailureOverlay] = createLazyComponent(function()
	return require("@luauforge/deferred/irN")
end)

local accountSecurityPromptOverlay = module.AccountSecurityPromptOverlay
local v8

if module6() then
	v8 = createLazyComponent(function()
		return require("@luauforge/deferred/irP")
	end)
end

v5[accountSecurityPromptOverlay] = v8

v5[module.DiscoverabilityUpsell] = createLazyComponent(function()
	return require("@luauforge/bundled/cEE").DiscoverabilityOverlay
end)

v5[module.SurveyPrompt] = createLazyComponent(function()
	return require("@luauforge/deferred/isv")
end)

v5[module.PlayerContextualMenu] = createLazyComponent(function()
	return require("@luauforge/bundled/eAA").Component
end)

v5[module.GamepadDisconnected] = createLazyComponent(function()
	return require("@luauforge/bundled/fQV").Gamepad.GamepadDisconnectedModal
end)

v5[module.IapExperienceAnimator] = createLazyComponent(function()
	return require("@luauforge/deferred/hbr").Animator
end)

local accountSelector = module.AccountSelector
local v9

if module4() then
	v9 = createLazyComponent(function()
		return require("@luauforge/bundled/gNi").AccountSelectorOverlay
	end)
end

v5[accountSelector] = v9

v5[module.AccountSwitcher] = createLazyComponent(function()
	return require("@luauforge/bundled/gNi").AccountSwitchingSelectAccount
end)

local emailOtp = module.EmailOtp
local v10

if module5() then
	v10 = createLazyComponent(function()
		return require("@luauforge/bundled/gOI").EmailOtpOverlay
	end)
end

v5[emailOtp] = v10

v5[module.VngContactInfoFormWebviewPopup] = createLazyComponent(function()
	return require("@luauforge/deferred/isw")
end)

local newAppAvailableModal = module.NewAppAvailableModal
local v11

if module7() then
	v11 = createLazyComponent(function()
		return require("@luauforge/deferred/isB")
	end)
end

v5[newAppAvailableModal] = v11

local accountIneligibleLoginModal = module.AccountIneligibleLoginModal
local v12

if fFlagEnableAccountIneligibleLoginModal then
	v12 = createLazyComponent(function()
		return require("@luauforge/bundled/isC")
	end)
end

v5[accountIneligibleLoginModal] = v12

local accountSwitchingErrorOverlay = module.AccountSwitchingErrorOverlay
local v13

if module8 then
	v13 = createLazyComponent(function()
		return require("@luauforge/bundled/gwu").AccountSwitchingErrorOverlay
	end)
end

v5[accountSwitchingErrorOverlay] = v13

v5[module.CloseOnlyInteractiveAlert] = createLazyComponent(function()
	return require("@luauforge/bundled/euj").CloseOnlyInteractiveAlert
end)

v5[module.ConfirmationDialog] = createLazyComponent(function()
	return require("@luauforge/bundled/euj").ConfirmationDialog
end)

v5[module.PlayButtonUpsellDialog] = createLazyComponent(function()
	return require("@luauforge/bundled/fXZ").PlayButtonUpsellDialog
end)

local cloudClientOfferSheet = module.CloudClientOfferSheet
local v14

if fFlagLuaAppCloudClientPlayButtonOffer then
	v14 = createLazyComponent(function()
		return require("@luauforge/bundled/isD").CloudClientOfferSheet
	end)
end

v5[cloudClientOfferSheet] = v14

local robloxRealitySurveySheet = module.RobloxRealitySurveySheet
local v15

if fFlagLuaAppRobloxRealitySurvey then
	v15 = createLazyComponent(function()
		return require("@luauforge/bundled/isE").RobloxRealitySurveySheet
	end)
end

v5[robloxRealitySurveySheet] = v15

local squadPrompt = module.SquadPrompt
local v16

if getFFlagIsSquadEnabled() then
	v16 = createLazyComponent(function()
		return require("@luauforge/deferred/hDj").SquadPrompt
	end)
end

v5[squadPrompt] = v16

local vngComplianceLoadingPopup = module.VngComplianceLoadingPopup
local v17

if getFFlagUseUpdatedVNGAgreementsWorkflow() then
	v17 = createLazyComponent(function()
		return require("@luauforge/deferred/isz")
	end)
end

v5[vngComplianceLoadingPopup] = v17

local kisaPopUpAgreements = module.KISAPopUpAgreements
local v18

if module9 then
	v18 = createLazyComponent(function()
		return require("@luauforge/bundled/gNQ").KISAPopUpAgreements
	end)
end

v5[kisaPopUpAgreements] = v18

v5[module.ItemsReceivedAlert] = createLazyComponent(function()
	return require("@luauforge/deferred/isF").ItemsReceivedAlert
end)

local vngAppUpsell = module.VngAppUpsell
local v19

if fFlagLuaAppHomeVngAppUpsell then
	v19 = createLazyComponent(function()
		return require("@luauforge/deferred/isO")
	end)
end

v5[vngAppUpsell] = v19

v5[module.SearchPageOverlay] = createLazyComponent(function()
	return require("@luauforge/deferred/isP")
end)

local gamePlayerFeedbackForm = module.GamePlayerFeedbackForm
local v20

if getFFlagEdpPlayerFeedbackEnabled() then
	v20 = createLazyComponent(function()
		return require("@luauforge/deferred/gUC").GamePlayerFeedbackFormModal
	end)
end

v5[gamePlayerFeedbackForm] = v20

v5[module.ReminderOfNormsPopup] = createLazyComponent(function()
	return require("@luauforge/bundled/isU")
end)

v5[module.GameFilterMenuDropdown] = createLazyComponent(function()
	return require("@luauforge/bundled/dMN").FilterMenuDropdown
end)

v5[module.SettingsPermissionInteractiveAlert] = createLazyComponent(function()
	return require("@luauforge/bundled/abd").Components.SettingsPermissionInteractiveAlert
end)

local bugReporter = module.BugReporter
local v21

if getFFlagEnableInAppBugReporting() then
	v21 = createLazyComponent(function()
		return require("@luauforge/bundled/ita").BugReporterModalContainer
	end)
end

v5[bugReporter] = v21

v5[module.InAppIntervention] = createLazyComponent(function()
	return require("@luauforge/bundled/iuf").InAppInterventionContainer
end)

local dynamicAbuseReport = module.DynamicAbuseReport
local v22

if fFlagEnableAbuseReportRevampFlow then
	v22 = createLazyComponent(function()
		return require("@luauforge/deferred/iuD")
	end)
end

v5[dynamicAbuseReport] = v22

v5[module.AccountReactivationPrompt] = createLazyComponent(function()
	return require("@luauforge/deferred/gQG").AccountReactivationPrompt
end)

local magicLoginApprovePopup = module.MagicLoginApprovePopup
local v23

if fFlagEnableMagicLogin then
	v23 = createLazyComponent(function()
		return require("@luauforge/bundled/gIF").MagicLoginApprovePopup
	end)
end

v5[magicLoginApprovePopup] = v23

local magicLoginRequestPopup = module.MagicLoginRequestPopup
local v24

if fFlagEnableMagicLogin then
	v24 = createLazyComponent(function()
		return require("@luauforge/bundled/gIF").MagicLoginRequestPopup
	end)
end

v5[magicLoginRequestPopup] = v24

local deviceSelectorPeekView = module.DeviceSelectorPeekView
local v25

if fFlagEnableMagicLogin then
	v25 = createLazyComponent(function()
		return require("@luauforge/bundled/gIF").DeviceSelectorPeekView
	end)
end

v5[deviceSelectorPeekView] = v25

v5[module.AccountLinkingAlert] = createLazyComponent(function()
	return require("@game/CorePackages/Workspace/Packages/AuthCommon").Components.AccountLinkingAlert
end)

v5[module.CheckboxFeedbackFormModal] = createLazyComponent(function()
	return require("@luauforge/bundled/euj").CheckboxFeedbackFormModal
end)

local textFeedbackFormModal = module.TextFeedbackFormModal
local v26

if fFlagLuaAppTextFeedbackFormModal then
	v26 = createLazyComponent(function()
		return require("@luauforge/bundled/euj").TextFeedbackFormModal
	end)
end

v5[textFeedbackFormModal] = v26

v5[module.ProvideFeedbackToast] = createLazyComponent(function()
	return require("@luauforge/bundled/euj").ProvideFeedbackToast
end)

v5[module.EconomicRestrictionPrompt] = createLazyComponent(function()
	return require("@luauforge/deferred/iuE")
end)

v5[module.UnifiedProductPurchaseModal] = createLazyComponent(function()
	return require("@luauforge/deferred/fRE").UnifiedPurchasePromptContainer
end)

v5[module.AccountLockModal] = createLazyComponent(function()
	return require("@luauforge/deferred/hnY").AccountLockModal
end)

local sduiModal = module.SduiModal
local v27

if fFlagLuaAppsServerTriggeredModals then
	v27 = createLazyComponent(function()
		return require("@luauforge/bundled/fQe").SduiModal
	end)
end

v5[sduiModal] = v27

v5[module.SduiPromptModal] = createLazyComponent(function()
	return require("@luauforge/bundled/fQe").PromptsContainer
end)

v5[module.SduiOverlay] = createLazyComponent(function()
	return require("@luauforge/bundled/epq").SduiOverlayEntryPoint
end)

v5[module.SignUpExitModal] = createLazyComponent(function()
	return require("@luauforge/bundled/gLZ").Components.SignUpExitModal
end)

v5[module.SocialUpsellOverlay] = createLazyComponent(function()
	return require("@luauforge/bundled/fSn").InAppSocialUpsellOverlayWrapper
end)

local notificationsModal = module.NotificationsModal
local v28

if fFlagEnableSystemTrayModals then
	v28 = createLazyComponent(function()
		return require("@luauforge/deferred/iuF")
	end)
end

v5[notificationsModal] = v28

local systemTrayModal = module.SystemTrayModal
local v29

if fFlagEnableSystemTrayModals then
	v29 = createLazyComponent(function()
		return require("@luauforge/deferred/iuG")
	end)
end

v5[systemTrayModal] = v29

v5[module.WhyThisAdModal] = createLazyComponent(function()
	return require("@luauforge/deferred/iuH").WhyThisAdModal
end)

local pinExperienceResultSnackbar = module.PinExperienceResultSnackbar
local v30

if fFlagPinShortcutEnableOnCompleteCallback then
	v30 = createLazyComponent(function()
		return require("@luauforge/bundled/irq").PinExperienceResultSnackbar
	end)
end

v5[pinExperienceResultSnackbar] = v30

return { OverlayComponent = v5 }
