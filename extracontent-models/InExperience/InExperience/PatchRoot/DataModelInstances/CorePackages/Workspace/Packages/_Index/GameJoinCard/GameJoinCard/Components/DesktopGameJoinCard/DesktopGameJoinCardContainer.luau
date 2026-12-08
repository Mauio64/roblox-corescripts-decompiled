local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local parent = GameJoinCard.Parent
local HttpService = game:GetService("HttpService")
local React = require(parent.React)
local Foundation = require(parent.Foundation)
local Responsive = require(parent.Responsive)
local GameDetail = require(parent.GameDetail)
local DataHydration = require(parent.DataHydration)
local UserCtaCommon = require(parent.UserCtaCommon)
local UserCtaAction = UserCtaCommon.Enums.UserCtaAction
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local SocialCommon = require(parent.SocialCommon)
local ChatEntryPointNames = SocialCommon.Enums.ChatEntryPointNames
local EnteredChatFromEntryPoint = SocialCommon.Actions.EnteredChatFromEntryPoint
local DiscoveryAnalytics = require(parent.DiscoveryAnalytics)
local SocialExperienceJoin = require(parent.SocialExperienceJoin)
local gamePlayIntent = DiscoveryAnalytics.Events.gamePlayIntent
local gameDetailReferral = DiscoveryAnalytics.Events.gameDetailReferral
local PeopleListInHomePage = DiscoveryAnalytics.Constants.Context.PeopleListInHomePage
local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local NotificationType = RobloxAppEnums.NotificationType

local RoactServiceTags = require(parent.RoactServiceTags)
local AppEventIngestService = RoactServiceTags.AppEventIngestService
local AppSessionService = RoactServiceTags.AppSessionService
local AppGuiService = RoactServiceTags.AppGuiService
local RobloxAppSessionization = require(parent.RobloxAppSessionization)
local SetGamePlaySession = RobloxAppSessionization.SetGamePlaySession
local RobloxAppSessionization2 = require(parent.RobloxAppSessionization)
local SessionType = RobloxAppSessionization2.SessionType
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useRoactService = RobloxAppHooks.useRoactService
local useDeviceType = RobloxAppHooks.useDeviceType
local ContentProvider = game:GetService("ContentProvider")
local DesktopGameJoinCard = require(script.Parent.DesktopGameJoinCard)
local GamepadJoinFocusBehavior = require(script.Parent.GamepadJoinFocusBehavior)
local OpenGameDetails = GameDetail.OpenGameDetails

local Navigation = require(parent.Navigation)
local useNavigation = Navigation.useNavigation
local Navigation2 = require(parent.Navigation)
local useNavigationFocus = Navigation2.useNavigationFocus
local RoactUtils = require(parent.RoactUtils)
local Hooks = RoactUtils.Hooks
local dependencyArray = Hooks.dependencyArray
local useDispatch = Hooks.RoactRodux.useDispatch
local getRbxThumb = Foundation.Utility.getRbxThumb
local ThumbnailType = Foundation.Enums.ThumbnailType
local ThumbnailSize = Foundation.Enums.ThumbnailSize

local useJoinUserInExperience = SocialExperienceJoin.useJoinUserInExperience
local usePreferredInput = Responsive.usePreferredInput
local UniversalAppPolicy = require(parent.UniversalAppPolicy)
local useAppPolicy = UniversalAppPolicy.useAppPolicy

local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local useAppFocusRoot = FocusNavigationUtils.useAppFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum

local SharedFlags = require(parent.SharedFlags)
local FFlagDesktopGameJoinCardGamepadSupport = SharedFlags.FFlagDesktopGameJoinCardGamepadSupport
local FFlagConsoleOpenGameJoinCard = SharedFlags.FFlagConsoleOpenGameJoinCard
local FFlagEnableSplitPane = SharedFlags.FFlagEnableSplitPane
local FFlagEnableOnScreenAPIIntegration = SharedFlags.FFlagEnableOnScreenAPIIntegration
local FFlagGameJoinCardAnalyticsCardId = SharedFlags.FFlagGameJoinCardAnalyticsCardId
local fFlagSocialCarouselInGameTileInstantJoin = SharedFlags.FFlagSocialCarouselInGameTileInstantJoin
	or SharedFlags.FFlagSocialCarouselInGameTextInstantJoin
