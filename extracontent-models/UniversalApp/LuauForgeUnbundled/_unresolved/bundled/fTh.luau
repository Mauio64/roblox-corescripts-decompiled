local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Cryo = require(CorePackages.Packages.Cryo)
require("@game/CorePackages/Workspace/Packages/Navigation")
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").AppPage
local isVRAppBuild = require("@game/CorePackages/Workspace/Packages/AppCommonLib").IsVRAppBuild
local isTenFootInterface = require("@game/CorePackages/Workspace/Packages/AppCommonLib").isTenFootInterface
local createLazyComponent = require("@game/CorePackages/Workspace/Packages/RoactUtils").Components.createLazyComponent

local module = require("@luauforge/bundled/fTi")
local module2 = require("@luauforge/bundled/fTt")
local module3 = require("@luauforge/bundled/dPl")
local module4 = require("@luauforge/bundled/fMG")
local module5 = require("@luauforge/bundled/fOB")
local module6 = require("@luauforge/bundled/fQJ")
local module7 = require("@luauforge/bundled/dQB")
local avatarScreen = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Enums.AvatarScreen

local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local fFlagShareTargetGameCleanup = SharedFlags.FFlagShareTargetGameCleanup
local fFlagEnableBlackbird = SharedFlags.FFlagEnableBlackbird
local fFlagAppNavMyStatsTab = SharedFlags.FFlagAppNavMyStatsTab
local fFlagEnableArgus = SharedFlags.FFlagEnableArgus
local fFlagEnableAccountUnlockDeepLink = SharedFlags.FFlagEnableAccountUnlockDeepLink
local fFlagEnableSplitPane = SharedFlags.FFlagEnableSplitPane
local fFlagEnableLoginV2Modalization = SharedFlags.FFlagEnableLoginV2Modalization
local fFlagLuaAppEnableNxMRoduxApportioning = SharedFlags.FFlagLuaAppEnableNxMRoduxApportioning
local module9 = require("@luauforge/bundled/fTu")
local fFlagUIScaleDiscoveryEducation = SharedFlags.FFlagUIScaleDiscoveryEducation
local fFlagEnableBuyRobuxNewRouting = SharedFlags.FFlagEnableBuyRobuxNewRouting

local module10 = require("@luauforge/bundled/fQz")

local fFlagNavigationCallbackParam = SharedFlags.FFlagNavigationCallbackParam
local fFlagLuaAppEnableStratusStreamingTestOnly = SharedFlags.FFlagLuaAppEnableStratusStreamingTestOnly
local fFlagLuaAppCloudClientPlayButtonOffer = SharedFlags.FFlagLuaAppCloudClientPlayButtonOffer
local fFlagEnablePlusReferralDashboard = SharedFlags.FFlagEnablePlusReferralDashboard
local fFlagEnableTimespentAuditPage = SharedFlags.FFlagEnableTimespentAuditPage

local lazyComponent = createLazyComponent(function()
	return require("@luauforge/deferred/fTv").VideoServerScreenContainer
end)

local v5 = {
	["SafetySupportPage"] = createLazyComponent(function()
		return require("@luauforge/deferred/fVf")
	end),
	DeviceSettingsPage = createLazyComponent(function()
		return require("@luauforge/deferred/fVE")
	end),
	AppInformation = createLazyComponent(function()
		return require("@luauforge/deferred/gtQ")
	end),
	DevSubsPage = createLazyComponent(function()
		return require("@luauforge/deferred/gtR")
	end),
	TencentNoticeCenterPage = createLazyComponent(function()
		return require("@luauforge/deferred/guf")
	end),
	TencentNoticeContentPage = createLazyComponent(function()
		return require("@luauforge/deferred/guo")
	end)
}

local v6 = {
	["LoginV2MonoWrapper"] = createLazyComponent(function()
		return require("@luauforge/bundled/gup")
	end),
	AccountRecoveryMonoWrapper = createLazyComponent(function()
		return require("@luauforge/bundled/gIN")
	end),
	UAppBlockPage = createLazyComponent(function()
		return require("@luauforge/bundled/gLk")
	end),
	LandingPage = createLazyComponent(function()
		return require("@luauforge/bundled/gLo")
	end),
	PioneerPostAuthPage = createLazyComponent(function()
		return require("@luauforge/bundled/gPq")
	end),
	LuobuLandingPage = createLazyComponent(function()
		return require("@luauforge/bundled/gMk")
	end),
	BirthdayPage = createLazyComponent(function()
		return require("@luauforge/deferred/gPC")
	end),
	LuobuSignUpPage = createLazyComponent(function()
		return require("@luauforge/bundled/gPJ")
	end),
	AddAuthMethodPage = createLazyComponent(function()
		return require("@luauforge/deferred/gPW")
	end),
	PasskeyUpsellScreen = createLazyComponent(function()
		return require("@luauforge/deferred/gQi").Components.PasskeyUpsellScreen
	end),
	PlatformLockedPage = createLazyComponent(function()
		return require("@luauforge/deferred/gQj").Components.PlatformLockedPage
	end),
	BirthdayCompliancePage = createLazyComponent(function()
		return require("@luauforge/bundled/gOz").Components.BirthdayCompliancePage
	end),
	CaptchaPageBrowserServiceWrapper = createLazyComponent(function()
		return require("@luauforge/deferred/gQD")
	end),
	NotApprovedPage = createLazyComponent(function()
		return require("@luauforge/deferred/gQG").NotApprovedPageV2
	end)
}

