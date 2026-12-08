local HttpService = game:GetService("HttpService")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/Foundation")
local Responsive = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/Responsive")
local GameDetail = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/GameDetail")
local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/DataHydration")
local userCtaAction = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/UserCtaCommon").Enums.UserCtaAction
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/Localization").Hooks.useLocalization
local SocialCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/SocialCommon")
local chatEntryPointNames = SocialCommon.Enums.ChatEntryPointNames
local enteredChatFromEntryPoint = SocialCommon.Actions.EnteredChatFromEntryPoint
local DiscoveryAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/DiscoveryAnalytics")
local SocialExperienceJoin = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/SocialExperienceJoin")
local gamePlayIntent = DiscoveryAnalytics.Events.gamePlayIntent
local gameDetailReferral = DiscoveryAnalytics.Events.gameDetailReferral
local peopleListInHomePage = DiscoveryAnalytics.Constants.Context.PeopleListInHomePage
local RobloxAppEnums = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/RobloxAppEnums")
local appPage = RobloxAppEnums.AppPage
local notificationType = RobloxAppEnums.NotificationType

local RoactServiceTags = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/RoactServiceTags")
local appEventIngestService = RoactServiceTags.AppEventIngestService
local appSessionService = RoactServiceTags.AppSessionService
local appGuiService = RoactServiceTags.AppGuiService
local setGamePlaySession = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/RobloxAppSessionization").SetGamePlaySession
local sessionType = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/RobloxAppSessionization").SessionType
local RobloxAppHooks = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/RobloxAppHooks")
local useRoactService = RobloxAppHooks.useRoactService
local useDeviceType = RobloxAppHooks.useDeviceType
local ContentProvider = game:GetService("ContentProvider")
local DesktopGameJoinCard = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Components/DesktopGameJoinCard/DesktopGameJoinCard")
local GamepadJoinFocusBehavior = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Components/DesktopGameJoinCard/GamepadJoinFocusBehavior")
local openGameDetails = GameDetail.OpenGameDetails

local useNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/Navigation").useNavigation
local useNavigationFocus = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/Navigation").useNavigationFocus
local hooks = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/RoactUtils").Hooks
local dependencyArray = hooks.dependencyArray
local useDispatch = hooks.RoactRodux.useDispatch
local getRbxThumb = Foundation.Utility.getRbxThumb
local thumbnailType = Foundation.Enums.ThumbnailType
local thumbnailSize = Foundation.Enums.ThumbnailSize

local useJoinUserInExperience = SocialExperienceJoin.useJoinUserInExperience
local usePreferredInput = Responsive.usePreferredInput
local useAppPolicy = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/UniversalAppPolicy").useAppPolicy

local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/FocusNavigationUtils")
local useAppFocusRoot = FocusNavigationUtils.useAppFocusRoot
local focusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum

local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/SharedFlags")
local fFlagDesktopGameJoinCardGamepadSupport = SharedFlags.FFlagDesktopGameJoinCardGamepadSupport
local fFlagConsoleOpenGameJoinCard = SharedFlags.FFlagConsoleOpenGameJoinCard
local fFlagEnableSplitPane = SharedFlags.FFlagEnableSplitPane
local fFlagEnableOnScreenAPIIntegration = SharedFlags.FFlagEnableOnScreenAPIIntegration
local fFlagGameJoinCardAnalyticsCardId = SharedFlags.FFlagGameJoinCardAnalyticsCardId
local fFlagSocialCarouselInGameTileInstantJoin = SharedFlags.FFlagSocialCarouselInGameTileInstantJoin
	or SharedFlags.FFlagSocialCarouselInGameTextInstantJoin