local FFlagJoinabilityCTARefactor = SharedFlags.FFlagJoinabilityCTARefactor
local FFlagSocialPlayIarcRatingLogo_DEV = SharedFlags.FFlagSocialPlayIarcRatingLogo_DEV
local FFlagJoinUserCTAsIxpEnabled = SharedFlags.FFlagJoinUserCTAsIxpEnabled
local FStringJoinUserCTAsIxpLayer = SharedFlags.FStringJoinUserCTAsIxpLayer
local FFlagCoplayHistoryGameJoinCard = SharedFlags.FFlagCoplayHistoryGameJoinCard
local ixpServiceWrapper

if FFlagJoinUserCTAsIxpEnabled then
	local IXPServiceWrapper = require(parent.IXPServiceWrapper)
	ixpServiceWrapper = IXPServiceWrapper.IXPServiceWrapper
else
	ixpServiceWrapper = nil
end

local FFlagGameJoinCardChatEntryPoint = require(GameJoinCard.Flags.FFlagGameJoinCardChatEntryPoint)
local useIsRouteOnScreen

if FFlagEnableOnScreenAPIIntegration then
	local RobloxAppNavigation = require(parent.RobloxAppNavigation)
	useIsRouteOnScreen = RobloxAppNavigation.useIsRouteOnScreen
else
	useIsRouteOnScreen = nil
end

local getPlatformFriendsService = require(GameJoinCard.Utils.getPlatformFriendsService)

local AnalyticsConstants = require(script.Parent.Parent.Parent.Analytics.AnalyticsConstants)
local GameJoinCardButtonAction = AnalyticsConstants.GameJoinCardButtonAction
local GameJoinCardSurface = AnalyticsConstants.GameJoinCardSurface
local viewEDPsourceValues = AnalyticsConstants.viewEDPsourceValues
local viewProfileSourceValues = AnalyticsConstants.viewProfileSourceValues
local useGameJoinCardAnalytics = require(script.Parent.Parent.Parent.Analytics.useGameJoinCardAnalytics)
local useAgeCheckUpsellAnalytics = require(script.Parent.Parent.Parent.Analytics.useAgeCheckUpsellAnalytics)
local useAgeCheckCompletionLogger = useAgeCheckUpsellAnalytics.useAgeCheckCompletionLogger
local useAgeCheckPressLogger = useAgeCheckUpsellAnalytics.useAgeCheckPressLogger
local Actions = require(GameJoinCard.Components.Actions)
local containsAction = require(GameJoinCard.Components.Actions.containsAction)
local useJoinUserActions = require(GameJoinCard.Hooks.useJoinUserActions)
local useExperienceDetails

if FFlagCoplayHistoryGameJoinCard then
	useExperienceDetails = require(GameJoinCard.Hooks.useExperienceDetails)
else
	useExperienceDetails = nil
end

local resolveGameJoinCardUniverse = require(GameJoinCard.Utils.resolveGameJoinCardUniverse)
local UniverseSource = require(GameJoinCard.Enums.UniverseSource)

local useLogActionsResolveTime = require(GameJoinCard.Telemetry.useLogActionsResolveTime)

local DataStatus = DataHydration.DataStatus