local lazyComponent2 = createLazyComponent(function()
	return require("@luauforge/deferred/gSK")
end)

local lazyComponent3 = createLazyComponent(function()
	return require("@luauforge/deferred/gWy")
end)

local lazyComponent4 = createLazyComponent(function()
	return require("@luauforge/bundled/gWB").InviteLinkExpiredModal
end)

local lazyComponent5 = createLazyComponent(function()
	return require("@luauforge/deferred/gWW").ShareLinkInvalidModal
end)

local lazyComponent6 = createLazyComponent(function()
	return require("@luauforge/bundled/eAC").ProfileQRCodeEntryPoint
end)

local lazyComponent7 = createLazyComponent(function()
	return require("@luauforge/deferred/gXl").RootScreen
end)

local lazyComponent8 = createLazyComponent(function()
	return require("@luauforge/deferred/gXE")
end)

local lazyComponent9 = createLazyComponent(function()
	return require("@luauforge/bundled/gNi").AccountSelectorPeekView
end)

local lazyComponent10 = createLazyComponent(function()
	return require("@luauforge/bundled/gNi").AccountSwitchingAddAccountPeekView
end)

local lazyComponent11 = createLazyComponent(function()
	return require("@luauforge/deferred/gUJ").ShareEventModal
end)

local lazyComponent12 = createLazyComponent(function()
	return require("@game/CorePackages/Workspace/Packages/_Workspace/ItemDetails/VerifiedBadges").AboutVerifiedBadgeModal
end)

local lazyComponent13 = createLazyComponent(function()
	return require("@luauforge/deferred/gXF")
end)

local lazyComponent14 = createLazyComponent(function()
	return require("@luauforge/deferred/gXG")
end)

local lazyComponent15 = createLazyComponent(function()
	return require("@luauforge/deferred/gXH")
end)

local lazyComponent16 = createLazyComponent(function()
	return require("@luauforge/deferred/gWz")
end)

local lazyComponent17 = createLazyComponent(function()
	return require("@luauforge/deferred/gXI")
end)

local lazyComponent18 = createLazyComponent(function()
	return require("@luauforge/deferred/gXJ")
end)

local lazyComponent19 = createLazyComponent(function()
	return require("@luauforge/deferred/gYU")
end)

local lazyComponent20 = createLazyComponent(function()
	return require("@luauforge/deferred/gYY")
end)

local lazyComponent21 = createLazyComponent(function()
	return require("@luauforge/deferred/gYZ")
end)

local lazyComponent22 = createLazyComponent(function()
	return require("@luauforge/deferred/gZa")
end)

local lazyComponent23 = createLazyComponent(function()
	return require("@luauforge/deferred/gZb")
end)

local lazyComponent24 = createLazyComponent(function()
	return require("@luauforge/deferred/gZc")
end)

local lazyComponent25 = createLazyComponent(function()
	return require("@luauforge/deferred/gZt")
end)

local lazyComponent26 = createLazyComponent(function()
	return require("@luauforge/deferred/gZz")
end)

local lazyComponent27 = createLazyComponent(function()
	return require("@luauforge/deferred/gZA")
end)

local lazyComponent28 = createLazyComponent(function()
	return require("@luauforge/deferred/gZL")
end)

local lazyComponent29 = createLazyComponent(function()
	return require("@luauforge/deferred/gZM").Components.TutorialUpsellScreen
end)

local lazyComponent30 = createLazyComponent(function()
	return require("@luauforge/deferred/gZZ")
end)

local lazyComponent31 = createLazyComponent(function()
	return require("@luauforge/deferred/gZw")
end)

local lazyComponent32 = createLazyComponent(function()
	return require("@luauforge/deferred/haa")
end)

local lazyComponent33 = createLazyComponent(function()
	return require("@luauforge/deferred/fQt")
end)

local lazyComponent34 = createLazyComponent(function()
	return require("@luauforge/deferred/hac")
end)

local lazyComponent35 = createLazyComponent(function()
	return require("@luauforge/deferred/had")
end)

local lazyComponent36 = createLazyComponent(function()
	return require("@luauforge/bundled/dYu").ChallengeDialogModalContainer
end)

local lazyComponent37 = createLazyComponent(function()
	return require("@luauforge/deferred/han")
end)

local lazyComponent38 = createLazyComponent(function()
	return require("@luauforge/bundled/eAG").IDVUpsellContainer
end)

local lazyComponent39 = createLazyComponent(function()
	return require("@luauforge/bundled/eAG").VPCUpsellContainer
end)

local lazyComponent40 = createLazyComponent(function()
	return require("@luauforge/deferred/hmh")
end)

local lazyComponent41 = createLazyComponent(function()
	return require("@luauforge/deferred/hmi")
end)

local lazyComponent42 = createLazyComponent(function()
	return require("@luauforge/deferred/hmj")
end)

local lazyComponent43 = createLazyComponent(function()
	return require("@luauforge/bundled/hms").PlusReferralDashboardContainer
end)
local v7

if fFlagEnableTimespentAuditPage then
	v7 = createLazyComponent(function()
		return require("@luauforge/bundled/hnl")
	end)
else
	v7 = nil
end

local lazyComponent44 = createLazyComponent(function()
	return require("@luauforge/deferred/hnm")
end)

local lazyComponent45 = createLazyComponent(function()
	return require("@luauforge/deferred/hnR")
end)

local lazyComponent46 = createLazyComponent(function()
	return require("@luauforge/deferred/hnS")
end)

local lazyComponent47 = createLazyComponent(function()
	return require("@luauforge/bundled/euj").InfoPeekView
end)

