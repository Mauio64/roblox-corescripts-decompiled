local CorePackages = game:GetService("CorePackages")
local NotificationService = game:GetService("NotificationService")

local modules = require("@luauforge/bundled/dDf").Modules
local React = require(CorePackages.Packages.React)

local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local fFlagEnableAppRatingPromptLua = SharedFlags.FFlagEnableAppRatingPromptLua
local fFlagEnableAndroidAppRatingPromptLua = SharedFlags.FFlagEnableAndroidAppRatingPromptLua
local fFlagEnableUserAccessServiceIntegration = SharedFlags.FFlagEnableUserAccessServiceIntegration
local fFlagEnableMagicLogin = SharedFlags.FFlagEnableMagicLogin
local getFFlagIsSquadEnabled = SharedFlags.GetFFlagIsSquadEnabled
local fFlagFriendsCallingClientGate_DEV = SharedFlags.FFlagFriendsCallingClientGate_DEV
local fFlagEnableRobloxSubscriptionEventListener = SharedFlags.FFlagEnableRobloxSubscriptionEventListener
local getFFlagEnableVREnvironmentSetting = SharedFlags.GetFFlagEnableVREnvironmentSetting
local getFFlagEnableSkyStyle = SharedFlags.GetFFlagEnableSkyStyle
local fFlagAppNavMyStatsTab = SharedFlags.FFlagAppNavMyStatsTab
local fFlagLuaAppSduiHomeFriendCarousel = SharedFlags.FFlagLuaAppSduiHomeFriendCarousel
local fFlagLuaAppSduiHomePageSupport = SharedFlags.FFlagLuaAppSduiHomePageSupport
local fFlagMoveAdConsentReceiverToAccountManagement = SharedFlags.FFlagMoveAdConsentReceiverToAccountManagement
local fFlagRouteStandaloneAmpThroughUniversalApp = SharedFlags.FFlagRouteStandaloneAmpThroughUniversalApp
local fFlagMomentsHidePostStatusToastEverywhere = SharedFlags.FFlagMomentsHidePostStatusToastEverywhere

local module2 = require("@luauforge/bundled/iBi")
local module3 = require("@luauforge/bundled/iBj")

local getFFlagLuaAppChallengeDialogEventReceiverEnabled = require("@luauforge/bundled/dYu").GetFFlagLuaAppChallengeDialogEventReceiverEnabled
local module4 = require("@luauforge/bundled/iBk")
local module5 = require("@luauforge/bundled/iBl")

local getFFlagEnableParentalControlsScreentimeEnforcement = require("@luauforge/bundled/iBm").GetFFlagEnableParentalControlsScreentimeEnforcement
local getFFlagEnablePlatformRestrictedEventReceiver = SharedFlags.GetFFlagEnablePlatformRestrictedEventReceiver
local fFlagLuaAppBirthdayComplianceGate = SharedFlags.FFlagLuaAppBirthdayComplianceGate

local magicLoginApprovePopupEventReceiver = require("@luauforge/bundled/gvO").MagicLoginApprovePopupEventReceiver

local systemThemeEnabled = require("@luauforge/bundled/fWg").GetSystemThemeEnabled()

local v5 = systemThemeEnabled and require("@luauforge/bundled/iBx") or nil

local module6 = require("@luauforge/bundled/iBA")
local module7 = require("@luauforge/bundled/iBC")
local module8 = require("@luauforge/bundled/iBD")
local module9 = require("@luauforge/bundled/iBH")
local module10 = require("@luauforge/bundled/iBJ")
local module11 = require("@luauforge/bundled/iBN")

local module12 = require("@luauforge/bundled/iBR")

local adConsentHybridEventReceiver = require("@luauforge/bundled/iBS").AdConsentHybridEventReceiver
local module13 = require("@luauforge/bundled/iBZ")
local module14 = require("@luauforge/bundled/iCa")

local module15 = require("@luauforge/bundled/iCl")
local module16 = require("@luauforge/bundled/iCn")
local module17 = require("@luauforge/bundled/iCp")
local module18 = require("@luauforge/bundled/iCq")

local module19 = require("@luauforge/bundled/iCs")
local module20 = require("@luauforge/bundled/iCu")
local module21 = require("@luauforge/bundled/iCv")
local module22 = require("@luauforge/bundled/iCx")
local module23 = require("@luauforge/bundled/iCy")
local module24 = require("@luauforge/bundled/iCI")
local onGameLeaveReceiver = modules.LuaApp.Components.EventReceivers.OnGameLeaveReceiver
local module25 = require("@luauforge/bundled/iCN")
local module26 = require("@luauforge/bundled/iCO")

local v6 = if fFlagMomentsHidePostStatusToastEverywhere then require("@luauforge/bundled/iDy") else nil

local v7 = if fFlagFriendsCallingClientGate_DEV then require("@luauforge/bundled/iDA") else nil

local module27 = require("@luauforge/bundled/iDF")

local module28 = require("@luauforge/bundled/iDH")

