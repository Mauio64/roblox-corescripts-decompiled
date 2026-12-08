local CorePackages = game:GetService("CorePackages")
local HttpService = game:GetService("HttpService")

local accessResponseEnum = require("@luauforge/bundled/eAG").AmpEnums.AccessResponseEnum
local appBrowserService = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppBrowserService
local appLinking = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppLinking
local appLogging = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppLogging
local appSessionService = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").AppSessionService
local ampApiProvider = require("@luauforge/bundled/eAG").AmpApiProvider
local telemetryConfigs = require("@luauforge/bundled/fOK").TelemetryConfigs
local Cryo = require(CorePackages.Packages.Cryo)
local module = require("@luauforge/bundled/iCb")
local module2 = require("@luauforge/bundled/fXs")
local fFlagEnableAmpV2Wizard = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableAmpV2Wizard
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Signals = require(CorePackages.Packages.Signals)
local default = require("@game/CorePackages/Workspace/Packages/_Workspace/CoreScriptsErrorBoundary/LoggingProtocol").default

local module3 = require("@luauforge/bundled/fRC")
local module4 = require("@luauforge/bundled/gvA")
local navigateBack = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxAppToastsRodux/NavigationRodux").Thunks.NavigateBack
local module5 = require("@luauforge/bundled/eAc")
local fFlagSignalsNavP3Dispatch = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagSignalsNavP3Dispatch

local navigationCommands = if fFlagSignalsNavP3Dispatch then require("@luauforge/bundled/dPr").NavigationCommands else nil

local selectors = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxAppToastsRodux/NavigationRodux").Selectors
local module6 = require("@luauforge/bundled/hfD")
local module7 = require("@luauforge/bundled/EZ")

local showFAESocialUpsellOverlay = require("@luauforge/bundled/fSn").Thunks.ShowFAESocialUpsellOverlay
local startFacialAgeEstimation = require("@luauforge/bundled/fSn").Thunks.startFacialAgeEstimation
local module8 = require("@luauforge/bundled/iCc")
local module9 = require("@luauforge/bundled/eyT")
local module10 = require("@luauforge/bundled/dZS")
local module11 = require("@luauforge/bundled/fNb")
local ReceivedUserInviteStatus = require("@game/CoreGui/RobloxGui/Modules/InGameMenu/Actions/ReceivedUserInviteStatus")
local module13 = require("@luauforge/bundled/euf")
local module14 = require("@luauforge/bundled/eyY")
local roactServices = require("@game/CorePackages/Workspace/Packages/RoactServices").RoactServices
local module15 = require("@luauforge/bundled/iCd")
local module16 = require("@luauforge/bundled/iCf")
local module17 = require("@luauforge/bundled/HY")
local qualifiedSignUpAttribution = require("@luauforge/bundled/fYu").QualifiedSignUpAttribution

local authenticatedVisitAttribution = require("@luauforge/bundled/fYu").AuthenticatedVisitAttribution
local socialUpsellType = require("@luauforge/bundled/fSn").Enums.SocialUpsellType
local upsellComponent = require("@luauforge/bundled/fSn").Analytics.Enum.UpsellComponent
local module18 = require("@luauforge/bundled/dPm")
local avatarScreen = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Enums.AvatarScreen
local module19 = require("@luauforge/bundled/fXE")
local module20 = require("@luauforge/bundled/fXr")
local module21 = require("@luauforge/bundled/gtL")
local module22 = require("@luauforge/bundled/fYP")
local module23 = require("@luauforge/bundled/fYS")
local module24 = require("@luauforge/bundled/fXn")
local module25 = require("@luauforge/bundled/cpF")
local module26 = require("@luauforge/bundled/guY")
local launchGame = require("@luauforge/bundled/fYq").LaunchGame
local module27 = require("@luauforge/bundled/fXG")

local universalAppPolicy = require("@game/CorePackages/Workspace/Packages/UniversalAppPolicy").UniversalAppPolicy

local getFFlagEnableAffiliateLinksQualifiedSignUpTracking = require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagEnableAffiliateLinksQualifiedSignUpTracking

local fFlagSignalsNavP3cEvents = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagSignalsNavP3cEvents
local fFlagSignalsNavPendingLock = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagSignalsNavPendingLock

local fFlagUseSignalsForAuthenticationStatus = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUseSignalsForAuthenticationStatus
local getAuthenticationStatusStore

if fFlagUseSignalsForAuthenticationStatus then
	getAuthenticationStatusStore = require("@luauforge/bundled/gvy").GetAuthenticationStatusStore
else
	getAuthenticationStatusStore = nil
end

local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState

