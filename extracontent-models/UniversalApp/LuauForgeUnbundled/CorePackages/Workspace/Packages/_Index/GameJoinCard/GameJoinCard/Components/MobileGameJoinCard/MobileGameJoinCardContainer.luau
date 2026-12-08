local HttpService = game:GetService("HttpService")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/React")

local FFlagMobileGameJoinCardEDPFromTitle = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Flags/FFlagMobileGameJoinCardEDPFromTitle")
local FFlagMobileGameJoinCardEDPFromThumbnail = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Flags/FFlagMobileGameJoinCardEDPFromThumbnail")
local FFlagGameJoinCardChatEntryPoint = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Flags/FFlagGameJoinCardChatEntryPoint")
local fFlagMobileGameJoinCardVideo = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/SharedFlags").FFlagMobileGameJoinCardVideo
local useJoinCardBannerVideoId = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Hooks/useJoinCardBannerVideoId")

local AnalyticsConstants = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Analytics/AnalyticsConstants")
local gameJoinCardButtonAction = AnalyticsConstants.GameJoinCardButtonAction
local gameJoinCardSurface = AnalyticsConstants.GameJoinCardSurface
local viewEDPsourceValues = AnalyticsConstants.viewEDPsourceValues
local viewProfileSourceValues = AnalyticsConstants.viewProfileSourceValues
local useGameJoinCardAnalytics = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Analytics/useGameJoinCardAnalytics")
local useAgeCheckUpsellAnalytics = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Analytics/useAgeCheckUpsellAnalytics")
local useAgeCheckCompletionLogger = useAgeCheckUpsellAnalytics.useAgeCheckCompletionLogger
local useAgeCheckPressLogger = useAgeCheckUpsellAnalytics.useAgeCheckPressLogger
local GameJoinCardTelemetry = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Telemetry/GameJoinCardTelemetry")
local FFlagMobileGameJoinCardThumbnail = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Flags/FFlagMobileGameJoinCardThumbnail")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/Foundation")
local getRbxThumb = Foundation.Utility.getRbxThumb
local thumbnailType = Foundation.Enums.ThumbnailType
local thumbnailSize = Foundation.Enums.ThumbnailSize
local RobloxAppEnums = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/RobloxAppEnums")
local RoactUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/RoactUtils")
local SocialExperienceJoin = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/SocialExperienceJoin")
local useNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/Navigation").useNavigation
local useNavigationFocus = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/Navigation").useNavigationFocus
local usePlayerName = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Hooks/usePlayerName")

local useQuery = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/ApolloClient").useQuery
local ApolloLocalState = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/ApolloLocalState")
local Players = game:GetService("Players")

local UserProfiles = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/UserProfiles")
local SocialCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/SocialCommon")
local chatEntryPointNames = SocialCommon.Enums.ChatEntryPointNames
local presenceTypes = SocialCommon.Enums.PresenceTypes
local enteredChatFromEntryPoint = SocialCommon.Actions.EnteredChatFromEntryPoint
require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/VideoUtils")

local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/SharedFlags")

local fFlagSocialCarouselUseProfileStore = SharedFlags.FFlagSocialCarouselUseProfileStore
local fFlagUserProfilePlatformProfile = SharedFlags.FFlagUserProfilePlatformProfile
local fFlagSocialCarouselBuildPresence = SharedFlags.FFlagSocialCarouselBuildPresence