local function DesktopGameJoinCardContainer(props)
	local dispatch = useDispatch()
	local navigation = useNavigation()
	local v

	if FFlagEnableOnScreenAPIIntegration then
		v = useIsRouteOnScreen()
	else
		v = useNavigationFocus() ~= false
	end

	local state, setState

	if FFlagGameJoinCardAnalyticsCardId then
		state, setState = React.useState(nil)
	else
		state = nil
		setState = nil
	end

	local layoutOrder = props.layoutOrder
	local playerName = props.playerName
	local platformName = props.platformName
	local presence = props.presence
	local universeId = tostring(presence.universeId)
	local source

	if FFlagCoplayHistoryGameJoinCard then
		local gameJoinCardUniverse = resolveGameJoinCardUniverse(
			props.isCoplayInviteCard,
			props.universeId,
			presence.userPresenceType,
			presence.universeId
		)

		universeId = gameJoinCardUniverse.universeId
		source = gameJoinCardUniverse.source
	end

	local experienceName = presence.lastLocation
	local isLoading = nil
	local rootPlaceId

	if FFlagCoplayHistoryGameJoinCard then
		rootPlaceId = presence.rootPlaceId
	else
		rootPlaceId = nil
	end

	if FFlagCoplayHistoryGameJoinCard then
		local v2

		if source == UniverseSource.Coplay then
			v2 = universeId
		end

		local v3 = useExperienceDetails(v2)

		if source == UniverseSource.Coplay then
			experienceName = v3.name or ""
			isLoading = v3.isLoading
			rootPlaceId = v3.rootPlaceId
		end
	end

	local gameIconUrl = React.useMemo(function()
		return getRbxThumb(ThumbnailType.GameIcon, universeId, ThumbnailSize.Small)
	end, { universeId })
	local state2, setState2 = React.useState(Enum.AssetFetchStatus.None)
	React.useEffect(function()
		setState2(ContentProvider:GetAssetFetchStatus(gameIconUrl))
	end, { gameIconUrl })
	React.useEffect(function()
		local connection = ContentProvider:GetAssetFetchStatusChangedSignal(gameIconUrl):Connect(setState2)
		return function()
			connection:Disconnect()
		end
	end, { gameIconUrl })
	local v2

	if fFlagSocialCarouselInGameTileInstantJoin and props.experienceUtilities then
		v2 = props.experienceUtilities
	else
		v2 = useJoinUserInExperience(props.userId, {
			isHomePageCarousel = true,
			homepageCarouselAbsolutePosition = props.homepageCarouselAbsolutePosition,
			presence = props.presence,
			onAgeCheckCompletion = useAgeCheckCompletionLogger(universeId)
		})
	end

	local v3 = {
		userId = props.userId,
		universeId = universeId,
		absolutePosition = props.homepageCarouselAbsolutePosition,
		joinGameCardId = 0,
		joinAgeCheckUpsellFlow = 0
	}
	local joinGameCardId

	if FFlagGameJoinCardAnalyticsCardId then
		joinGameCardId = state
	end

	v3.joinGameCardId = joinGameCardId
	v3.joinAgeCheckUpsellFlow = v2.joinAgeCheckUpsellFlow
	local onAgeCheckPressed = useAgeCheckPressLogger(v3)
	local v4, v5, localized

	if FFlagJoinabilityCTARefactor then
		local formatted = `{tostring(presence.userPresenceType)}:{tostring(presence.universeId)}:{tostring(presence.placeId)}:{tostring(presence.rootPlaceId)}:{tostring(v2.ageCheckRequired)}`

		local userId = props.userId
		local v6 = props.isOpen == true and v
		v4, v5 = useJoinUserActions(userId, v6, formatted)
		localized = useLocalization(Actions.TextKeys)
	end

	local v6

	if FFlagJoinabilityCTARefactor then
		v6 = v5
	end

	useLogActionsResolveTime(v6, props.isOpen == true and v, GameJoinCardSurface.Desktop)
	local v7

	if FFlagJoinabilityCTARefactor then
		if v5 == DataStatus.Ready then
			v7 = containsAction(v4, UserCtaAction.UnlockExperience)
		else
			v7 = false
		end
	else
		v7 = v2.ageCheckRequired == true
	end

	local ref = React.useRef(false)
	local useEffect = React.useEffect
	local function fn()
		local current = props.isOpen == true and v

		if current and not ref.current then
			local joinGameCardId2

			if FFlagGameJoinCardAnalyticsCardId then
				joinGameCardId2 = HttpService:GenerateGUID(false)
			end

			if FFlagGameJoinCardAnalyticsCardId then
				setState(joinGameCardId2)
			end

			if FFlagJoinUserCTAsIxpEnabled then
				ixpServiceWrapper:LogFlagLinkedUserLayerExposure(FStringJoinUserCTAsIxpLayer)
			end

			local v8

			if FFlagCoplayHistoryGameJoinCard then
				v8 = universeId
			else
				v8 = props.presence.universeId
			end

			local logGameJoinCardPageLoaded = useGameJoinCardAnalytics.logGameJoinCardPageLoaded
			local v9 = {
				friendId = props.userId,
				universeId = 0,
				absolutePosition = 0,
				joinGameCardId = 0
			}
			local universeId2

			if not (v8 == nil or tostring(v8) == "") then
				universeId2 = tostring(v8)
			end

			v9.universeId = universeId2

			v9.absolutePosition = props.homepageCarouselAbsolutePosition

			if not FFlagGameJoinCardAnalyticsCardId then
				joinGameCardId2 = nil
			end

			v9.joinGameCardId = joinGameCardId2
			logGameJoinCardPageLoaded(v9)
		end

		ref.current = current
	end

	local isOpen = props.isOpen

	local userId = props.userId
	local presence2 = props.presence
	local homepageCarouselAbsolutePosition = props.homepageCarouselAbsolutePosition
	local v8

	if FFlagCoplayHistoryGameJoinCard then
		v8 = universeId
	end

	useEffect(fn, dependencyArray(isOpen, v, userId, presence2, homepageCarouselAbsolutePosition, v8))

	React.useEffect(function()
		if props.isOpen and not v then
			props.onClose()
		end
	end, dependencyArray(v, props))

	React.useEffect(function()
		if not (props.isOpen and v and v7) then
			return
		end

		local logJoinCardAgeCheckUpsellImpression = useGameJoinCardAnalytics.logJoinCardAgeCheckUpsellImpression
		local universeId2

		if universeId ~= "" then
			universeId2 = universeId
		end

		logJoinCardAgeCheckUpsellImpression({ universeId = universeId2 })
	end, dependencyArray(props.isOpen, v, v7, universeId))

	local isLoading2 = universeId == ""
		or experienceName == nil
		or experienceName == ""
		or state2 == Enum.AssetFetchStatus.Loading

	if FFlagCoplayHistoryGameJoinCard and source == UniverseSource.Coplay then
		isLoading2 = universeId == "" or isLoading == true or state2 == Enum.AssetFetchStatus.Loading
	end

	local v9 = usePreferredInput()
	local v10

	if FFlagDesktopGameJoinCardGamepadSupport then
		v10 = useDeviceType()
	end

	local isConsole

	if v9 == Responsive.Input.Directional then
		isConsole = not FFlagDesktopGameJoinCardGamepadSupport or v10 ~= RobloxAppEnums.DeviceType.Desktop
	else
		isConsole = false
	end

	if props.isConsole ~= nil then
		isConsole = props.isConsole
	end

	local platformProfileId = props.platformProfileId
	local onPlatformProfilePressed = React.useCallback(function()
		if getPlatformFriendsService == nil or platformProfileId == nil or platformProfileId == "" then
			return
		end

		getPlatformFriendsService:ShowProfile(platformProfileId)
	end, { platformProfileId })

	local v11 = useAppFocusRoot({
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
		isAutoFocusRoot = false,
		isFocusable = props.isFocused == true and v
	})

	local ref2 = React.useRef(nil)
	local v12 = ((not FFlagDesktopGameJoinCardGamepadSupport or isConsole) and true or false)
		and not (FFlagConsoleOpenGameJoinCard and isConsole)
	local focusRootRef = React.useCallback(function(current)
		ref2.current = current

		if v11 and v12 then
			v11(current)
		end

		if props.onCardGuiObjectChanged then
			props.onCardGuiObjectChanged(current)
		end
	end, { v11, props.onCardGuiObjectChanged, v12 })

	local eventIngest = useRoactService(AppEventIngestService)
	local v13 = useRoactService(AppSessionService)
	local guiService = useRoactService(AppGuiService)

	local v14 = useAppPolicy(function(p)
		return p.getCanUsePlatformChat()
	end)
	local areActionsLoading, joinCardActions

	if FFlagJoinabilityCTARefactor then
		areActionsLoading = v5 == DataStatus.NotReady
		joinCardActions = {}

		if v5 == DataStatus.Ready and localized ~= nil then
			local resolveJoinCardActions = Actions.resolveJoinCardActions
			local v15 = {
				localized = localized,
				userId = props.userId,
				telemetry = 0,
				presence = 0,
				experience = 0,
				eventIngest = 0,
				dispatch = 0,
				guiService = 0,
				navigation = 0,
				joinAgeCheckUpsellFlow = 0
			}
			local universeId2

			if universeId ~= "" then
				universeId2 = universeId
			end

			local telemetry = {
				universeId = universeId2,
				absolutePosition = props.homepageCarouselAbsolutePosition,
				joinGameCardId = 0
			}
			local joinGameCardId2

			if FFlagGameJoinCardAnalyticsCardId then
				joinGameCardId2 = state
			end

			telemetry.joinGameCardId = joinGameCardId2
			v15.telemetry = telemetry
			local placeId

			if presence.placeId ~= nil then
				placeId = tostring(presence.placeId)
			end

			local rootPlaceId2

			if presence.rootPlaceId ~= nil then
				rootPlaceId2 = tostring(presence.rootPlaceId)
			end

			v15.presence = { placeId = placeId, rootPlaceId = rootPlaceId2 }

			v15.experience = {
				isLoading = isLoading2,
				isInExperience = v2.isInExperience,
				joinExperience = v2.joinExperience,
				playExperience = v2.playExperience
			}

			v15.eventIngest = eventIngest
			v15.dispatch = dispatch
			v15.guiService = guiService
			v15.navigation = navigation
			v15.joinAgeCheckUpsellFlow = v2.joinAgeCheckUpsellFlow
			local joinCardActions2 = resolveJoinCardActions(v4, v15)

			for _, joinCardAction in joinCardActions2 do
				if joinCardAction.id ~= UserCtaAction.Chat or v14 then
					table.insert(joinCardActions, joinCardAction)
				end
			end
		end
	else
		areActionsLoading = false
	end

	local v15 = React.useCallback(function()
		local userId2 = props.userId

		if userId2 == "" then
			return
		end

		local placeId = (presence.placeId == nil or tostring(presence.placeId) == "") and ""
			or tostring(presence.placeId)

		local rootPlaceId2 = tonumber(presence.rootPlaceId)

		if placeId == "" or rootPlaceId2 == nil then
			return
		end

		gamePlayIntent(eventIngest, PeopleListInHomePage, {
			placeId = placeId,
			rootPlaceId = rootPlaceId2,
			friendId = userId2,
			joinAttemptId = HttpService:GenerateGUID(false)
		})
	end, dependencyArray(props.userId, presence))

	local useCallback = React.useCallback
	local function fn2()
		if universeId == "" then
			return
		end

		local v16

		if FFlagCoplayHistoryGameJoinCard then
			v16 = rootPlaceId
		else
			v16 = presence.rootPlaceId
		end

		local pid

		if v16 == nil or tostring(v16) == "" then
			pid = universeId
		else
			pid = tostring(v16)
		end

		local homepageCarouselAbsolutePosition2 = props.homepageCarouselAbsolutePosition or 0

		if v13 then
			SetGamePlaySession(v13, SessionType.StructuralIdentifier.GameDetailSource, false)
		end

		gameDetailReferral(eventIngest, "home", {
			ad = "no",
			friendId = props.userId,
			pg = "home",
			pid = pid,
			pos = homepageCarouselAbsolutePosition2,
			rowOnPage = 1,
			sortPos = props.layoutOrder,
			tis = 1,
			universeId = universeId
		})

		dispatch(OpenGameDetails(universeId, navigation))
	end

	local homepageCarouselAbsolutePosition2 = props.homepageCarouselAbsolutePosition
	local layoutOrder2 = props.layoutOrder
	local userId2 = props.userId
	local v16

	if FFlagCoplayHistoryGameJoinCard then
		v16 = rootPlaceId
	end

	local v17 = useCallback(
		fn2,
		dependencyArray(
			dispatch,
			navigation,
			universeId,
			presence,
			homepageCarouselAbsolutePosition2,
			layoutOrder2,
			userId2,
			v16
		)
	)

	local onViewExperienceDetails = React.useCallback(function(p)
		if universeId == "" then
			return
		end

		if props.userId ~= "" then
			local v18 = {
				friendId = props.userId,
				universeId = 0,
				absolutePosition = 0,
				joinGameCardId = 0
			}
			local universeId2

			if universeId ~= "" then
				universeId2 = universeId
			end

			v18.universeId = universeId2
			v18.absolutePosition = props.homepageCarouselAbsolutePosition
			local joinGameCardId2

			if FFlagGameJoinCardAnalyticsCardId then
				joinGameCardId2 = state
			end

			v18.joinGameCardId = joinGameCardId2

			if p == viewEDPsourceValues.Thumbnail then
				useGameJoinCardAnalytics.logGameJoinCardButtonEvent(
					GameJoinCardButtonAction.ViewExperienceDetailsFromThumbnail,
					v18
				)
			elseif p == viewEDPsourceValues.Title then
				useGameJoinCardAnalytics.logGameJoinCardButtonEvent(
					GameJoinCardButtonAction.ViewExperienceDetailsFromTitle,
					v18
				)
			end
		end

		v17()
	end, dependencyArray(v17, universeId, props.userId, props.homepageCarouselAbsolutePosition, state))

	local function fn3()
		if props.userId ~= "" then
			local logGameJoinCardButtonEvent = useGameJoinCardAnalytics.logGameJoinCardButtonEvent
			local joinGame = GameJoinCardButtonAction.JoinGame
			local v18 = {
				friendId = props.userId,
				universeId = 0,
				absolutePosition = 0,
				joinGameCardId = 0
			}
			local universeId2

			if universeId ~= "" then
				universeId2 = universeId
			end

			v18.universeId = universeId2
			v18.absolutePosition = props.homepageCarouselAbsolutePosition
			local joinGameCardId2

			if FFlagGameJoinCardAnalyticsCardId then
				joinGameCardId2 = state
			end

			v18.joinGameCardId = joinGameCardId2
			logGameJoinCardButtonEvent(joinGame, v18)
		end

		v15()
		v2.joinExperience()
		props.onClose()
	end

	local v18 = React.useCallback(
		fn3,
		dependencyArray(
			v15,
			v2.joinExperience,
			props.userId,
			universeId,
			props.homepageCarouselAbsolutePosition,
			props.onClose,
			state
		)
	)

	local function fn4(p)
		if props.userId ~= "" then
			local v19 = {
				friendId = props.userId,
				universeId = 0,
				absolutePosition = 0,
				joinGameCardId = 0
			}
			local universeId2

			if universeId ~= "" then
				universeId2 = universeId
			end

			v19.universeId = universeId2
			v19.absolutePosition = props.homepageCarouselAbsolutePosition
			local joinGameCardId2

			if FFlagGameJoinCardAnalyticsCardId then
				joinGameCardId2 = state
			end

			v19.joinGameCardId = joinGameCardId2

			if p == viewProfileSourceValues.UserTile then
				useGameJoinCardAnalytics.logGameJoinCardButtonEvent(
					GameJoinCardButtonAction.OpenProfileFromUserTile,
					v19
				)
			elseif p == viewProfileSourceValues.ViewProfileButton then
				useGameJoinCardAnalytics.logGameJoinCardButtonEvent(
					GameJoinCardButtonAction.OpenProfileFromViewProfile,
					v19
				)
			end
		end

		local v19

		if FFlagEnableSplitPane then
			v19 = navigation.push
		else
			v19 = navigation.navigate
		end

		v19(AppPage.ProfilePlatform, { detail = props.userId })

		props.onClose()
	end

	local onViewProfile = React.useCallback(
		fn4,
		dependencyArray(
			navigation,
			props.userId,
			universeId,
			props.homepageCarouselAbsolutePosition,
			props.onClose,
			state
		)
	)

	local function fn5()
		if props.userId == "" then
			return
		end

		local logGameJoinCardButtonEvent = useGameJoinCardAnalytics.logGameJoinCardButtonEvent
		local chat = GameJoinCardButtonAction.Chat
		local v19 = {
			friendId = props.userId,
			universeId = 0,
			absolutePosition = 0,
			joinGameCardId = 0
		}
		local universeId2

		if universeId ~= "" then
			universeId2 = universeId
		end

		v19.universeId = universeId2
		v19.absolutePosition = props.homepageCarouselAbsolutePosition
		local joinGameCardId2

		if FFlagGameJoinCardAnalyticsCardId then
			joinGameCardId2 = state
		end

		v19.joinGameCardId = joinGameCardId2
		logGameJoinCardButtonEvent(chat, v19)

		if FFlagGameJoinCardChatEntryPoint then
			dispatch(EnteredChatFromEntryPoint(ChatEntryPointNames.GameJoinCard))
		end

		guiService:BroadcastNotification(props.userId, NotificationType.LAUNCH_CONVERSATION)
		props.onClose()
	end

	local onChat = React.useCallback(
		fn5,
		dependencyArray(
			props.userId,
			universeId,
			props.homepageCarouselAbsolutePosition,
			guiService,
			props.onClose,
			state,
			dispatch
		)
	)

	local createElement = React.createElement
	local universeId2

	if FFlagSocialPlayIarcRatingLogo_DEV then
		universeId2 = universeId
	end

	local v19 = {
		layoutOrder = layoutOrder,
		playerName = playerName,
		experienceName = experienceName,
		universeId = universeId2,
		gameIconUrl = gameIconUrl,
		isLoading = isLoading2,
		onJoin = v18,
		onViewExperienceDetails = onViewExperienceDetails,
		anchorRef = props.anchorRef,
		isOpen = props.isOpen and v,
		onClose = props.onClose,
		isConsole = isConsole,
		consolePlatformLabel = platformName,
		focusRootRef = focusRootRef,
		ageCheckRequired = v2.ageCheckRequired,
		onAgeCheckPressed = onAgeCheckPressed,
		onPlatformProfilePressed = 0,
		onChat = 0,
		onViewProfile = 0,
		actions = 0,
		areActionsLoading = 0,
		isCoplayInviteCard = 0
	}

	if not isConsole then
		onPlatformProfilePressed = nil
	end

	v19.onPlatformProfilePressed = onPlatformProfilePressed

	if isConsole or not v14 then
		onChat = nil
	end

	v19.onChat = onChat

	if isConsole then
		onViewProfile = nil
	end

	v19.onViewProfile = onViewProfile
	v19.actions = not FFlagJoinabilityCTARefactor and {} or joinCardActions

	if not FFlagJoinabilityCTARefactor then
		areActionsLoading = nil
	end

	v19.areActionsLoading = areActionsLoading
	local isCoplayInviteCard

	if FFlagCoplayHistoryGameJoinCard then
		isCoplayInviteCard = source == UniverseSource.Coplay
	end

	v19.isCoplayInviteCard = isCoplayInviteCard
	local element = createElement(DesktopGameJoinCard, v19)

	if props.showGamepadJoinFocus then
		return React.createElement(React.Fragment, nil, {
			GamepadJoinFocus = React.createElement(GamepadJoinFocusBehavior, {
				tileRef = props.anchorRef,
				cardRef = ref2,
				joinExperience = v18
			}),
			Card = element
		})
	end

	return element
end

return DesktopGameJoinCardContainer