local getLegacyNavigationStore = if fFlagSignalsNavP3cEvents then require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxAppToastsRodux/NavigationRodux").GetLegacyNavigationStore else nil

local v5 = if fFlagSignalsNavP3cEvents then require("@luauforge/bundled/dPq") else nil

local appNavigationRegistry = if fFlagSignalsNavPendingLock then require("@luauforge/bundled/dPr").AppNavigationRegistry else nil

local defineFastFlag = game:DefineFastFlag("DeeplinkNavDurationLog", false)
local getFFlagEnableUnifiedWebViews = require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagEnableUnifiedWebViews
local fFlagTCUpdateProfileCTAButton = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagTCUpdateProfileCTAButton

local module28 = require("@luauforge/bundled/iCg")

local module29 = require("@luauforge/bundled/iCh")
local module30 = require("@luauforge/bundled/iCi")
local defineFastFlag2 = game:DefineFastFlag("DeeplinkTelemetryCounters", false)
local defineFastFlag3 = game:DefineFastFlag("CloseModalsWhenDeeplinking", false)

local defineFastFlag4 = game:DefineFastFlag("EnableExperienceInviteLinkTypeAttribution", false)
local defineFastString = game:DefineFastString("JoinCodePattern", ".*/join/([%w]+)")

local fFlagEnableSquadDeeplinkWithChatId = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableSquadDeeplinkWithChatId
local fFlagEnableAmpWizardDeepLink = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableAmpWizardDeepLink

local openAmpWizardContainer = if fFlagEnableAmpWizardDeepLink then require("@luauforge/bundled/eAG").OpenAmpWizardContainer else nil

local fFlagEnableDeepLinkHistoryWithModalAPI = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableDeepLinkHistoryWithModalAPI
local fFlagNavigationCallbackParam = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagNavigationCallbackParam
local fFlagUseNavigationSelectors = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUseNavigationSelectors

local fFlagStreamNotificationDropdownSingleOwner = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagStreamNotificationDropdownSingleOwner
local fFlagMomentsPostFeedbackM2 = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagMomentsPostFeedbackM2

local streamNotificationStore = require("@luauforge/bundled/fQd").StreamNotificationStore

local defineFastFlag5 = game:DefineFastFlag("EnableJoinLinkAttribution", false)
local simpleUrlDecode = require("@luauforge/bundled/abd").Utils.simpleUrlDecode
local v6 = module24.new(module20)
local StringUtilities = require(CorePackages.Packages.StringUtilities)
local parseQuery = StringUtilities.ParseQuery

local defineFastString2 = game:DefineFastString(
	"SocialCommsRestrictionsNamespace",
	"social/CommunicationRestrictions"
)

local defineFastString3 = game:DefineFastString(
	"EligibleForCommsAgeVerificationUpsellFeatureName",
	"EligibleForCommsAgeVerificationUpsell"
)

local module31 = require("@luauforge/bundled/iCj")
local module32 = require("@luauforge/bundled/eai")

local useSetDrawerVisible = if module32 then require("@luauforge/bundled/ivi").Hooks.useSetDrawerVisible else nil

local postAuthDeepLinkAvailableSignal = require("@game/CorePackages/Workspace/Packages/AuthCommon").EventReceivers.PostAuthDeepLinkAvailableSignal

local postAuthPendingLuaUrlAvailableSignal = require("@game/CorePackages/Workspace/Packages/AuthCommon").EventReceivers.PostAuthPendingLuaUrlAvailableSignal

local function getQueryParams(p2)
	local v7, v8 = unpack(string.split(simpleUrlDecode(p2), "?"))
	return (parseQuery(v8))
end

local function getFirstKeyValue(p2, p3)
	if p2 and p2[p3] then
		return p2[p3][1]
	end

	return nil
end

function LUAUWEAVE_MODULE_GLOBALS_iCa_getJoinCode(value)
	return (value:match(defineFastString))
end

local function getShareLinkType(value)
	local v7 = string.lower(value)

	for k, v8 in pairs(module27) do
		if v7:find("&type=" .. string.lower(v8)) then
			return k
		end

		local urlEncode = HttpService:UrlEncode("&type=" .. v8)

		local v9 = string.gsub(urlEncode, "%%", "%%%%")

		if v7:find((string.lower(v9))) then
			return k
		end
	end

	return nil
end