local fFlagFriendSortedByPresenceSignalsImplementation = SharedFlags.FFlagFriendSortedByPresenceSignalsImplementation
local fFlagEnableSplitPane = SharedFlags.FFlagEnableSplitPane
local fFlagGameJoinCardAnalyticsCardId = SharedFlags.FFlagGameJoinCardAnalyticsCardId
local fFlagGameJoinCardSourceAttribution = SharedFlags.FFlagGameJoinCardSourceAttribution
local fFlagJoinabilityCTARefactor = SharedFlags.FFlagJoinabilityCTARefactor
local fFlagJoinUserCTAsIxpEnabled = SharedFlags.FFlagJoinUserCTAsIxpEnabled
local fStringJoinUserCTAsIxpLayer = SharedFlags.FStringJoinUserCTAsIxpLayer
local fFlagMobileGameJoinCardGamepadSupport = SharedFlags.FFlagMobileGameJoinCardGamepadSupport
local fFlagCoplayHistoryGameJoinCard = SharedFlags.FFlagCoplayHistoryGameJoinCard

local ixpServiceWrapper = if fFlagJoinUserCTAsIxpEnabled then require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/IxpServiceWrapper").IXPServiceWrapper else nil

local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/DataHydration")
local userCtaAction = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/UserCtaCommon").Enums.UserCtaAction
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/Localization").Hooks.useLocalization
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/SignalsReact")

local v5 = if fFlagSocialCarouselUseProfileStore then UserProfiles.Stores.UserProfileStore.get() else nil

local GameDetail = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/GameDetail")
local useExperienceBannerImage = GameDetail.useExperienceBannerImage
local openGameDetails = GameDetail.OpenGameDetails
local DiscoveryAnalytics = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/DiscoveryAnalytics")
local gamePlayIntent = DiscoveryAnalytics.Events.gamePlayIntent
local gameDetailReferral = DiscoveryAnalytics.Events.gameDetailReferral
local peopleListInHomePage = DiscoveryAnalytics.Constants.Context.PeopleListInHomePage
local RoactServiceTags = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/RoactServiceTags")
local appEventIngestService = RoactServiceTags.AppEventIngestService
local appGuiService = RoactServiceTags.AppGuiService
local appSessionService = RoactServiceTags.AppSessionService
local useRoactService = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/RobloxAppHooks").useRoactService
local RobloxAppSessionization = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/RobloxAppSessionization")
local setGamePlaySession = RobloxAppSessionization.SetGamePlaySession
local sessionType = RobloxAppSessionization.SessionType

local useAppPolicy = require("@game/CorePackages/Workspace/Packages/_Workspace/GameJoinCard/UniversalAppPolicy").useAppPolicy

local appPage = RobloxAppEnums.AppPage
local notificationType = RobloxAppEnums.NotificationType

local dependencyArray = RoactUtils.Hooks.dependencyArray
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useJoinUserInExperience = SocialExperienceJoin.useJoinUserInExperience

local MobileGameJoinCard = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Components/MobileGameJoinCard/MobileGameJoinCard")

local FFlagMobileGameJoinCardServerChatWithName = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Flags/FFlagMobileGameJoinCardServerChatWithName")
local Actions = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Components/Actions")
local containsAction = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Components/Actions/containsAction")
local useJoinUserActions = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Hooks/useJoinUserActions")

local v6 = if fFlagCoplayHistoryGameJoinCard then require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Hooks/useExperienceDetails") else nil

local resolveGameJoinCardUniverse = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Utils/resolveGameJoinCardUniverse")
local UniverseSource = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Enums/UniverseSource")

local useLogActionsResolveTime = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/GameJoinCard/Telemetry/useLogActionsResolveTime")

local dataStatus = DataHydration.DataStatus

local v7 = DataHydration.Presence.PresenceStore.get()

local FFlagProfileCTAHydratePresenceFromMetadata = require("@game/CorePackages/Workspace/Packages/_Index/GameJoinCard/DataHydration/FFlagProfileCTAHydratePresenceFromMetadata")

local v8 = {
	universeId = "",
	lastLocation = "",
	userPresenceType = "",
	placeId = "",
	rootPlaceId = "",
	gameId = ""
}

local v9 = { skipFetch = true }