local challengeDialogEventReceiver = require("@luauforge/bundled/dYu").ChallengeDialogEventReceiver
local module29 = require("@luauforge/bundled/iDI")
local module30 = require("@luauforge/bundled/iDJ")

local module31 = require("@luauforge/bundled/iDL")

local module32 = require("@luauforge/bundled/iDR")
local appRatingPromptEventReceiver

if fFlagEnableAppRatingPromptLua or fFlagEnableAndroidAppRatingPromptLua then
	appRatingPromptEventReceiver = require("@luauforge/bundled/iEc").AppRatingPromptEventReceiver or nil
else
	appRatingPromptEventReceiver = nil
end

local inAppInterventionEventReceiver = require("@luauforge/bundled/iuf").InAppInterventionEventReceiver

local v8 = if fFlagAppNavMyStatsTab then require("@luauforge/bundled/iEs") else nil

local module33 = require("@luauforge/bundled/iEt")
local module34 = require("@luauforge/bundled/iEw")
local module35 = require("@luauforge/bundled/iEx")
local ampWizardLaunchReceiver = require("@luauforge/bundled/eAG").AmpWizardLaunchReceiver

local module36 = require("@luauforge/bundled/iEA")
local v9 = if getFFlagEnableVREnvironmentSetting() then require("@luauforge/bundled/iEC") else nil

local v10 = if getFFlagEnableSkyStyle() then require("@luauforge/bundled/iED") else nil

local robloxEventReceiver = require("@luauforge/bundled/eAq").RobloxEventReceiver
local module37 = require("@luauforge/bundled/iEE")
local module38 = require("@luauforge/bundled/iEF")

local module39 = require("@luauforge/bundled/iEG")
local module40 = require("@luauforge/bundled/iEH")
local fFlagEnableSettingsTelemetry = SharedFlags.FFlagEnableSettingsTelemetry

local module41 = require("@luauforge/bundled/iEK")

return function()
	local v11 = React.useMemo(function()
		return robloxEventReceiver.new(NotificationService)
	end, {})

	local v12 = React.useMemo(function()
		local v15 = if fFlagRouteStandaloneAmpThroughUniversalApp then ampWizardLaunchReceiver else nil
		local v17

		if fFlagEnableAppRatingPromptLua or fFlagEnableAndroidAppRatingPromptLua then
			v17 = appRatingPromptEventReceiver
		end

		local v19 = if getFFlagIsSquadEnabled() then module25 else nil
		local v22

		if getFFlagLuaAppChallengeDialogEventReceiverEnabled() then
			v22 = challengeDialogEventReceiver
		end

		local v23 = if module2() then module32 else nil
		local v13 = {
			module35,
			v15,
			module26,
			v17,
			v8,
			v19,
			module11,
			module6,
			v22,
			v23,
			module38,
			module14,
			if systemThemeEnabled then v5 else nil,
			module17,
			module18,
			module8,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil,
			nil
		}
		local v27 = if fFlagLuaAppSduiHomeFriendCarousel then module19 else nil
		local v28 = if fFlagLuaAppSduiHomePageSupport then module20 else nil
		local v31 = if fFlagEnableUserAccessServiceIntegration then module30 else nil
		local v38 = if getFFlagEnableParentalControlsScreentimeEnforcement() then module31 else nil

		v13[17], v13[18], v13[19], v13[20], v13[21], v13[22], v13[23], v13[24], v13[25], v13[26], v13[27], v13[28], v13[29], v13[30], v13[31], v13[32] = v27, v28, module16, inAppInterventionEventReceiver, v31, module15, module22, module10, onGameLeaveReceiver, module27, module28, v38, module34, if fFlagMomentsHidePostStatusToastEverywhere then v6 else nil, module23, module29
		local v41 = if module4() then module24 else nil
		local v44 = if fFlagEnableSettingsTelemetry then module40 else nil
		local v45 = if module3 or module5 then module33 else nil
		local v48

		if fFlagMoveAdConsentReceiverToAccountManagement then
			v48 = adConsentHybridEventReceiver
		end

		local v49 = if fFlagFriendsCallingClientGate_DEV then v7 else nil
		local v50 = if getFFlagEnablePlatformRestrictedEventReceiver() then module39 else nil
		local v51 = if fFlagLuaAppBirthdayComplianceGate then module41 else nil
		local v52 = if fFlagEnableMagicLogin then magicLoginApprovePopupEventReceiver else nil
		local v54 = if fFlagEnableRobloxSubscriptionEventListener then module36 else nil
		local v55 = if getFFlagEnableSkyStyle() then v10 else v9
		v13[33], v13[34], v13[35], v13[36], v13[37], v13[38], v13[39], v13[40], v13[41], v13[42], v13[43], v13[44], v13[45], v13[46], v13[47] = v41, module7, module21, v44, v45, module13, module12, v48, v49, v50, v51, v52, module9, v54, v55

		return v13
	end, {})

	return React.createElement(module37, {
		RobloxEventReceiver = v11,
		receiverComponents = v12
	})
end