local lazyComponent48 = createLazyComponent(function()
	return require("@luauforge/deferred/hnT")
end)

local lazyComponent49 = createLazyComponent(function()
	return require("@luauforge/deferred/hnU")
end)

local lazyComponent50 = createLazyComponent(function()
	return require("@luauforge/deferred/hnX")
end)

local lazyComponent51 = createLazyComponent(function()
	return require("@luauforge/deferred/hoz").VoiceTrialUpsell
end)

local v8 = {
	GetFFlagEnableUnifiedStaticWebViews = require("@luauforge/bundled/gNL"),
	GetFFlagLuaAppUseSettingsNativeWrapper = require("@luauforge/bundled/gZy"),
	GetFFlagLuaAppLuaBuyRobuxPage = require("@luauforge/bundled/gZk"),
	GetFFlagEnableAccountSettingsUpsell = require("@luauforge/bundled/hqf"),
	GetFFlagEnableAmpUpsellWizard = require("@luauforge/bundled/hqg"),
	GetFFlagEnableAmpIDVUpsellSupport = require("@luauforge/bundled/eAG").GetFFlagEnableAmpIDVUpsellSupport,
	GetFFlagEnableAmpSubscriptionUpsell = require("@luauforge/bundled/eAG").GetFFlagEnableAmpSubscriptionUpsell,
	GetFFlagLuaAppChallengeDialogContainerPageEnabled = require("@luauforge/bundled/dYu").GetFFlagLuaAppChallengeDialogContainerPageEnabled,
	GetFFlagEnableTransparentNativeChallengeWrapper = require("@luauforge/bundled/hqh")
}

local module11 = require("@luauforge/bundled/fOR")
local getFFlagEnableLuafiedRecoveryFlow = SharedFlags.GetFFlagEnableLuafiedRecoveryFlow
local module12 = require("@luauforge/bundled/dZM")
local getFFlagEnableSecurityAlertDeeplink = SharedFlags.GetFFlagEnableSecurityAlertDeeplink
local fFlagPasskeyUpsellEnabled = SharedFlags.FFlagPasskeyUpsellEnabled
local fFlagEnablePioneerPostAuthGameJoin = SharedFlags.FFlagEnablePioneerPostAuthGameJoin
local getFFlagEnablePlatformRestrictedEventReceiver = SharedFlags.GetFFlagEnablePlatformRestrictedEventReceiver
local fFlagLuaAppBirthdayComplianceGate = SharedFlags.FFlagLuaAppBirthdayComplianceGate
local fFlagTutorialUpsellEnabled = SharedFlags.FFlagTutorialUpsellEnabled
local fFlagLuaAppSduiEventDetailsEnabled = SharedFlags.FFlagLuaAppSduiEventDetailsEnabled

local function getLegacyNavigationOptions(p2)
	local v9 = module7[p2] or {}

	local renderUnderlyingPage = v9.renderUnderlyingPage or false
	local v10

	if module11() and p2 == appPage.GameDetail then
		v10 = false
	elseif
		p2 == avatarScreen.ItemDetails
		or p2 == appPage.SocialMessageToast
		or p2 == appPage.AccountSelectorPeekView
		or p2 == appPage.AccountSwitchingAddAccountPeekView
		or p2 == appPage.AvatarExperienceWrapperTransparent
		or p2 == appPage.SponsoredTooltipPeekView
		or p2 == appPage.InfoPeekView
		or fFlagEnableLoginV2Modalization and p2 == appPage.LoginV2
	then
		v10 = false
	else
		v10 = renderUnderlyingPage
	end

	local v11 = if fFlagEnableSplitPane then v9.splitPaneEligibility else nil

	return {
		transparent = renderUnderlyingPage,
		overlayEnabled = v10,
		splitPaneEligibility = v11
	}
end