local function MobileGameJoinCardContainer()
	local v10

	if FFlagMobileGameJoinCardEDPFromTitle or FFlagMobileGameJoinCardEDPFromThumbnail or FFlagGameJoinCardChatEntryPoint or fFlagJoinabilityCTARefactor then
		v10 = useDispatch()
	else
		v10 = nil
	end

	local v11 = useNavigation()

	local v12 = if fFlagMobileGameJoinCardGamepadSupport then useNavigationFocus() else nil
	local v13 = v11.getParam("userId") or ""
	local param = v11.getParam("homepageCarouselAbsolutePosition")

	local v14 = if fFlagGameJoinCardSourceAttribution then v11.getParam("joinSource") else nil

	local v15 = React.useCallback(function()
		v11.goBack()
	end, { v11 })
	local v16

	if fFlagGameJoinCardAnalyticsCardId then
		v16 = React.useMemo(function()
			return HttpService:GenerateGUID(false)
		end, {})
	else
		v16 = nil
	end

	local v17 = useRoactService(appEventIngestService)
	local v18 = useRoactService(appGuiService)

	local v19 = if FFlagMobileGameJoinCardEDPFromTitle or FFlagMobileGameJoinCardEDPFromThumbnail then useRoactService(appSessionService) else nil

	local v20 = useAppPolicy(function(p2)
		return p2.getCanUsePlatformChat()
	end)

	local userId = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or "")
	local v21

	if fFlagFriendSortedByPresenceSignalsImplementation then
		local v22 = React.useMemo(function()
			return Signals.createComputed(function(p2)
				local getPresenceByUserId = v7.GetPresenceByUserId
				local v24 = if fFlagJoinabilityCTARefactor and FFlagProfileCTAHydratePresenceFromMetadata then v9 else nil
				return getPresenceByUserId(v13, v24).data(p2)
			end)
		end, { v13 })

		v21 = SignalsReact.useSignalState(v22)
	else
		local v22 = useQuery(ApolloLocalState.queries.onlineFriendsByUserId, {
			fetchPolicy = "cache-only",
			variables = { userId = userId, sort = 1 }
		})

		v21 = React.useMemo(function()
			local onlineFriendsByUserId = v22.data and v22.data.onlineFriendsByUserId

			if not onlineFriendsByUserId then
				return nil
			end

			for k, onlineFriend in onlineFriendsByUserId do
				if onlineFriend.id == v13 then
					return onlineFriend.presence
				end
			end

			return nil
		end, { v22.data, v13 })
	end

	local v22 = fFlagCoplayHistoryGameJoinCard
		and v21
		and tostring(v21.universeId) ~= ""
		and v21.userPresenceType == presenceTypes.InGame
		and {
			universeId = tostring(v21.universeId),
			experienceName = v21.lastLocation,
			userPresenceType = v21.userPresenceType
		}
		or { universeId = "", experienceName = "", userPresenceType = nil }

	local state, setState = React.useState(v22)

	React.useEffect(function()
		if
			not v21
			or tostring(v21.universeId) == ""
			or fFlagCoplayHistoryGameJoinCard and v21.userPresenceType ~= presenceTypes.InGame
		then
			return
		end

		local v24 = {
			universeId = tostring(v21.universeId),
			experienceName = v21.lastLocation,
			userPresenceType = 0
		}
		local v25 = if fFlagCoplayHistoryGameJoinCard then v21.userPresenceType else nil
		v24.userPresenceType = v25
		setState(v24)
	end, { v21 })

	local universeId = state.universeId
	local source

	if fFlagCoplayHistoryGameJoinCard then
		local v23 = resolveGameJoinCardUniverse(
			v11.getParam("isCoplayInviteCard"),
			v11.getParam("universeId"),
			state.userPresenceType,
			state.universeId
		)

		universeId = v23.universeId
		source = v23.source
	end

	local v23 = state.experienceName

	React.useEffect(function()
		if v13 == "" then
			return
		end

		local v24

		if fFlagCoplayHistoryGameJoinCard then
			if universeId ~= "" then
				v24 = universeId
			end
		elseif v21 and v21.universeId ~= nil and tostring(v21.universeId) ~= "" then
			v24 = tostring(v21.universeId)
		end

		if fFlagJoinUserCTAsIxpEnabled then
			ixpServiceWrapper:LogFlagLinkedUserLayerExposure(fStringJoinUserCTAsIxpLayer)
		end

		useGameJoinCardAnalytics.logGameJoinCardPageLoaded({
			friendId = v13,
			universeId = v24,
			absolutePosition = param,
			joinGameCardId = if fFlagGameJoinCardAnalyticsCardId then v16 else nil
		})
	end, {})
	local v24

	if fFlagSocialCarouselBuildPresence then
		v24 = usePlayerName(v13)
	elseif fFlagSocialCarouselUseProfileStore then
		local v25 = React.useMemo(function()
			return v5.fetchNamesByUserIds({ v13 })
		end, { v13 })

		local v26 = React.useMemo(function()
			return Signals.createComputed(function(p2)
				local v27 = v25(p2)
				local v28 = v27 and v27.data and v27.data[1]

				if v28 and v28.names then
					return (v28.names.getCombinedName(p2))
				end

				return nil
			end)
		end, { v25 })

		v24 = SignalsReact.useSignalState(v26) or ""
	else
		local useUserProfilesFetch = UserProfiles.Hooks.useUserProfilesFetch
		local v25 = {
			userIds = { v13 },
			query = 0
		}

		local v26 = if fFlagUserProfilePlatformProfile then UserProfiles.Queries.userProfilesCombinedNameByUserIds else UserProfiles.Queries.userProfilesCombinedAndPlatformByUserIds
		v25.query = v26
		local v27 = useUserProfilesFetch(v25)

		v24 = React.useMemo(function()
			if v27.data then
				return UserProfiles.Selectors.getCombinedNameFromId(v27.data, v13) or ""
			end

			return ""
		end, { v27.data, v13 })
	end

	local rootPlaceId = if v21 and v21.rootPlaceId ~= nil then tostring(v21.rootPlaceId) else nil
	local v25

	if fFlagCoplayHistoryGameJoinCard then
		local v27 = if source == UniverseSource.Coplay then universeId else nil
		v25 = v6(v27, fFlagMobileGameJoinCardVideo and v11.getParam("isBannerVideoEnabled") == true)

		if source == UniverseSource.Coplay then
			v23 = v25.name or ""
			rootPlaceId = v25.rootPlaceId
		end
	else
		v25 = nil
	end

	local v26 = useExperienceBannerImage(universeId, rootPlaceId)
	local v27

	if FFlagMobileGameJoinCardThumbnail and universeId ~= "" then
		v27 = getRbxThumb(thumbnailType.GameIcon, universeId, thumbnailSize.Medium)
	end

	local useEffect = React.useEffect
	local function fn()
		if universeId == "" or fFlagCoplayHistoryGameJoinCard and v25 and v25.isLoading then
			return
		end

		GameJoinCardTelemetry.logBannerLoadResult(v26.status)
	end

	local status = v26.status

	local v30 = if fFlagCoplayHistoryGameJoinCard and v25 then v25.isLoading else nil
	useEffect(fn, { status, universeId, v30 })

	local v31 = React.useCallback(function()
		if not fFlagJoinabilityCTARefactor then
			v11.goBack()
		end
	end, { v11 })

	local v32 = useAgeCheckCompletionLogger(universeId)
	local v33

	if fFlagGameJoinCardSourceAttribution then
		v33 = React.useMemo(function()
			if v14 == nil then
				return nil
			end

			return { context = v14.surface, subpage = v14.subpage }
		end, { v14 })
	end

	local v35 = {
		isHomePageCarousel = not fFlagGameJoinCardSourceAttribution or v14 == nil,
		analyticProps = v33,
		joinAttemptOrigin = 0,
		presence = 0,
		onBeforeJoin = 0,
		onAgeCheckCompletion = 0
	}

	local v36 = if fFlagGameJoinCardSourceAttribution and v14 ~= nil then v14.surface else nil
	v35.joinAttemptOrigin = v36

	v35.presence = v21 or v8
	v35.onBeforeJoin = v31
	v35.onAgeCheckCompletion = v32
	local v37 = useJoinUserInExperience(v13, v35)
	local v38

	if fFlagMobileGameJoinCardVideo then
		local v41

		if fFlagCoplayHistoryGameJoinCard and v25 and source == UniverseSource.Coplay then
			v41 = v25.playabilityStatus
		else
			v41 = v37.cachedPlayabilityStatus
		end

		v38 = useJoinCardBannerVideoId(universeId, v41, v11.getParam("isBannerVideoEnabled") == true)
	end

	local v39 = if fFlagMobileGameJoinCardVideo then v11.getParam("videoPlaybackContext") else nil
	local v40, v41, v42

	if fFlagJoinabilityCTARefactor then
		v40, v41 = useJoinUserActions(
			v13,
			true,
			`{tostring(v21 and v21.userPresenceType)}:{tostring(v21 and v21.universeId)}:{tostring(v21 and v21.placeId)}:{tostring(v21 and v21.rootPlaceId)}:{tostring(v37.ageCheckRequired)}`
		)
		v42 = useLocalization(Actions.TextKeys)

		if FFlagMobileGameJoinCardServerChatWithName then
			v42.chatWithName = useLocalization({
				chatWithName = {
					"Feature.Home.PeopleList.ChatWith",
					username = v24
				}
			}).chatWithName
		end
	end

	useLogActionsResolveTime(if fFlagJoinabilityCTARefactor then v41 else nil, true, gameJoinCardSurface.Mobile)

	local v48 = useAgeCheckPressLogger({
		userId = v13,
		universeId = universeId,
		absolutePosition = param,
		joinGameCardId = if fFlagGameJoinCardAnalyticsCardId then v16 else nil,
		joinAgeCheckUpsellFlow = v37.joinAgeCheckUpsellFlow
	})
	local v49

	if fFlagJoinabilityCTARefactor then
		v49 = v41 == dataStatus.Ready and containsAction(v40, userCtaAction.UnlockExperience)
	else
		v49 = v37.ageCheckRequired == true
	end

	React.useEffect(function()
		if not v49 or universeId == "" then
			return
		end

		useGameJoinCardAnalytics.logJoinCardAgeCheckUpsellImpression({ universeId = universeId })
	end, { v49, universeId })

	local v50 = React.useCallback(function()
		local v51 = v13

		if v51 ~= "" then
			local logGameJoinCardButtonEvent = useGameJoinCardAnalytics.logGameJoinCardButtonEvent
			local joinGame = gameJoinCardButtonAction.JoinGame
			local v53 = if universeId ~= "" then universeId else nil
			logGameJoinCardButtonEvent(joinGame, {
				friendId = v51,
				universeId = v53,
				absolutePosition = param,
				joinGameCardId = if fFlagGameJoinCardAnalyticsCardId then v16 else nil
			})
		end

		if v51 == "" or not v21 then
			return
		end

		local v52 = (v21.placeId == nil or tostring(v21.placeId) == "") and "" or tostring(v21.placeId)

		local rootPlaceId2 = tonumber(v21.rootPlaceId)

		if v52 == "" or rootPlaceId2 == nil then
			return
		end

		gamePlayIntent(v17, peopleListInHomePage, {
			placeId = v52,
			rootPlaceId = rootPlaceId2,
			friendId = v51,
			joinAttemptId = HttpService:GenerateGUID(false)
		})
	end, dependencyArray(v13, universeId, param, v21))

	local v51 = React.useCallback(function()
		local v52 = if fFlagEnableSplitPane then v11.push else v11.navigate
		v52(appPage.ProfilePlatform, { detail = v13 })
	end, { v11, v13 })

	local v52 = React.useCallback(function(p2)
		if v13 ~= "" then
			local v53 = {
				friendId = v13,
				universeId = nil,
				absolutePosition = nil,
				joinGameCardId = nil
			}
			local v54 = if universeId ~= "" then universeId else nil
			v53.universeId = v54
			v53.absolutePosition = param
			v53.joinGameCardId = if fFlagGameJoinCardAnalyticsCardId then v16 else nil

			if p2 == viewProfileSourceValues.UserTile then
				useGameJoinCardAnalytics.logGameJoinCardButtonEvent(gameJoinCardButtonAction.OpenProfileFromUserTile, v53)
			elseif p2 == viewProfileSourceValues.ViewProfileButton then
				useGameJoinCardAnalytics.logGameJoinCardButtonEvent(gameJoinCardButtonAction.OpenProfileFromViewProfile, v53)
			end
		end

		v51()
	end, dependencyArray(v51, v13, universeId, param))
	local v53

	if FFlagMobileGameJoinCardEDPFromTitle or FFlagMobileGameJoinCardEDPFromThumbnail then
		local function fn2()
			local v54 = if fFlagCoplayHistoryGameJoinCard then rootPlaceId else v21 and v21.rootPlaceId
			local v55 = if v54 == nil or tostring(v54) == "" then universeId else tostring(v54)

			local v56 = param or 0

			if v19 then
				setGamePlaySession(v19, sessionType.StructuralIdentifier.GameDetailSource, false)
			end

			gameDetailReferral(v17, "home", {
				ad = "no",
				friendId = v13,
				pg = "home",
				pid = v55,
				pos = v56,
				rowOnPage = 1,
				sortPos = v56,
				tis = 1,
				universeId = universeId
			})

			v10(openGameDetails(universeId, v11))
		end

		v53 = React.useCallback(fn2, {
			v10,
			v11,
			universeId,
			v21,
			param,
			v13,
			v17,
			v19,
			if fFlagCoplayHistoryGameJoinCard then rootPlaceId else nil
		})
	else
		v53 = nil
	end

	local v54

	if FFlagMobileGameJoinCardEDPFromTitle or FFlagMobileGameJoinCardEDPFromThumbnail then
		v54 = React.useCallback(function(p2)
			if v13 ~= "" then
				local v55 = {
					friendId = v13,
					universeId = nil,
					absolutePosition = nil,
					joinGameCardId = nil
				}
				local v56 = if universeId ~= "" then universeId else nil
				v55.universeId = v56
				v55.absolutePosition = param
				v55.joinGameCardId = if fFlagGameJoinCardAnalyticsCardId then v16 else nil
				local v58

				if p2 == viewEDPsourceValues.Thumbnail then
					v58 = gameJoinCardButtonAction.ViewExperienceDetailsFromThumbnail
				elseif p2 == viewEDPsourceValues.Title then
					v58 = gameJoinCardButtonAction.ViewExperienceDetailsFromTitle
				end

				if v58 then
					useGameJoinCardAnalytics.logGameJoinCardButtonEvent(v58, v55)
				end
			end

			if universeId ~= "" then
				v53()
			end
		end, { v53, universeId, v13, param, v16 })
	end

	local v55 = React.useCallback(function()
		v50()
		v37.joinExperience()
	end, dependencyArray(v50, v37))

	local v56 = React.useCallback(function()
		if v13 == "" then
			return
		end

		local logGameJoinCardButtonEvent = useGameJoinCardAnalytics.logGameJoinCardButtonEvent
		local chat = gameJoinCardButtonAction.Chat
		local v57 = {
			friendId = v13,
			universeId = nil,
			absolutePosition = nil,
			joinGameCardId = nil
		}
		local v58 = if universeId ~= "" then universeId else nil
		v57.universeId = v58
		v57.absolutePosition = param
		v57.joinGameCardId = if fFlagGameJoinCardAnalyticsCardId then v16 else nil
		logGameJoinCardButtonEvent(chat, v57)

		if FFlagGameJoinCardChatEntryPoint then
			v10(enteredChatFromEntryPoint(chatEntryPointNames.GameJoinCard))
		end

		v18:BroadcastNotification(v13, notificationType.LAUNCH_CONVERSATION)
	end, dependencyArray(v13, universeId, param, v11, v18, v10))
	local v57, joinCardActions

	if fFlagJoinabilityCTARefactor then
		v57 = v41 == dataStatus.NotReady
		joinCardActions = {}

		if v41 == dataStatus.Ready and v42 ~= nil then
			local resolveJoinCardActions = Actions.resolveJoinCardActions
			local v58 = {
				localized = v42,
				userId = v13,
				telemetry = 0,
				presence = 0,
				experience = 0,
				eventIngest = 0,
				dispatch = 0,
				guiService = 0,
				navigation = 0,
				joinAgeCheckUpsellFlow = 0
			}
			local v60 = if universeId ~= "" then universeId else nil
			v58.telemetry = {
				universeId = v60,
				absolutePosition = param,
				joinGameCardId = if fFlagGameJoinCardAnalyticsCardId then v16 else nil
			}

			local v63 = if v21 and v21.placeId ~= nil then tostring(v21.placeId) else nil
			local v64

			if fFlagCoplayHistoryGameJoinCard then
				if v21 and v21.rootPlaceId ~= nil then
					v64 = tostring(v21.rootPlaceId)
				end
			else
				v64 = rootPlaceId
			end

			v58.presence = { placeId = v63, rootPlaceId = v64 }

			v58.experience = {
				isLoading = v37.isLoading,
				isInExperience = v37.isInExperience,
				joinExperience = v37.joinExperience,
				playExperience = v37.playExperience
			}

			v58.eventIngest = v17
			v58.dispatch = v10
			v58.guiService = v18
			v58.navigation = v11
			v58.joinAgeCheckUpsellFlow = v37.joinAgeCheckUpsellFlow
			local joinCardActions2 = resolveJoinCardActions(v40, v58)

			for k, joinCardAction in joinCardActions2 do
				if not (joinCardAction.id ~= userCtaAction.Chat or v20) then
					continue
				end

				if
					joinCardAction.id == userCtaAction.ViewProfile
					or joinCardAction.id == userCtaAction.Chat
				then
					joinCardAction.keepOpenOnActivate = true
				end

				table.insert(joinCardActions, joinCardAction)
			end
		end
	else
		v57 = false
	end

	local createElement = React.createElement
	local v59 = {
		isNavigationFocused = v12,
		onClose = v15,
		onJoin = v55,
		onViewProfile = v52,
		onViewExperienceDetails = v54,
		onChat = v56,
		canUsePlatformChat = v20,
		userId = v13,
		universeId = universeId,
		homepageCarouselAbsolutePosition = param,
		playerName = v24,
		experienceName = v23,
		bannerImageUrl = v26.url,
		thumbnailImageUrl = v27,
		bannerVideoId = v38,
		bannerVideoPlaybackContext = v39,
		isLoading = v37.isLoading,
		isInExperience = v37.isInExperience,
		ageCheckRequired = v37.ageCheckRequired,
		onAgeCheckPressed = v48,
		wasPlayabilityCached = v37.playabilityFromCache,
		actions = not fFlagJoinabilityCTARefactor and {} or joinCardActions,
		areActionsLoading = 0,
		isCoplayInviteCard = 0
	}

	if not fFlagJoinabilityCTARefactor then
		v57 = nil
	end

	v59.areActionsLoading = v57
	local v60 = if fFlagCoplayHistoryGameJoinCard then source == UniverseSource.Coplay else nil
	v59.isCoplayInviteCard = v60
	return createElement(MobileGameJoinCard, v59)
end

return MobileGameJoinCardContainer