local fFlagJoinabilityCTARefactor = SharedFlags.FFlagJoinabilityCTARefactor
local fFlagSocialPlayIarcRatingLogo_DEV = SharedFlags.FFlagSocialPlayIarcRatingLogo_DEV
local fFlagJoinUserCTAsIxpEnabled = SharedFlags.FFlagJoinUserCTAsIxpEnabled
local fStringJoinUserCTAsIxpLayer = SharedFlags.FStringJoinUserCTAsIxpLayer
local fFlagCoplayHistoryGameJoinCard = SharedFlags.FFlagCoplayHistoryGameJoinCard

local ixpServiceWrapper = if fFlagJoinUserCTAsIxpEnabled then require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/IxpServiceWrapper").IXPServiceWrapper else nil

local FFlagGameJoinCardChatEntryPoint = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Flags/FFlagGameJoinCardChatEntryPoint")

local useIsRouteOnScreen = if fFlagEnableOnScreenAPIIntegration then require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/RobloxAppNavigation").useIsRouteOnScreen else nil

local getPlatformFriendsService = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Utils/getPlatformFriendsService")

local AnalyticsConstants = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Analytics/AnalyticsConstants")
local gameJoinCardButtonAction = AnalyticsConstants.GameJoinCardButtonAction
local gameJoinCardSurface = AnalyticsConstants.GameJoinCardSurface
local viewEDPsourceValues = AnalyticsConstants.viewEDPsourceValues
local viewProfileSourceValues = AnalyticsConstants.viewProfileSourceValues
local useGameJoinCardAnalytics = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Analytics/useGameJoinCardAnalytics")
local useAgeCheckUpsellAnalytics = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Analytics/useAgeCheckUpsellAnalytics")
local useAgeCheckCompletionLogger = useAgeCheckUpsellAnalytics.useAgeCheckCompletionLogger
local useAgeCheckPressLogger = useAgeCheckUpsellAnalytics.useAgeCheckPressLogger
local Actions = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Components/Actions")
local containsAction = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Components/Actions/containsAction")
local useJoinUserActions = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Hooks/useJoinUserActions")

local v5 = if fFlagCoplayHistoryGameJoinCard then require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Hooks/useExperienceDetails") else nil

local resolveGameJoinCardUniverse = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Utils/resolveGameJoinCardUniverse")
local UniverseSource = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Enums/UniverseSource")

local useLogActionsResolveTime = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Telemetry/useLogActionsResolveTime")

local dataStatus = DataHydration.DataStatus