local function getScreenAndParams(list)
	local item = list[#list]
	return item.name, (Cryo.Dictionary.join(item.extraProps or {}, {
		detail = item.detail
	}))
end

local function getPagesSignature(list)
	if not list then
		return ""
	end

	local v7 = {}

	for i, item in ipairs(list) do
		for k, v8 in item do
			local v9 = if v8.name == module18.GameJoinCard then v8.userId else nil

			table.insert(v7, tostring(v8.name) .. "|" .. tostring(v8.detail) .. "|" .. tostring(v9))
		end

		table.insert(v7, "/")
	end

	return table.concat(v7, ",")
end

local function isRouteRootMatchByName(list, p2)
	if list then
		list = #list > 0 and (p2 and list[1].name == p2)
	end

	return list
end

local function isRouteMatchByName(list, p2)
	if module19 then
		if list then
			list = #list > 0 and (p2 and list[#list].name == p2)
		end
	elseif list then
		list = #list > 0 and (p2 and list[1].name == p2)
	end

	return list
end

local extended = Roact.Component:extend("DeepLinkEventReceiver")

function extended:UpdateConnection()
	local v7 = self.props.userLoggedOut and self.props.linking:getLastLuaURL()

	if v7 then
		local v8 = {}

		for k, v9 in v7:gmatch("([^&=?]-)=([^&=?]+)") do
			v8[k] = v9:gsub("+", " "):gsub("%%(%x%x)", function(p3)
				return (string.char((tonumber(p3, 16))))
			end)
		end

		if v8.friendshipSourceType == "profileshare" then
			self.props.socialProfileShareAnalytics.inviteePageLoad(v8.userId, "appSignIn")
		end
	end
end

function extended:navigate(value, p2)
	if module32 then
		self.props.setDrawerVisible(false)
	end

	if defineFastFlag3 then
		if fFlagStreamNotificationDropdownSingleOwner then
			streamNotificationStore.setActiveBellId(nil)
		end

		streamNotificationStore.setStreamPresented(false)
		self.props.CloseCentralOverlay()
	end

	local v7

	if fFlagSignalsNavP3cEvents then
		v7 = getLegacyNavigationStore(false).getHistory(false)
	else
		v7 = self.props.currentHistory
	end

	local fn

	if module22 then
		self.widgetNavigationVersion += 1

		if string.lower(value):match(module23) then
			local widgetNavigationVersion = self.widgetNavigationVersion
			local localUserId = self.props.localUserId
			local pagesSignature = getPagesSignature(v7)
			fn = function()
				local v8

				if fFlagSignalsNavP3cEvents then
					v8 = getLegacyNavigationStore(false).getHistory(false)
				else
					v8 = self.props.currentHistory
				end

				local v9 = not self.widgetNavigationDisposed

				if v9 then
					if
						self.widgetNavigationVersion == widgetNavigationVersion
						and self.props.localUserId == localUserId
					then
						v9 = getPagesSignature(v8) == pagesSignature
					else
						v9 = false
					end
				end

				return v9
			end
		end
	end

	local networking = self.props.networking
	local v8 = {
		socialProfileShareAnalytics = self.props.socialProfileShareAnalytics,
		shareLinksAnalytics = self.props.shareLinksAnalytics
	}

	local resolveLinkFromLinkId = self.props.ResolveLinkFromLinkId
	local resolveLinkFromLinkIdV2 = self.props.ResolveLinkFromLinkIdV2
	local closeCentralOverlay = self.props.CloseCentralOverlay

	local refreshProfilePlatformActionInfo = self.props.RefreshProfilePlatformActionInfo
	local v9

	if fFlagTCUpdateProfileCTAButton and module29 and refreshProfilePlatformActionInfo then
		local props = self.props

		v9 = function(p3)
			local v13 = if props.getWebViewSupport then props.getWebViewSupport() else nil
			local v14 = if props.getEnableProfileQrCode then props.getEnableProfileQrCode() else nil
			local v15 = if props.getCanRenderTransferOnProfile then props.getCanRenderTransferOnProfile() else nil

			local v16 = if props.getCanSeeChatTab then props.getCanSeeChatTab() else nil
			return refreshProfilePlatformActionInfo(p3, (module30(nil, {
				areWebViewsSupported = v13,
				isProfileQrCodeEnabled = v14,
				canRenderTransferInProfile = v15,
				canSeeChatTab = v16,
				isSelfView = props.localUserId ~= nil and tostring(p3) == tostring(props.localUserId) or nil
			})))
		end
	else
		v9 = refreshProfilePlatformActionInfo
	end

	local v10

	if type(p2) == "table" then
		v10 = p2
	else
		local v12 = {
			history = v7,
			isCurrentNavigation = fn,
			network = networking,
			analyticsImpls = v8,
			resolveLinkFromLinkId = resolveLinkFromLinkId,
			resolveLinkFromLinkIdV2 = resolveLinkFromLinkIdV2,
			launchGame = launchGame,
			closeCentralOverlay = closeCentralOverlay,
			showToast = 0,
			RefreshProfilePlatformActionInfo = 0
		}

		local v13 = if fFlagMomentsPostFeedbackM2 then self.props.SetReplaceableToastMessage else nil
		v12.showToast = v13

		if not fFlagTCUpdateProfileCTAButton then
			v9 = nil
		end

		v12.RefreshProfilePlatformActionInfo = v9
		v10 = v6:resolve(value, v12)
	end

	return module9.resolve(v10):andThen(function(list)
		if fn and not fn() then
			return
		end

		if type(list) == "table" and next(list) then
			local item = list[#list]

			if not getFFlagEnableUnifiedWebViews() and self.props.browserService then
				self.props.browserService:CloseBrowserWindow()
			end

			if module19 and p2 == nil then
				local avatarExperienceRoot = module18.AvatarExperienceRoot
				local v11

				if item then
					v11 = #item > 0 and (avatarExperienceRoot and item[1].name == avatarExperienceRoot)
				else
					v11 = item
				end

				if v11 and item[#item].name == module18.GameDetail then
					self.props.navigateDown(item[#item])
					return
				end
			end

			local avatarExperienceLandingPage = avatarScreen.AvatarExperienceLandingPage
			local v11

			if item then
				if #item > 0 then
					v11 = avatarExperienceLandingPage and item[1].name == avatarExperienceLandingPage
				else
					v11 = false
				end
			else
				v11 = item
			end

			if v11 then
				local screenAndParams, v12 = getScreenAndParams(item)
				self.props.NavigateIntoAvatarExperience(screenAndParams, v12, true)
			else
				if module21 and #item > 0 and item[#item].name == module18.Chat then
					self.navigateIntoChat(getScreenAndParams(item))
					return
				end

				if not module21 then
					local chat = module18.Chat
					local v12

					if module19 then
						v12 = if item then #item > 0 and (chat and item[#item].name == chat) else item
					else
						v12 = if item then #item > 0 and (chat and item[1].name == chat) else item
					end

					if v12 then
						self.navigateIntoChat(getScreenAndParams(item))
						return
					end
				end

				local squadLobby = module18.SquadLobby
				local v12

				if module19 then
					v12 = if item then #item > 0 and (squadLobby and item[#item].name == squadLobby) else item
				else
					v12 = if item then #item > 0 and (squadLobby and item[1].name == squadLobby) else item
				end

				if v12 then
					self.navigateIntoSquadLobbyIfExists(getScreenAndParams(item))
					return
				end

				local fae = module18.FAE
				local v13

				if module19 then
					v13 = if item then #item > 0 and (fae and item[#item].name == fae) else item
				else
					v13 = if item then #item > 0 and (fae and item[1].name == fae) else item
				end

				if v13 then
					self.navigateIntoFAE(getScreenAndParams(item))
					return
				end

				local faeUpsellOverlay = module18.FAEUpsellOverlay
				local v14

				if module19 then
					if item then
						v14 = #item > 0 and (faeUpsellOverlay and item[#item].name == faeUpsellOverlay)
					else
						v14 = item
					end
				elseif item then
					v14 = #item > 0 and (faeUpsellOverlay and item[1].name == faeUpsellOverlay)
				else
					v14 = item
				end

				if v14 then
					self.showFAEUpsellOverlay(getScreenAndParams(item))
					return
				end

				if fFlagEnableAmpWizardDeepLink then
					local ampWizardContainer = module18.AmpWizardContainer
					local v15

					if module19 then
						if item then
							v15 = #item > 0
								and (ampWizardContainer and item[#item].name == ampWizardContainer)
						else
							v15 = item
						end
					elseif item then
						v15 = #item > 0 and (ampWizardContainer and item[1].name == ampWizardContainer)
					else
						v15 = item
					end

					if v15 then
						self.navigateIntoAmpWizard(getScreenAndParams(item))
						return
					end
				end

				if fFlagEnableAmpV2Wizard then
					local ampV2Wizard = module18.AmpV2Wizard
					local v15

					if module19 then
						v15 = if item then #item > 0 and (ampV2Wizard and item[#item].name == ampV2Wizard) else item
					else
						v15 = if item then #item > 0 and (ampV2Wizard and item[1].name == ampV2Wizard) else item
					end

					if v15 then
						local screenAndParams, v16 = getScreenAndParams(item)
						self.props.NavigateIntoOdpFlow(v16)
						return
					end
				end

				local v15 = item[#item]

				local extraProps = v15 and v15.extraProps

				if v15 and v15.name == module18.SearchPage and extraProps then
					self.props.SetSearchType(v15.detail, extraProps.searchType)
					self.props.SetSearchParameters(v15.detail, {
						searchKeyword = extraProps.searchKeyword,
						isKeywordSuggestionEnabled = true
					})
				end

				self.props.ResetNavigationHistory(list)
			end
		end
	end)
end

function extended:logPendingLink(p3, p4)
	local appAnalytics = self.props.appAnalytics
	local v7, v8 = unpack(string.split(simpleUrlDecode(p3), "?"))
	local v9 = parseQuery(v8)

	local v10 = if v9 and v9.stamp then v9.stamp[1] else nil

	local shareLinkType = getShareLinkType(p3)

	local v11 = if defineFastFlag5 then LUAUWEAVE_MODULE_GLOBALS_iCa_getJoinCode(p3) else nil

	appAnalytics.EventStream:setRBXEventStream("deepLinkEventReceiver", "PendingDeepLinkProcessed", {
		attributionUrl = p4,
		shareLinkType = shareLinkType,
		stamp = v10,
		url = p3,
		userDidLogIn = self.loginTracking.userDidLogIn,
		userDidSignUp = self.loginTracking.userDidSignUp
	})

	local v12 = self.loginTracking.userDidLogIn and "PendingLinkAfterLogin"
		or self.loginTracking.userDidSignUp and "PendingLinkAfterSignUp"
		or "PendingLink"
	local v13 = defineFastFlag4 and shareLinkType == "ExperienceInviteLinkType"

	if
		shareLinkType ~= nil
		and v12 == "PendingLinkAfterSignUp"
		and (shareLinkType == module27.ExperienceAffiliate or v13)
		and getFFlagEnableAffiliateLinksQualifiedSignUpTracking()
	then
		local networking = self.props.networking
		local v14 = if v9 and v9.code then v9.code[1] else nil

		local v15 = module27.ExperienceAffiliate

		if shareLinkType == "ExperienceInviteLinkType" then
			v15 = module27.ExperienceInviteLinkType
		end

		qualifiedSignUpAttribution.attribute(networking, v14, p3, v15)
	end

	if v11 ~= nil and v12 == "PendingLinkAfterSignUp" and defineFastFlag5 then
		local networking = self.props.networking
		qualifiedSignUpAttribution.attributeJoinLink(networking, p3, v11)
	end

	appAnalytics.Diag:reportCounter(v12, 1)

	if shareLinkType ~= nil then
		local v14 = v12 .. shareLinkType
		appAnalytics.Diag:reportCounter(v14, 1)
	end
end

function extended:logProcessedLink(p3, p4)
	local appAnalytics = self.props.appAnalytics
	local sessionService = self.props.sessionService

	local userDidLogIn = self.loginTracking.userDidLogIn
	local userDidSignUp = self.loginTracking.userDidSignUp
	local v7, v8 = unpack(string.split(simpleUrlDecode(p3), "?"))
	local v9 = parseQuery(v8)

	local shareLinkType = getShareLinkType(p3)
	local v10 = if v9 and v9.stamp then v9.stamp[1] else nil
	local v11 = if v9 and v9.utm then v9.utm[1] else nil

	local v12 = LUAUWEAVE_MODULE_GLOBALS_iCa_getJoinCode(p3)

	local rootSID = sessionService:GetRootSID()

	appAnalytics.EventStream:setRBXEventStream("deepLinkEventReceiver", "DeepLinkProcessed", {
		attributionUrl = p4,
		sessionId = rootSID,
		shareLinkType = shareLinkType,
		stamp = v10,
		url = p3,
		utm = v11,
		userDidLogIn = self.loginTracking.userDidLogIn,
		userDidSignUp = self.loginTracking.userDidSignUp
	})

	if shareLinkType == module27.ExperienceAffiliate and not userDidSignUp then
		local networking = self.props.networking
		local v13 = if v9 and v9.code then v9.code[1] else nil

		local experienceAffiliate = module27.ExperienceAffiliate
		authenticatedVisitAttribution.attribute(networking, v13, p3, experienceAffiliate, userDidLogIn)
	end

	if v12 ~= nil and not userDidSignUp then
		local networking = self.props.networking
		authenticatedVisitAttribution.attributeJoinLink(networking, p3, v12, userDidLogIn)
	end

	if defineFastFlag2 then
		default:logRobloxTelemetryCounter({
			eventName = "DeeplinkProcessed",
			backends = { default.TelemetryBackends.RobloxTelemetryCounter }
		}, 1, { url = p3, attributionUrl = p4, shareLinkType = shareLinkType })
	end
end

function extended:init()
	if module22 then
		self.widgetNavigationVersion = 0
		self.widgetNavigationDisposed = false
	end

	self.loginTracking = { userDidLogIn = false, userDidSignUp = false }

	if fFlagEnableDeepLinkHistoryWithModalAPI then
		self.deepLinkLuaHandlerStatusStore = module.DeepLinkLuaReceiverStatusStore(false)
	end

	if fFlagSignalsNavP3cEvents then
		function self.processPendingDeepLink()
			if self.pendingDeepLinkUrl then
				local pendingDeepLinkUrl = self.pendingDeepLinkUrl
				local pendingResolvedHistory = self.pendingResolvedHistory
				self.pendingDeepLinkUrl = nil
				self.pendingResolvedHistory = nil
				default:logRobloxTelemetryCounter(
					telemetryConfigs.DeepLinkProcessedAfterNavigationUnlockConfig,
					1
				)

				self:navigate(pendingDeepLinkUrl, pendingResolvedHistory)
			end
		end
	end

	self:UpdateConnection()

	local function onPostAuthDeepLink(data)
		if module22 then
			self.widgetNavigationVersion += 1
		end

		local v7 = fFlagNavigationCallbackParam and data.isInAppReturn == true

		if not v7 and fFlagEnableDeepLinkHistoryWithModalAPI then
			self.deepLinkLuaHandlerStatusStore.setLastDetectedPostAuthUrl(data.url)
		end

		if not v7 then
			self:logProcessedLink(data.url, data.attributionUrl)
		end

		local v8

		if fFlagSignalsNavPendingLock then
			v8 = appNavigationRegistry.isNavigationLocked(false)
		elseif fFlagSignalsNavP3cEvents then
			v8 = v5.getIsNavigating(false)
		else
			v8 = self.props.navigationLocked
		end

		if module31 and v8 then
			self.pendingDeepLinkUrl = data.url
			local v9 = self
			local v10 = if v7 then data.resolvedHistory else nil
			v9.pendingResolvedHistory = v10

			default:logRobloxTelemetryCounter(telemetryConfigs.DeepLinkPendingDueToNavigationLockConfig, 1)
		else
			if fFlagSignalsNavP3cEvents then
				self.pendingDeepLinkUrl = nil
				self.pendingResolvedHistory = nil
			end

			local url = data.url
			local v10 = if v7 then data.resolvedHistory else nil
			self:navigate(url, v10)
		end

		if defineFastFlag and not v7 then
			self.props.loggingProtocol:logEvent("deeplink_navigation_begin")
		end
	end

	if fFlagSignalsNavP3cEvents or module22 then
		self.onPostAuthDeepLink = onPostAuthDeepLink
	else
		postAuthDeepLinkAvailableSignal:connect(onPostAuthDeepLink)
	end

	postAuthPendingLuaUrlAvailableSignal:connect(function(p2)
		self:logPendingLink(p2.url, p2.attributionUrl)
	end)

	function self.navigateIntoChat(p2, p3)
		if not (self.props.getCanSeeChatTab and self.props.getCanSeeChatTab()) then
			return
		end

		local entryPoint = p3 and p3.entryPoint
		self.props.EnteredChatFromEntryPoint(entryPoint)

		local detail = p3 and p3.detail
		self.props.NavigateIntoChat({ conversationId = detail }, true)
	end

	function self.navigateIntoSquadLobbyIfExists(p2, p3)
		if not (self.props.getCanSeeChatTab and self.props.getCanSeeChatTab()) then
			return
		end

		local detail = p3 and p3.detail
		local v7 = if fFlagEnableSquadDeeplinkWithChatId then p3 and p3.conversationId else nil
		self.props.NavigateIntoSquadLobbyIfExists({
			partyId = detail,
			conversationId = v7
		}, true)
	end
	function self.navigateIntoFAE(p2, p3)
		self.props.NavigateIntoFAE(p3.source)
	end

	function self.showFAEUpsellOverlay(p2, p3)
		self.props.ShowFAEUpsellOverlay(p3.source, p3.isPhase2)
	end

	if fFlagEnableAmpWizardDeepLink then
		function self.navigateIntoAmpWizard(p2, p3)
			self.props.NavigateIntoAmpWizard(p3)
		end
	end
end

function extended.render(p2) end

if fFlagSignalsNavP3cEvents or module22 then
	function extended:didMount()
		self.postAuthDeepLinkConnection = postAuthDeepLinkAvailableSignal:connect(self.onPostAuthDeepLink)

		if module22 and fFlagSignalsNavP3cEvents then
			local v7 = getPagesSignature(getLegacyNavigationStore(false).getHistory(false))
			self._widgetNavigationEffect = Signals.createEffect(function(p2)
				local pagesSignature = getPagesSignature(getLegacyNavigationStore(false).getHistory(p2))

				if pagesSignature ~= v7 then
					self.widgetNavigationVersion += 1
					v7 = pagesSignature
				end
			end)
		end

		if not fFlagSignalsNavP3cEvents then
			return
		end

		self._navigationUnlockEffect = Signals.createEffect(function(p2)
			local v7

			if fFlagSignalsNavPendingLock then
				v7 = appNavigationRegistry.isNavigationLocked(p2)
			else
				v7 = v5.getIsNavigating(p2)
			end

			if not v7 and self.pendingDeepLinkUrl then
				task.defer(function()
					if self._navigationUnlockEffect ~= nil then
						local v8

						if fFlagSignalsNavPendingLock then
							v8 = appNavigationRegistry.isNavigationLocked(false)
						else
							v8 = v5.getIsNavigating(false)
						end

						if not v8 then
							self.processPendingDeepLink()
						end
					end
				end)
			end
		end)
	end
end

function extended:didUpdate(data)
	if
		module22
		and (data.localUserId ~= self.props.localUserId or data.userLoggedOut ~= self.props.userLoggedOut or not fFlagSignalsNavP3cEvents and getPagesSignature(data.currentHistory) ~= getPagesSignature(self.props.currentHistory))
	then
		self.widgetNavigationVersion += 1
	end

	if data.userLoggedOut ~= self.props.userLoggedOut and not self.props.userLoggedOut then
		self.loginTracking.userDidLogIn = self.props.launchContext == module26.Login
		self.loginTracking.userDidSignUp = self.props.launchContext == module26.SignUp
	end

	self:UpdateConnection()

	if
		module31
		and not fFlagSignalsNavP3cEvents
		and data.navigationLocked
		and not self.props.navigationLocked
		and self.pendingDeepLinkUrl
	then
		local pendingDeepLinkUrl = self.pendingDeepLinkUrl
		local pendingResolvedHistory = self.pendingResolvedHistory
		self.pendingDeepLinkUrl = nil
		self.pendingResolvedHistory = nil

		default:logRobloxTelemetryCounter(telemetryConfigs.DeepLinkProcessedAfterNavigationUnlockConfig, 1)

		self:navigate(pendingDeepLinkUrl, pendingResolvedHistory)
	end
end

function extended:willUnmount()
	if module22 then
		self.widgetNavigationDisposed = true

		if self._widgetNavigationEffect then
			self._widgetNavigationEffect()
			self._widgetNavigationEffect = nil
		end
	end

	if fFlagSignalsNavP3cEvents and self._navigationUnlockEffect ~= nil then
		self._navigationUnlockEffect()
		self._navigationUnlockEffect = nil
	end

	self.props.linking:stopListeningForLuaURLs()

	if fFlagSignalsNavP3cEvents then
		self.pendingDeepLinkUrl = nil
		self.pendingResolvedHistory = nil
	end

	if fFlagSignalsNavP3cEvents or module22 then
		self.postAuthDeepLinkConnection:disconnect()
	end
end

local v7 = RoactRodux.connect(function(data, p2)
	local name = if data.Users[data.LocalUserId] then data.Users[data.LocalUserId].name else nil
	local v9

	if not fFlagSignalsNavP3cEvents then
		if fFlagUseNavigationSelectors then
			v9 = selectors.selectLegacyHistory(data)
		else
			v9 = data.Navigation.history
		end
	end

	local v8 = {
		currentHistory = v9,
		launchContext = data.LaunchContext,
		userLoggedOut = 0,
		username = 0,
		navigationLocked = 0,
		localUserId = 0
	}

	local v10 = if not fFlagUseSignalsForAuthenticationStatus then data.AuthenticationStatus.status == module4.LOGGED_OUT else nil
	v8.userLoggedOut = v10

	v8.username = name
	local v11

	if not fFlagSignalsNavP3cEvents then
		if fFlagUseNavigationSelectors then
			v11 = selectors.selectNavigationLocked(data)
		else
			v11 = data.Navigation.lockNavigationActions
		end
	end

	v8.navigationLocked = v11

	local v12 = if module29 or module22 then data.LocalUserId else nil
	v8.localUserId = v12
	return v8
end, function(callback)
	return {
		RefreshProfilePlatformActionInfo = fFlagTCUpdateProfileCTAButton and function(p2, p3)
			return callback(module28(p2, p3))
		end or nil,
		CloseCentralOverlay = function()
			return callback(module3())
		end,
		SetReplaceableToastMessage = function(p2, p3)
			return callback(require("@luauforge/bundled/iCk")(p2, p3))
		end,
		EnteredChatFromEntryPoint = function(p2)
			return callback(module17(p2))
		end,
		NavigateIntoAvatarExperience = function(p2, p3, p4)
			return callback(module6(p2, p3, p4))
		end,
		navigateDown = function(p2)
			if fFlagSignalsNavP3Dispatch then
				return navigationCommands.down(navigationCommands.fromLegacyPage(p2), true)
			end

			return callback(module5(p2, true))
		end,
		NavigateIntoChat = function(p2, p3)
			return callback(module7(p2, p3))
		end,
		NavigateIntoSquadLobbyIfExists = function(p2, p3)
			return callback(module8(p2, p3))
		end,
		NavigateIntoFAE = function(value)
			local function fn()
				if fFlagSignalsNavP3Dispatch then
					navigationCommands.back()
				else
					callback(navigateBack())
				end
			end
			return callback(startFacialAgeEstimation(
				socialUpsellType.FacialAgeEstimation .. (value or ""),
				fn,
				fn,
				value
			))
		end,
		NavigateIntoOdpFlow = function(p2)
			return callback(module2.openOdpFlowHandoff(p2))
		end,
		ShowFAEUpsellOverlay = function(value, p2)
			if ampApiProvider.upsellFeatureAccess(defineFastString3, {}, defineFastString2).access == accessResponseEnum.Granted then
				callback(showFAESocialUpsellOverlay({
					entryPointEventCtx = socialUpsellType.FacialAgeEstimation .. (value or ""),
					upsellEntrySurface = value or "",
					upsellEntryComponent = upsellComponent.PushNotifUI,
					p2
				}))
			end
		end,
		NavigateIntoAmpWizard = fFlagEnableAmpWizardDeepLink and function(data)
			return callback(openAmpWizardContainer(
				data.featureName,
				function() end,
				nil,
				data.entryPointEventCtx,
				nil,
				data.nameSpace,
				nil,
				{ returnPage = data.returnPage, targetUserId = data.targetUserId }
			))
		end or nil,
		SetSearchParameters = function(p2, p3)
			return callback(module11(p2, p3))
		end,
		SetSearchType = function(p2, p3)
			return callback(ReceivedUserInviteStatus(p2, p3))
		end,
		ResetNavigationHistory = function(p2)
			return callback(module10(nil, p2))
		end,
		ResolveLinkFromLinkId = function(p2, p3)
			return callback(module25.ShareLinksNetworking.ResolveLinkFromLinkId.API({
				linkId = p2,
				linkType = p3
			}))
		end,
		ResolveLinkFromLinkIdV2 = function(p2, p3)
			return callback(module25.ShareLinksNetworking.ResolveLinkFromLinkIdV2.API({
				linkId = p2,
				skipFilterCheck = p3
			}))
		end
	}
end)(extended)

if fFlagUseSignalsForAuthenticationStatus then
	local React = require(CorePackages.Packages.React)

	local v8 = v7
	v7 = React.memo(function(p2)
		local v10 = if fFlagUseSignalsForAuthenticationStatus then useSignalState(getAuthenticationStatusStore(false).getStatus) == module4.LOGGED_OUT else nil
		return Roact.createElement(v8, Cryo.Dictionary.union(p2, { userLoggedOut = v10 }))
	end)
end

local v8 = universalAppPolicy.connect(function(data)
	local v9 = {
		getCanSeeChatTab = data.getCanSeeChatTab,
		getWebViewSupport = 0,
		getEnableProfileQrCode = 0,
		getCanRenderTransferOnProfile = 0
	}

	local v10 = if module29 then data.getWebViewSupport else nil
	v9.getWebViewSupport = v10

	local v11 = if module29 then data.getEnableProfileQrCode else nil
	v9.getEnableProfileQrCode = v11

	local v12 = if module29 then data.getCanRenderTransferOnProfile else nil
	v9.getCanRenderTransferOnProfile = v12
	return v9
end)(v7)

local connect = roactServices.connect

if getFFlagEnableUnifiedWebViews() then
	appBrowserService = nil
end

local v10 = connect({
	appAnalytics = module13,
	browserService = appBrowserService,
	linking = appLinking,
	loggingProtocol = appLogging,
	networking = module14,
	sessionService = appSessionService,
	shareLinksAnalytics = module15,
	socialProfileShareAnalytics = module16
})(v8)

local function fn(p2)
	local v11 = useSetDrawerVisible()
	local joined = Cryo.Dictionary.join(p2, { setDrawerVisible = v11 })

	return Roact.createElement(v10, joined)
end

if module32 then
	return fn
end

return v10