return function(p2)
	local result = {}

	for k, v10 in {
		[appPage.None] = function(): nil
			return nil
		end,
		[appPage.VideoServer] = (fFlagLuaAppEnableStratusStreamingTestOnly or fFlagLuaAppCloudClientPlayButtonOffer) and function()
			return Roact.createElement(lazyComponent)
		end or nil,
		[appPage.UAppBlock] = function(p3)
			return module2(v6.UAppBlockPage, appPage.UAppBlock, p3)
		end,
		[appPage.LoginV2] = function(p3)
			local v10 = fFlagEnableLoginV2Modalization and { isVisible = p3.isVisible } or nil
			return module2(v6.LoginV2MonoWrapper, appPage.Login, p3, v10)
		end,
		[appPage.AccountRecovery] = function(p3)
			if getFFlagEnableLuafiedRecoveryFlow() then
				return module2(v6.AccountRecoveryMonoWrapper, appPage.AccountRecovery, p3)
			end

			return nil
		end,
		[appPage.LuobuSignUpPage] = function(p3)
			return module2(v6.LuobuSignUpPage, appPage.LuobuSignUpPage, p3)
		end,
		[appPage.WeChatLoginWrapper] = function(p3)
			if module3.WeChatLoginEnabled() then
				return module2(lazyComponent19, appPage.WeChatLoginWrapper, p3)
			end

			return nil
		end,
		[appPage.GameDetail] = function(p3)
			return module2(lazyComponent2, appPage.GameDetail, p3)
		end,
		[appPage.ShareGameToChat] = not fFlagShareTargetGameCleanup and function(p3, p4)
			return module2(lazyComponent18, appPage.ShareGameToChat, p3, {
				placeId = p4
			})
		end or nil,
		[appPage.Birthday] = function(p3)
			return module2(v6.BirthdayPage, appPage.Birthday, p3)
		end,
		[appPage.SafetySupport] = function(p3)
			return module2(v5.SafetySupportPage, appPage.SafetySupport, p3)
		end,
		[appPage.Accessibility] = function(p3, p4, p5)
			local deviceSettingsPage = v5.DeviceSettingsPage
			local accessibility = appPage.Accessibility
			local v12 = if fFlagNavigationCallbackParam and p5 then p5.callback else nil

			local v13 = if fFlagUIScaleDiscoveryEducation and p5 then p5.focusUIScaleMode else nil
			return module2(deviceSettingsPage, accessibility, p3, {
				navigationCallback = v12,
				focusUIScaleMode = v13
			})
		end,
		[appPage.AppInformation] = function(p3)
			return module2(v5.AppInformation, appPage.AppInformation, p3)
		end,
		[appPage.DevSubs] = function(p3, p4)
			return module2(v5.DevSubsPage, appPage.DevSubs, p3, p4 and {
				selectedGame = p4
			})
		end,
		[appPage.EventDetails] = not fFlagLuaAppSduiEventDetailsEnabled and function(p3, p4, options)
			return module2(
				lazyComponent13,
				appPage.EventDetails,
				p3,
				Cryo.Dictionary.join(options or {}, { virtualEventId = p4 })
			)
		end or nil,
		[appPage.AccountSelectorPeekView] = function(p3, p4, p5)
			return module2(lazyComponent9, appPage.AccountSelectorPeekView, p3, p5)
		end,
		[appPage.AccountSwitchingAddAccountPeekView] = function(p3, p4, p5)
			return module2(lazyComponent10, appPage.AccountSwitchingAddAccountPeekView, p3, p5)
		end,
		[appPage.ShareVirtualEventModal] = function(p3, p4, p5)
			return module2(lazyComponent11, appPage.ShareVirtualEventModal, p3, p5)
		end,
		[appPage.EventNotificationsModal] = function(p3, p4, p5)
			return module2(lazyComponent14, appPage.EventNotificationsModal, p3, p5)
		end,
		[appPage.TencentHelp] = function(p3, p4, p5)
			return Roact.createElement(lazyComponent28, {
				navigationProps = p3,
				detail = p4,
				extraProps = p5
			})
		end,
		[appPage.TencentNoticeCenter] = function(p3)
			return module2(v5.TencentNoticeCenterPage, appPage.TencentNoticeCenter, p3)
		end,
		[appPage.TencentNoticeContent] = function(p3, p4, p5)
			return module2(v5.TencentNoticeContentPage, appPage.TencentNoticeContent, p3, p5)
		end,
		[appPage.GenericWebPage] = function(p3, p4, props)
			local createElement = Roact.createElement
			local v11 = {
				isVisible = p3.isVisible,
				DisplayOrder = p3.displayOrder,
				url = p4,
				title = props.title,
				titleKey = props.titleKey,
				showDomainAsTitle = 0,
				searchParams = 0,
				transitionAnimation = 0,
				onClose = 0
			}
			local v12 = if fFlagLuaAppEnableNxMRoduxApportioning then props.showDomainAsTitle else nil
			v11.showDomainAsTitle = v12
			v11.searchParams = props.searchParams
			local v13 = if props then props.transitionAnimation or nil else nil
			v11.transitionAnimation = v13
			v11.onClose = props and props.onClose or nil
			return createElement(lazyComponent16, v11)
		end,
		[appPage.GenericOpaqueWebPage] = function(p3, p4, props)
			local createElement = Roact.createElement
			local v11 = {
				isVisible = p3.isVisible,
				DisplayOrder = p3.displayOrder,
				url = p4,
				title = props.title,
				titleKey = props.titleKey,
				showDomainAsTitle = 0,
				searchParams = 0,
				transitionAnimation = 0,
				onClose = 0
			}
			local v12 = if fFlagLuaAppEnableNxMRoduxApportioning then props.showDomainAsTitle else nil
			v11.showDomainAsTitle = v12
			v11.searchParams = props.searchParams
			local v13 = if props then props.transitionAnimation or nil else nil
			v11.transitionAnimation = v13
			v11.onClose = props and props.onClose or nil
			return createElement(lazyComponent16, v11)
		end,
		[appPage.SettingsSubPage] = function(p3, p4, props)
			if v8.GetFFlagLuaAppUseSettingsNativeWrapper() then
				return Roact.createElement(lazyComponent31, {
					url = p4,
					titleKey = props.titleKey,
					windowCloseCallback = props and props.onClose or nil,
					isVisible = p3.isVisible,
					displayOrder = p3.displayOrder
				})
			end

			local createElement = Roact.createElement
			local v11 = {
				isVisible = p3.isVisible,
				DisplayOrder = p3.displayOrder,
				notificationType = props.notificationType or module4.OPEN_SETTINGS_WEBVIEW,
				url = p4,
				title = props.title,
				titleKey = props.titleKey,
				searchParams = 0,
				transitionAnimation = 0,
				onClose = 0
			}
			local v12 = if v8.GetFFlagEnableUnifiedStaticWebViews() then props.searchParams else nil
			v11.searchParams = v12
			local v13 = if props then props.transitionAnimation or nil else nil
			v11.transitionAnimation = v13
			v11.onClose = props and props.onClose or nil
			return createElement(lazyComponent22, v11)
		end,
		[appPage.YouTubePlayer] = function(p3, p4, p5)
			return Roact.createElement(lazyComponent15, {
				isVisible = p3.isVisible,
				DisplayOrder = p3.displayOrder,
				url = p4,
				title = p5.title,
				transitionAnimation = p5 and p5.transitionAnimation or nil
			})
		end,
		[appPage.ScanQrCode] = function(p3, p4, p5)
			return Roact.createElement(lazyComponent17, {
				isVisible = p3.isVisible,
				DisplayOrder = p3.displayOrder,
				transitionAnimation = p5 and p5.transitionAnimation or nil,
				notificationType = module4.SCAN_QR_CODE
			})
		end,
		[appPage.AvatarExperienceWrapper] = function(p3, p4, p5)
			return module2(lazyComponent37, appPage.AvatarExperienceWrapper, p3, p5)
		end,
		[appPage.AvatarExperienceWrapperTransparent] = function(p3, p4, p5)
			return module2(lazyComponent37, appPage.AvatarExperienceWrapperTransparent, p3, p5)
		end,
		[appPage.BuildersClub] = function(p3, p4, p5)
			if not v8.GetFFlagEnableUnifiedStaticWebViews() then
				return Roact.createElement(lazyComponent17, {
					isVisible = p3.isVisible,
					DisplayOrder = p3.displayOrder,
					notificationType = module4.OPEN_BUILDERS_CLUB,
					titleTextLocalizationKey = "CommonUI.Features.Label.Premium",
					transitionAnimation = p5 and p5.transitionAnimation or nil
				})
			end

			local createElement = Roact.createElement
			local v11 = {
				url = module5.fromString("www:premium/membership")(),
				titleKey = "CommonUI.Features.Label.Premium",
				transitionAnimation = p5.transitionAnimation,
				hasBackButton = 0,
				overlayProps = 0
			}
			local v12 = if module10() then false else nil
			v11.hasBackButton = v12
			v11.overlayProps = {
				isVisible = p3.isVisible,
				DisplayOrder = p3.displayOrder
			}
			return createElement(lazyComponent33, v11)
		end,
		[appPage.Blackbird] = fFlagEnableBlackbird and function(p3, p4, p5)
			return Roact.createElement(lazyComponent3, {
				isVisible = p3.isVisible,
				DisplayOrder = p3.displayOrder,
				transitionAnimation = p5.transitionAnimation
			})
		end or nil,
		[appPage.Payment] = function(p3, p4, p5)
			local createElement = Roact.createElement
			local v12

			if v8.GetFFlagEnableUnifiedStaticWebViews() and p5 and p5.analyticId ~= nil then
				v12 = module5.fromString("www:upgrades/paymentmethods?ap={productId}&analyticId={analyticId}")({
					productId = p4,
					analyticId = p5.analyticId
				})
			elseif v8.GetFFlagEnableUnifiedStaticWebViews() then
				v12 = module5.fromString("www:upgrades/paymentmethods?ap={productId}")({
					productId = p4
				})
			end

			return createElement(lazyComponent24, {
				url = v12,
				isVisible = p3.isVisible,
				DisplayOrder = p3.displayOrder,
				transitionAnimation = p5 and p5.transitionAnimation or nil
			})
		end,
		[appPage.Notifications] = function(p3, p4, props)
			if v8.GetFFlagEnableUnifiedStaticWebViews() then
				return Roact.createElement(lazyComponent33, {
					url = module5.fromString("www:notificationstream/embedded")(),
					titleKey = "Feature.AccountSettings.Heading.Tab.Notifications",
					windowType = module6.Dialog,
					transitionAnimation = props.transitionAnimation,
					searchParams = props.searchParams,
					windowCloseCallback = props.onClose,
					overlayProps = {
						isVisible = p3.isVisible,
						DisplayOrder = p3.displayOrder
					}
				})
			end

			local createElement = Roact.createElement
			local v11 = {
				isVisible = p3.isVisible,
				DisplayOrder = p3.displayOrder,
				notificationType = module4.VIEW_NOTIFICATIONS,
				transitionAnimation = 0,
				titleTextLocalizationKey = "Feature.AccountSettings.Heading.Tab.Notifications",
				onClose = 0
			}
			local v12 = if props then props.transitionAnimation or nil else nil
			v11.transitionAnimation = v12

			v11.onClose = props and props.onClose or nil
			return createElement(lazyComponent17, v11)
		end,
		[appPage.LogoutConfirmation] = function(p3, p4, p5)
			return Roact.createElement(lazyComponent17, {
				isVisible = p3.isVisible,
				DisplayOrder = p3.displayOrder,
				notificationType = module4.ACTION_LOG_OUT,
				transitionAnimation = p5 and p5.transitionAnimation or nil
			})
		end,
		[appPage.AddFriends] = function(p3, p4, p5)
			if v8.GetFFlagEnableUnifiedStaticWebViews() then
				return Roact.createElement(lazyComponent33, {
					url = module5.fromString("www:users/friends#!/friend-requests?onlyShowContents=true")(),
					titleKey = "CommonUI.Features.Label.Friends",
					transitionAnimation = p5.transitionAnimation,
					searchParams = { searchType = "Players" },
					windowCloseCallback = p5.onClose,
					overlayProps = {
						isVisible = p3.isVisible,
						DisplayOrder = p3.displayOrder
					}
				})
			end

			local createElement = Roact.createElement
			local v11 = {
				isVisible = p3.isVisible,
				DisplayOrder = p3.displayOrder,
				notificationType = module4.UNIVERSAL_FRIENDS,
				transitionAnimation = 0,
				titleTextLocalizationKey = "CommonUI.Features.Label.Friends",
				onClose = 0
			}
			local v12 = if p5 then p5.transitionAnimation or nil else nil
			v11.transitionAnimation = v12

			v11.onClose = p5 and p5.onClose or nil
			return createElement(lazyComponent17, v11)
		end,
		[appPage.ViewUserProfile] = function(p3, p4, p5)
			return Roact.createElement(lazyComponent20, {
				isVisible = p3.isVisible,
				DisplayOrder = p3.displayOrder,
				userId = p4,
				onClose = p5 and p5.onClose or nil
			})
		end,
		[appPage.ViewProfile] = function(p3, p4)
			return Roact.createElement(lazyComponent21, {
				isVisible = p3.isVisible,
				DisplayOrder = p3.displayOrder,
				url = p4
			})
		end,
		[appPage.LoginNative] = function(p3, p4, p5)
			return Roact.createElement(lazyComponent17, {
				isVisible = p3.isVisible,
				DisplayOrder = p3.displayOrder,
				notificationType = module4.ACTION_LOG_IN,
				transitionAnimation = p5 and p5.transitionAnimation or nil
			})
		end,
		[appPage.CaptchaNative] = function(p3, p4, props)
			local v10 = props.captchaType == "signup"

			if props.captchaType ~= "login" and not v10 then
				return Roact.createElement(v6.CaptchaPageBrowserServiceWrapper, {
					isVisible = p3.isVisible,
					DisplayOrder = p3.displayOrder,
					captchaType = props.captchaType,
					cvalueType = props.cvalueType,
					cvalue = props.cvalue,
					captchaCallback = props.captchaCallback,
					backNavigationDisabledWhileLoading = props.backNavigationDisabledWhileLoading,
					transitionAnimation = props and props.transitionAnimation or nil,
					webViewVisible = false
				})
			end

			local v11 = {
				isVisible = p3.isVisible,
				DisplayOrder = p3.displayOrder,
				captchaType = props.captchaType,
				cvalueType = props.cvalueType,
				cvalue = props.cvalue,
				dxBlob = props.dxBlob,
				captchaId = props.captchaId,
				captchaCallback = props.captchaCallback,
				backNavigationDisabledWhileLoading = props.backNavigationDisabledWhileLoading,
				transitionAnimation = props and props.transitionAnimation or nil,
				webViewVisible = false
			}

			return Roact.createElement(v6.CaptchaPageBrowserServiceWrapper, v11)
		end,
		[appPage.SubscriptionPurchase] = function(p3, p4, p5)
			return module2(lazyComponent42, appPage.SubscriptionPurchase, p3, p5)
		end,
		[appPage.ShareSheet] = function(p3, p4, p5)
			return Roact.createElement(lazyComponent26, {
				isVisible = p3.isVisible,
				DisplayOrder = p3.displayOrder,
				data = p5
			})
		end,
		[appPage.SdkShare] = function(p3, p4, p5)
			return Roact.createElement(lazyComponent27, {
				isVisible = p3.isVisible,
				DisplayOrder = p3.displayOrder,
				data = p5
			})
		end,
		[appPage.ReportAbuse] = function(p3, p4, p5)
			return Roact.createElement(lazyComponent23, {
				isVisible = p3.isVisible,
				DisplayOrder = p3.displayOrder,
				url = p4,
				onClose = p5 and p5.onClose or nil
			})
		end,
		[appPage.PhoneVerification] = function(p3, p4, p5)
			return Roact.createElement(lazyComponent30, p5)
		end,
		[appPage.EditUsername] = function(p3, p4, p5)
			return Roact.createElement(lazyComponent8, p5)
		end,
		[appPage.ChallengeHybridOverlayPage] = function(p3, p4, p5)
			return module2(lazyComponent34, appPage.ChallengeHybridOverlayPage, p3, p5)
		end,
		[appPage.ChallengeDialogModalContainer] = v8.GetFFlagLuaAppChallengeDialogContainerPageEnabled() and function(p3, p4, p5)
			return module2(lazyComponent36, appPage.ChallengeDialogModalContainer, p3, p5)
		end or nil,
		[appPage.ReportDialog] = function(p3)
			return module2(lazyComponent45, appPage.ReportDialog, p3)
		end,
		[appPage.AgeVerificationRequired] = function(p3, p4)
			return module2(
				lazyComponent41,
				appPage.AgeVerificationRequired,
				p3,
				p4 and { universeId = p4 } or nil
			)
		end,
		[appPage.ChallengeHybridWebView] = function(p3, p4, p5)
			return Roact.createElement(
				lazyComponent35,
				Cryo.Dictionary.join(p5, { appContainerNavigation = p3 })
			)
		end,
		[appPage.InviteLinkExpiredModal] = function(p3, p4, p5)
			return module2(lazyComponent4, appPage.InviteLinkExpiredModal, p3, p5)
		end,
		[appPage.ShareLinkInvalidModal] = function(p3, p4, p5)
			return module2(lazyComponent5, appPage.ShareLinkInvalidModal, p3, p5)
		end,
		[appPage.ProfileQRCodePage] = function(p3, p4, p5)
			return module2(lazyComponent6, appPage.ProfileQRCodePage, p3, p5)
		end,
		[appPage.AccountInfo] = function(p3, p4, p5)
			return Roact.createElement(
				lazyComponent25,
				Cryo.Dictionary.join(p5, {
					isVisible = p3.isVisible,
					displayOrder = p3.displayOrder,
					url = p4
				})
			)
		end,
		[appPage.ParentVerification] = function(p3, p4)
			return Roact.createElement(lazyComponent32, { url = p4 })
		end,
		[appPage.EmailVerification] = function(p3, p4)
			return Roact.createElement(lazyComponent32, { url = p4 })
		end,
		[appPage.VerifiedBadgeModal] = function(p3, p4, p5)
			return module2(lazyComponent12, appPage.VerifiedBadgeModal, p3, p5)
		end,
		[appPage.SocialMessageToast] = function(p3, p4, p5)
			return module2(lazyComponent7, appPage.SocialMessageToast, p3, p5)
		end,
		[appPage.AccountSettingsUpsell] = v8.GetFFlagEnableAccountSettingsUpsell() and function(p3, p4, p5)
			return module2(lazyComponent48, appPage.AccountSettingsUpsell, p3, p5)
		end or nil,
		[appPage.AmpWizardContainer] = v8.GetFFlagEnableAmpUpsellWizard() and function(p3, p4, p5)
			return module2(lazyComponent49, appPage.AmpWizardContainer, p3, p5)
		end or nil,
		[appPage.AccountUnlock] = fFlagEnableAccountUnlockDeepLink and function(p3, p4, p5)
			return module2(lazyComponent50, appPage.AccountUnlock, p3, p5)
		end or nil,
		[appPage.IDVUpsellContainer] = v8.GetFFlagEnableAmpIDVUpsellSupport() and function(p3, p4, p5)
			return module2(lazyComponent38, appPage.IDVUpsellContainer, p3, p5)
		end or nil,
		[appPage.VPCUpsellContainer] = function(p3, p4, p5)
			return module2(lazyComponent39, appPage.VPCUpsellContainer, p3, p5)
		end,
		[appPage.RobloxSubscriptionUpsell] = v8.GetFFlagEnableAmpSubscriptionUpsell() and function(p3, p4, p5)
			return module2(lazyComponent40, appPage.RobloxSubscriptionUpsell, p3, p5)
		end or nil,
		[appPage.AddAuthMethodPage] = function(p3)
			return module2(v6.AddAuthMethodPage, appPage.AddAuthMethodPage, p3)
		end,
		[appPage.PasskeyUpsellScreen] = fFlagPasskeyUpsellEnabled and function(p3, p4, p5)
			return module2(v6.PasskeyUpsellScreen, appPage.PasskeyUpsellScreen, p3, p5)
		end or nil,
		[appPage.TutorialUpsellScreen] = fFlagTutorialUpsellEnabled and function(p3, p4, p5)
			return module2(lazyComponent29, appPage.TutorialUpsellScreen, p3, p5)
		end or nil,
		[appPage.SponsoredTooltipPeekView] = function(p3, p4, p5)
			return module2(lazyComponent46, appPage.SponsoredTooltipPeekView, p3, p5)
		end,
		[appPage.InfoPeekView] = function(p3, p4, p5)
			return module2(lazyComponent47, appPage.InfoPeekView, p3, p5)
		end,
		[appPage.VoiceTrialUpsell] = module12() and function(p3, p4, p5)
			return module2(lazyComponent51, appPage.VoiceTrialUpsell, p3, p5)
		end or nil,
		[appPage.SecurityAlertInfo] = getFFlagEnableSecurityAlertDeeplink() and function(p3, p4, props)
			local createElement = Roact.createElement
			local v11 = {
				isVisible = p3.isVisible,
				DisplayOrder = p3.displayOrder,
				titleKey = "Feature.SecurityFeedback.Header.NewLogin",
				notificationType = module4.OPEN_CUSTOM_WEBVIEW,
				url = p4,
				searchParams = 0,
				transitionAnimation = 0,
				onClose = 0
			}

			local v12 = if v8.GetFFlagEnableUnifiedStaticWebViews() then props.searchParams else nil
			v11.searchParams = v12
			local v13 = if props then props.transitionAnimation or nil else nil
			v11.transitionAnimation = v13
			v11.onClose = props and props.onClose or nil
			return createElement(lazyComponent22, v11)
		end or nil
	} do
		table.insert(result, {
			[k] = {
				screen = module(v10, k),
				navigationOptions = getLegacyNavigationOptions(k)
			}
		})
	end

	if fFlagAppNavMyStatsTab then
		local v10 = {
			[appPage.Build] = {
				getScreen = function()
					return require("@luauforge/deferred/hqi")
				end,
				navigationOptions = Cryo.Dictionary.join(getLegacyNavigationOptions(appPage.Build), {
					hasSubNavigation = true
				})
			}
		}
		table.insert(result, v10)
	end

	local v10 = {
		[appPage.AvatarExperienceRoot] = {
			getScreen = function()
				return require("@luauforge/deferred/hqj")
			end,
			navigationOptions = { hasSubNavigation = true }
		}
	}
	table.insert(result, v10)

	local v11 = {
		[appPage.Chat] = createLazyComponent(function()
			return require("@luauforge/deferred/hDf")
		end)
	}
	table.insert(result, v11)

	if fFlagEnableArgus then
		local v12 = {
			[appPage.Moments] = {
				getScreen = function()
					return require("@luauforge/deferred/iaI")
				end,
				navigationOptions = { hasSubNavigation = true }
			}
		}
		table.insert(result, v12)

		local v13 = {
			[appPage.MomentsImmersive] = createLazyComponent(function()
				return require("@luauforge/deferred/ibb")
			end)
		}
		table.insert(result, v13)
	end

	local v12 = {
		[appPage.PurchaseRobux] = {
			screen = module(function(p3, p4, props)
				if v8.GetFFlagLuaAppLuaBuyRobuxPage() and isVRAppBuild() or isTenFootInterface() then
					return module2(lazyComponent44, appPage.PurchaseRobux, p3, props)
				end

				local v13

				if module9 then
					v13 = module5.fromString("www:Upgrades/Robux.aspx?analyticId={analyticId|}&product_id={productId|}")(props)
				end

				if
					fFlagEnableBuyRobuxNewRouting
					and v8.GetFFlagEnableUnifiedStaticWebViews()
					and not isVRAppBuild()
				then
					local buyRobuxUniversalApp = require("@luauforge/bundled/ibc").BuyRobuxUniversalApp
					local productId = props and props.productId

					if module9 then
						p4 = props and props.analyticId
					end

					local createElement = Roact.createElement
					local v15 = if productId ~= nil then tostring(productId) else nil
					local v16 = if p4 ~= nil then tostring(p4) else nil
					return createElement(buyRobuxUniversalApp, {
						productId = v15,
						analyticId = v16,
						isVisible = p3.isVisible,
						displayOrder = p3.displayOrder,
						transitionAnimation = props and props.transitionAnimation or nil,
						pageWrapper = lazyComponent24,
						callsite = "UniversalApp.PurchaseRobux"
					})
				else
					local createElement = Roact.createElement

					if not module9 then
						if v8.GetFFlagEnableUnifiedStaticWebViews() then
							v13 = module5.fromString("www:Upgrades/Robux.aspx")()
						elseif p4 then
							v13 = module5.fromString("www:Upgrades/Robux.aspx?analyticId={analyticId}")({
								analyticId = p4
							})
						else
							v13 = nil
						end
					end

					return createElement(lazyComponent24, {
						url = v13,
						isVisible = p3.isVisible,
						DisplayOrder = p3.displayOrder,
						transitionAnimation = props and props.transitionAnimation or nil
					})
				end
			end, appPage.PurchaseRobux),
			navigationOptions = getLegacyNavigationOptions(appPage.PurchaseRobux)
		}
	}
	table.insert(result, v12)

	local v13 = {
		[appPage.ReportScreen] = {
			screen = createLazyComponent(function()
				return require("@luauforge/bundled/iel").ReportScreen
			end)
		}
	}
	table.insert(result, v13)

	local v14 = {
		[appPage.ChallengeNativeWrapper] = {
			screen = createLazyComponent(function()
				return require("@luauforge/deferred/ieW")
			end),
			navigationOptions = {
				transparent = v8.GetFFlagEnableTransparentNativeChallengeWrapper() and true or nil
			}
		}
	}
	table.insert(result, v14)

	local v15 = {
		[appPage.FAEUpsell] = {
			screen = createLazyComponent(function()
				return require("@luauforge/bundled/eAG").FAEUpsellContainer
			end),
			navigationOptions = getLegacyNavigationOptions(appPage.FAEUpsell)
		}
	}
	table.insert(result, v15)

	local v16 = {
		[appPage.NotApprovedPage] = {
			screen = module(function(p3, p4, p5)
				return module2(v6.NotApprovedPage, appPage.NotApprovedPage, p3, p5)
			end, appPage.NotApprovedPage)
		}
	}
	table.insert(result, v16)

	if getFFlagEnablePlatformRestrictedEventReceiver() then
		local v17 = {
			[appPage.PlatformLockedPage] = {
				screen = module(function(p3, p4, p5)
					return module2(v6.PlatformLockedPage, appPage.PlatformLockedPage, p3, p5)
				end, appPage.PlatformLockedPage)
			}
		}
		table.insert(result, v17)
	end

	if fFlagLuaAppBirthdayComplianceGate then
		local v17 = {
			[appPage.BirthdayCompliancePage] = {
				screen = module(function(p3, p4, p5)
					return module2(v6.BirthdayCompliancePage, appPage.BirthdayCompliancePage, p3, p5)
				end, appPage.BirthdayCompliancePage),
				navigationOptions = Cryo.Dictionary.join(
					getLegacyNavigationOptions(appPage.BirthdayCompliancePage),
					{ overlayEnabled = false }
				)
			}
		}
		table.insert(result, v17)
	end

	if fFlagEnablePioneerPostAuthGameJoin then
		local v17 = {
			[appPage.PioneerPostAuth] = {
				screen = module(function(p3, p4, p5)
					return module2(v6.PioneerPostAuthPage, appPage.PioneerPostAuth, p3, p5)
				end, appPage.PioneerPostAuth)
			}
		}
		table.insert(result, v17)
	end

	if fFlagEnablePlusReferralDashboard then
		local v17 = {
			[appPage.PlusReferralDashboard] = {
				screen = module(function(p3, p4, p5)
					return module2(lazyComponent43, appPage.PlusReferralDashboard, p3, p5)
				end, appPage.PlusReferralDashboard),
				navigationOptions = getLegacyNavigationOptions(appPage.PlusReferralDashboard)
			}
		}
		table.insert(result, v17)
	end

	if fFlagEnableTimespentAuditPage then
		local v17 = {
			[appPage.TimespentAuditPage] = {
				screen = module(function(p3, p4, p5)
					return module2(v7, appPage.TimespentAuditPage, p3, p5)
				end, appPage.TimespentAuditPage),
				navigationOptions = getLegacyNavigationOptions(appPage.TimespentAuditPage)
			}
		}
		table.insert(result, v17)
	end

	return result
end