local function DesktopGameJoinCardContainer(props)
	local v6 = useDispatch()
	local v7 = useNavigation()
	local v8

	if fFlagEnableOnScreenAPIIntegration then
		v8 = useIsRouteOnScreen()
	else
		v8 = useNavigationFocus() ~= false
	end

	local state, setState

	if fFlagGameJoinCardAnalyticsCardId then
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

	if fFlagCoplayHistoryGameJoinCard then
		local v9 = resolveGameJoinCardUniverse(
			props.isCoplayInviteCard,
			props.universeId,
			presence.userPresenceType,
			presence.universeId
		)

		universeId = v9.universeId
		source = v9.source
	end

	local v9 = presence.lastLocation
	local isLoading = nil
	local rootPlaceId = if fFlagCoplayHistoryGameJoinCard then presence.rootPlaceId else nil

	if fFlagCoplayHistoryGameJoinCard then
		local v11 = if source == UniverseSource.Coplay then universeId else nil
		local v12 = v5(v11)

		if source == UniverseSource.Coplay then
			v9 = v12.name or ""
			isLoading = v12.isLoading
			rootPlaceId = v12.rootPlaceId
		end
	end

	local v10 = React.useMemo(function()
		return getRbxThumb(thumbnailType.GameIcon, universeId, thumbnailSize.Small)
	end, { universeId })
	local state2, setState2 = React.useState(Enum.AssetFetchStatus.None)
	React.useEffect(function()
		setState2(ContentProvider:GetAssetFetchStatus(v10))
	end, { v10 })
	React.useEffect(function()
		local connection = ContentProvider:GetAssetFetchStatusChangedSignal(v10):Connect(setState2)
		return function()
			connection:Disconnect()
		end
	end, { v10 })
	local v11

	if fFlagSocialCarouselInGameTileInstantJoin and props.experienceUtilities then
		v11 = props.experienceUtilities
	else
		v11 = useJoinUserInExperience(props.userId, {
			isHomePageCarousel = true,
			homepageCarouselAbsolutePosition = props.homepageCarouselAbsolutePosition,
			presence = props.presence,
			onAgeCheckCompletion = useAgeCheckCompletionLogger(universeId)
		})
	end

	local v15 = useAgeCheckPressLogger({
		userId = props.userId,
		universeId = universeId,
		absolutePosition = props.homepageCarouselAbsolutePosition,
		joinGameCardId = if fFlagGameJoinCardAnalyticsCardId then state else nil,
		joinAgeCheckUpsellFlow = v11.joinAgeCheckUpsellFlow
	})
	local v16, v17, v18

	if fFlagJoinabilityCTARefactor then
		local formatted = `{tostring(presence.userPresenceType)}:{tostring(presence.universeId)}:{tostring(presence.placeId)}:{tostring(presence.rootPlaceId)}:{tostring(v11.ageCheckRequired)}`

		local userId = props.userId
		local v20 = props.isOpen == true and v8
		v16, v17 = useJoinUserActions(userId, v20, formatted)
		v18 = useLocalization(Actions.TextKeys)
	end

	local v20 = if fFlagJoinabilityCTARefactor then v17 else nil
	useLogActionsResolveTime(v20, props.isOpen == true and v8, gameJoinCardSurface.Desktop)
	local v22

	if fFlagJoinabilityCTARefactor then
		v22 = v17 == dataStatus.Ready and containsAction(v16, userCtaAction.UnlockExperience)
	else
		v22 = v11.ageCheckRequired == true
	end

	local ref = React.useRef(false)

	local function fn()
		local v23 = props.isOpen == true and v8

		if v23 and not ref.current then
			local v24 = if fFlagGameJoinCardAnalyticsCardId then HttpService:GenerateGUID(false) else nil

			if fFlagGameJoinCardAnalyticsCardId then
				setState(v24)
			end

			if fFlagJoinUserCTAsIxpEnabled then
				ixpServiceWrapper:LogFlagLinkedUserLayerExposure(fStringJoinUserCTAsIxpLayer)
			end

			local v25 = if fFlagCoplayHistoryGameJoinCard then universeId else props.presence.universeId
			local logGameJoinCardPageLoaded = useGameJoinCardAnalytics.logGameJoinCardPageLoaded
			local v26 = {
				friendId = props.userId,
				universeId = 0,
				absolutePosition = 0,
				joinGameCardId = 0
			}
			local v27 = if v25 ~= nil and tostring(v25) ~= "" then tostring(v25) else nil
			v26.universeId = v27

			v26.absolutePosition = props.homepageCarouselAbsolutePosition

			if not fFlagGameJoinCardAnalyticsCardId then
				v24 = nil
			end

			v26.joinGameCardId = v24
			logGameJoinCardPageLoaded(v26)
		end

		ref.current = v23
	end

	React.useEffect(
		fn,
		dependencyArray(
			props.isOpen,
			v8,
			props.userId,
			props.presence,
			props.homepageCarouselAbsolutePosition,
			if fFlagCoplayHistoryGameJoinCard then universeId else nil
		)
	)

	React.useEffect(function()
		if props.isOpen and not v8 then
			props.onClose()
		end
	end, dependencyArray(v8, props))

	React.useEffect(function()
		if not (props.isOpen and v8 and v22) then
			return
		end

		local logJoinCardAgeCheckUpsellImpression = useGameJoinCardAnalytics.logJoinCardAgeCheckUpsellImpression
		local v26 = if universeId ~= "" then universeId else nil
		logJoinCardAgeCheckUpsellImpression({ universeId = v26 })
	end, dependencyArray(props.isOpen, v8, v22, universeId))

	local v25 = universeId == "" or v9 == nil or v9 == "" or state2 == Enum.AssetFetchStatus.Loading

	if fFlagCoplayHistoryGameJoinCard and source == UniverseSource.Coplay then
		v25 = universeId == "" or isLoading == true or state2 == Enum.AssetFetchStatus.Loading
	end

	local v26 = usePreferredInput()
	local v27 = if fFlagDesktopGameJoinCardGamepadSupport then useDeviceType() else nil
	local v28

	if v26 == Responsive.Input.Directional then
		v28 = not fFlagDesktopGameJoinCardGamepadSupport or v27 ~= RobloxAppEnums.DeviceType.Desktop
	else
		v28 = false
	end

	if props.isConsole ~= nil then
		v28 = props.isConsole
	end

	local platformProfileId = props.platformProfileId
	local v29 = React.useCallback(function()
		if getPlatformFriendsService == nil or platformProfileId == nil or platformProfileId == "" then
			return
		end

		getPlatformFriendsService:ShowProfile(platformProfileId)
	end, { platformProfileId })

	local v33 = useAppFocusRoot({
		surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.PopUp,
		isAutoFocusRoot = false,
		isFocusable = props.isFocused == true and v8
	})

	local ref2 = React.useRef(nil)
	local v34 = ((not fFlagDesktopGameJoinCardGamepadSupport or v28) and true or false)
		and not (fFlagConsoleOpenGameJoinCard and v28)
	local v35 = React.useCallback(function(current)
		ref2.current = current

		if v33 and v34 then
			v33(current)
		end

		if props.onCardGuiObjectChanged then
			props.onCardGuiObjectChanged(current)
		end
	end, { v33, props.onCardGuiObjectChanged, v34 })

	local v36 = useRoactService(appEventIngestService)
	local v37 = useRoactService(appSessionService)
	local v38 = useRoactService(appGuiService)

	local v39 = useAppPolicy(function(p2)
		return p2.getCanUsePlatformChat()
	end)
	local v40, joinCardActions

	if fFlagJoinabilityCTARefactor then
		v40 = v17 == dataStatus.NotReady
		joinCardActions = {}

		if v17 == dataStatus.Ready and v18 ~= nil then
			local resolveJoinCardActions = Actions.resolveJoinCardActions
			local v41 = {
				localized = v18,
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
			local v43 = if universeId ~= "" then universeId else nil
			v41.telemetry = {
				universeId = v43,
				absolutePosition = props.homepageCarouselAbsolutePosition,
				joinGameCardId = if fFlagGameJoinCardAnalyticsCardId then state else nil
			}

			local v46 = if presence.placeId ~= nil then tostring(presence.placeId) else nil
			local v47 = if presence.rootPlaceId ~= nil then tostring(presence.rootPlaceId) else nil
			v41.presence = { placeId = v46, rootPlaceId = v47 }

			v41.experience = {
				isLoading = v25,
				isInExperience = v11.isInExperience,
				joinExperience = v11.joinExperience,
				playExperience = v11.playExperience
			}

			v41.eventIngest = v36
			v41.dispatch = v6
			v41.guiService = v38
			v41.navigation = v7
			v41.joinAgeCheckUpsellFlow = v11.joinAgeCheckUpsellFlow
			local joinCardActions2 = resolveJoinCardActions(v16, v41)

			for k, joinCardAction in joinCardActions2 do
				if joinCardAction.id ~= userCtaAction.Chat or v39 then
					table.insert(joinCardActions, joinCardAction)
				end
			end
		end
	else
		v40 = false
	end

	local v41 = React.useCallback(function()
		local userId2 = props.userId

		if userId2 == "" then
			return
		end

		local v42 = (presence.placeId == nil or tostring(presence.placeId) == "") and ""
			or tostring(presence.placeId)

		local rootPlaceId2 = tonumber(presence.rootPlaceId)

		if v42 == "" or rootPlaceId2 == nil then
			return
		end

		gamePlayIntent(v36, peopleListInHomePage, {
			placeId = v42,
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

		local v42 = if fFlagCoplayHistoryGameJoinCard then rootPlaceId else presence.rootPlaceId
		local v43 = if v42 == nil or tostring(v42) == "" then universeId else tostring(v42)

		local homepageCarouselAbsolutePosition2 = props.homepageCarouselAbsolutePosition or 0

		if v37 then
			setGamePlaySession(v37, sessionType.StructuralIdentifier.GameDetailSource, false)
		end

		gameDetailReferral(v36, "home", {
			ad = "no",
			friendId = props.userId,
			pg = "home",
			pid = v43,
			pos = homepageCarouselAbsolutePosition2,
			rowOnPage = 1,
			sortPos = props.layoutOrder,
			tis = 1,
			universeId = universeId
		})

		v6(openGameDetails(universeId, v7))
	end

	local homepageCarouselAbsolutePosition2 = props.homepageCarouselAbsolutePosition
	local layoutOrder2 = props.layoutOrder
	local userId2 = props.userId
	local v44 = if fFlagCoplayHistoryGameJoinCard then rootPlaceId else nil
	local v45 = useCallback(
		fn2,
		dependencyArray(
			v6,
			v7,
			universeId,
			presence,
			homepageCarouselAbsolutePosition2,
			layoutOrder2,
			userId2,
			v44
		)
	)

	local v47 = React.useCallback(function(p2)
		if universeId == "" then
			return
		end

		if props.userId ~= "" then
			local v48 = {
				friendId = props.userId,
				universeId = 0,
				absolutePosition = 0,
				joinGameCardId = 0
			}
			local v49 = if universeId ~= "" then universeId else nil
			v48.universeId = v49
			v48.absolutePosition = props.homepageCarouselAbsolutePosition
			v48.joinGameCardId = if fFlagGameJoinCardAnalyticsCardId then state else nil

			if p2 == viewEDPsourceValues.Thumbnail then
				useGameJoinCardAnalytics.logGameJoinCardButtonEvent(
					gameJoinCardButtonAction.ViewExperienceDetailsFromThumbnail,
					v48
				)
			elseif p2 == viewEDPsourceValues.Title then
				useGameJoinCardAnalytics.logGameJoinCardButtonEvent(
					gameJoinCardButtonAction.ViewExperienceDetailsFromTitle,
					v48
				)
			end
		end

		v45()
	end, dependencyArray(v45, universeId, props.userId, props.homepageCarouselAbsolutePosition, state))

	local function fn3()
		if props.userId ~= "" then
			local logGameJoinCardButtonEvent = useGameJoinCardAnalytics.logGameJoinCardButtonEvent
			local joinGame = gameJoinCardButtonAction.JoinGame
			local v48 = {
				friendId = props.userId,
				universeId = 0,
				absolutePosition = 0,
				joinGameCardId = 0
			}
			local v49 = if universeId ~= "" then universeId else nil
			v48.universeId = v49
			v48.absolutePosition = props.homepageCarouselAbsolutePosition
			v48.joinGameCardId = if fFlagGameJoinCardAnalyticsCardId then state else nil
			logGameJoinCardButtonEvent(joinGame, v48)
		end

		v41()
		v11.joinExperience()
		props.onClose()
	end

	local v50 = React.useCallback(
		fn3,
		dependencyArray(
			v41,
			v11.joinExperience,
			props.userId,
			universeId,
			props.homepageCarouselAbsolutePosition,
			props.onClose,
			state
		)
	)

	local function fn4(p2)
		if props.userId ~= "" then
			local v51 = {
				friendId = props.userId,
				universeId = 0,
				absolutePosition = 0,
				joinGameCardId = 0
			}
			local v52 = if universeId ~= "" then universeId else nil
			v51.universeId = v52
			v51.absolutePosition = props.homepageCarouselAbsolutePosition
			v51.joinGameCardId = if fFlagGameJoinCardAnalyticsCardId then state else nil

			if p2 == viewProfileSourceValues.UserTile then
				useGameJoinCardAnalytics.logGameJoinCardButtonEvent(gameJoinCardButtonAction.OpenProfileFromUserTile, v51)
			elseif p2 == viewProfileSourceValues.ViewProfileButton then
				useGameJoinCardAnalytics.logGameJoinCardButtonEvent(
					gameJoinCardButtonAction.OpenProfileFromViewProfile,
					v51
				)
			end
		end

		local v51 = if fFlagEnableSplitPane then v7.push else v7.navigate
		v51(appPage.ProfilePlatform, { detail = props.userId })

		props.onClose()
	end

	local v53 = React.useCallback(
		fn4,
		dependencyArray(
			v7,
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
		local chat = gameJoinCardButtonAction.Chat
		local v54 = {
			friendId = props.userId,
			universeId = 0,
			absolutePosition = 0,
			joinGameCardId = 0
		}
		local v55 = if universeId ~= "" then universeId else nil
		v54.universeId = v55
		v54.absolutePosition = props.homepageCarouselAbsolutePosition
		v54.joinGameCardId = if fFlagGameJoinCardAnalyticsCardId then state else nil
		logGameJoinCardButtonEvent(chat, v54)

		if FFlagGameJoinCardChatEntryPoint then
			v6(enteredChatFromEntryPoint(chatEntryPointNames.GameJoinCard))
		end

		v38:BroadcastNotification(props.userId, notificationType.LAUNCH_CONVERSATION)
		props.onClose()
	end

	local v56 = React.useCallback(
		fn5,
		dependencyArray(
			props.userId,
			universeId,
			props.homepageCarouselAbsolutePosition,
			v38,
			props.onClose,
			state,
			v6
		)
	)

	local createElement = React.createElement
	local v58 = {
		layoutOrder = layoutOrder,
		playerName = playerName,
		experienceName = v9,
		universeId = if fFlagSocialPlayIarcRatingLogo_DEV then universeId else nil,
		gameIconUrl = v10,
		isLoading = v25,
		onJoin = v50,
		onViewExperienceDetails = v47,
		anchorRef = props.anchorRef,
		isOpen = props.isOpen and v8,
		onClose = props.onClose,
		isConsole = v28,
		consolePlatformLabel = platformName,
		focusRootRef = v35,
		ageCheckRequired = v11.ageCheckRequired,
		onAgeCheckPressed = v15,
		onPlatformProfilePressed = 0,
		onChat = 0,
		onViewProfile = 0,
		actions = 0,
		areActionsLoading = 0,
		isCoplayInviteCard = 0
	}

	if not v28 then
		v29 = nil
	end

	v58.onPlatformProfilePressed = v29

	if v28 or not v39 then
		v56 = nil
	end

	v58.onChat = v56

	if v28 then
		v53 = nil
	end

	v58.onViewProfile = v53
	v58.actions = not fFlagJoinabilityCTARefactor and {} or joinCardActions

	if not fFlagJoinabilityCTARefactor then
		v40 = nil
	end

	v58.areActionsLoading = v40
	local v60 = if fFlagCoplayHistoryGameJoinCard then source == UniverseSource.Coplay else nil
	v58.isCoplayInviteCard = v60
	local element = createElement(DesktopGameJoinCard, v58)

	if props.showGamepadJoinFocus then
		return React.createElement(React.Fragment, nil, {
			GamepadJoinFocus = React.createElement(GamepadJoinFocusBehavior, {
				tileRef = props.anchorRef,
				cardRef = ref2,
				joinExperience = v50
			}),
			Card = element
		})
	end

	return element
end

return DesktopGameJoinCardContainer
