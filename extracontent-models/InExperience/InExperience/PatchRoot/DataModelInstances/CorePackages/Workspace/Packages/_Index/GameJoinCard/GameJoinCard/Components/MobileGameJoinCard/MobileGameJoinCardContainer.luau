local parent = script.Parent.Parent.Parent.Parent
local HttpService = game:GetService("HttpService")

local React = require(parent.React)

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local FFlagMobileGameJoinCardEDPFromTitle = require(GameJoinCard.Flags.FFlagMobileGameJoinCardEDPFromTitle)
local FFlagMobileGameJoinCardEDPFromThumbnail = require(GameJoinCard.Flags.FFlagMobileGameJoinCardEDPFromThumbnail)
local FFlagGameJoinCardChatEntryPoint = require(GameJoinCard.Flags.FFlagGameJoinCardChatEntryPoint)
local SharedFlags = require(parent.SharedFlags)
local FFlagMobileGameJoinCardVideo = SharedFlags.FFlagMobileGameJoinCardVideo
local useJoinCardBannerVideoId = require(GameJoinCard.Hooks.useJoinCardBannerVideoId)

local AnalyticsConstants = require(script.Parent.Parent.Parent.Analytics.AnalyticsConstants)
local GameJoinCardButtonAction = AnalyticsConstants.GameJoinCardButtonAction
local GameJoinCardSurface = AnalyticsConstants.GameJoinCardSurface
local viewEDPsourceValues = AnalyticsConstants.viewEDPsourceValues
local viewProfileSourceValues = AnalyticsConstants.viewProfileSourceValues
local useGameJoinCardAnalytics = require(script.Parent.Parent.Parent.Analytics.useGameJoinCardAnalytics)
local useAgeCheckUpsellAnalytics = require(script.Parent.Parent.Parent.Analytics.useAgeCheckUpsellAnalytics)
local useAgeCheckCompletionLogger = useAgeCheckUpsellAnalytics.useAgeCheckCompletionLogger
local useAgeCheckPressLogger = useAgeCheckUpsellAnalytics.useAgeCheckPressLogger
local GameJoinCardTelemetry = require(script.Parent.Parent.Parent.Telemetry.GameJoinCardTelemetry)
local FFlagMobileGameJoinCardThumbnail = require(script.Parent.Parent.Parent.Flags.FFlagMobileGameJoinCardThumbnail)
local Foundation = require(parent.Foundation)
local getRbxThumb = Foundation.Utility.getRbxThumb
local ThumbnailType = Foundation.Enums.ThumbnailType
local ThumbnailSize = Foundation.Enums.ThumbnailSize
local RobloxAppEnums = require(parent.RobloxAppEnums)
local RoactUtils = require(parent.RoactUtils)
local SocialExperienceJoin = require(parent.SocialExperienceJoin)
local Navigation = require(parent.Navigation)
local useNavigation = Navigation.useNavigation
local Navigation2 = require(parent.Navigation)
local useNavigationFocus = Navigation2.useNavigationFocus
local usePlayerName = require(GameJoinCard.Hooks.usePlayerName)

local ApolloClient = require(parent.ApolloClient)
local useQuery = ApolloClient.useQuery
local ApolloLocalState = require(parent.ApolloLocalState)
local Players = game:GetService("Players")

local UserProfiles = require(parent.UserProfiles)
local SocialCommon = require(parent.SocialCommon)
local ChatEntryPointNames = SocialCommon.Enums.ChatEntryPointNames
local PresenceTypes = SocialCommon.Enums.PresenceTypes
local EnteredChatFromEntryPoint = SocialCommon.Actions.EnteredChatFromEntryPoint
require(parent.VideoUtils)

local SharedFlags2 = require(parent.SharedFlags)

local FFlagSocialCarouselUseProfileStore = SharedFlags2.FFlagSocialCarouselUseProfileStore
local FFlagUserProfilePlatformProfile = SharedFlags2.FFlagUserProfilePlatformProfile
local FFlagSocialCarouselBuildPresence = SharedFlags2.FFlagSocialCarouselBuildPresence

local FFlagFriendSortedByPresenceSignalsImplementation = SharedFlags2.FFlagFriendSortedByPresenceSignalsImplementation
local FFlagEnableSplitPane = SharedFlags2.FFlagEnableSplitPane
local FFlagGameJoinCardAnalyticsCardId = SharedFlags2.FFlagGameJoinCardAnalyticsCardId
local FFlagGameJoinCardSourceAttribution = SharedFlags2.FFlagGameJoinCardSourceAttribution
local FFlagJoinabilityCTARefactor = SharedFlags2.FFlagJoinabilityCTARefactor
local FFlagJoinUserCTAsIxpEnabled = SharedFlags2.FFlagJoinUserCTAsIxpEnabled
local FStringJoinUserCTAsIxpLayer = SharedFlags2.FStringJoinUserCTAsIxpLayer
local FFlagMobileGameJoinCardGamepadSupport = SharedFlags2.FFlagMobileGameJoinCardGamepadSupport
local FFlagCoplayHistoryGameJoinCard = SharedFlags2.FFlagCoplayHistoryGameJoinCard
local ixpServiceWrapper

if FFlagJoinUserCTAsIxpEnabled then
	local IXPServiceWrapper = require(parent.IXPServiceWrapper)
	ixpServiceWrapper = IXPServiceWrapper.IXPServiceWrapper
else
	ixpServiceWrapper = nil
end

local DataHydration = require(parent.DataHydration)
local UserCtaCommon = require(parent.UserCtaCommon)
local UserCtaAction = UserCtaCommon.Enums.UserCtaAction
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local v

if FFlagSocialCarouselUseProfileStore then
	v = UserProfiles.Stores.UserProfileStore.get()
else
	v = nil
end

local GameDetail = require(parent.GameDetail)
local useExperienceBannerImage = GameDetail.useExperienceBannerImage
local OpenGameDetails = GameDetail.OpenGameDetails
local DiscoveryAnalytics = require(parent.DiscoveryAnalytics)
local gamePlayIntent = DiscoveryAnalytics.Events.gamePlayIntent
local gameDetailReferral = DiscoveryAnalytics.Events.gameDetailReferral
local PeopleListInHomePage = DiscoveryAnalytics.Constants.Context.PeopleListInHomePage
local RoactServiceTags = require(parent.RoactServiceTags)
local AppEventIngestService = RoactServiceTags.AppEventIngestService
local AppGuiService = RoactServiceTags.AppGuiService
local AppSessionService = RoactServiceTags.AppSessionService
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useRoactService = RobloxAppHooks.useRoactService
local RobloxAppSessionization = require(parent.RobloxAppSessionization)
local SetGamePlaySession = RobloxAppSessionization.SetGamePlaySession
local SessionType = RobloxAppSessionization.SessionType

local UniversalAppPolicy = require(parent.UniversalAppPolicy)
local useAppPolicy = UniversalAppPolicy.useAppPolicy

local AppPage = RobloxAppEnums.AppPage
local NotificationType = RobloxAppEnums.NotificationType

local dependencyArray = RoactUtils.Hooks.dependencyArray
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useJoinUserInExperience = SocialExperienceJoin.useJoinUserInExperience

local MobileGameJoinCard = require(script.Parent.MobileGameJoinCard)

local FFlagMobileGameJoinCardServerChatWithName = require(GameJoinCard.Flags.FFlagMobileGameJoinCardServerChatWithName)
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

local v2 = DataHydration.Presence.PresenceStore.get()

local FFlagProfileCTAHydratePresenceFromMetadata = require(parent.DataHydration.FFlagProfileCTAHydratePresenceFromMetadata)

local v3 = {
	universeId = "",
	lastLocation = "",
	userPresenceType = "",
	placeId = "",
	rootPlaceId = "",
	gameId = ""
}

local v4 = { skipFetch = true }

local function MobileGameJoinCardContainer()
	local dispatch

	if
		FFlagMobileGameJoinCardEDPFromTitle
		or FFlagMobileGameJoinCardEDPFromThumbnail
		or FFlagGameJoinCardChatEntryPoint
		or FFlagJoinabilityCTARefactor
	then
		dispatch = useDispatch()
	else
		dispatch = nil
	end

	local navigation = useNavigation()
	local isNavigationFocused

	if FFlagMobileGameJoinCardGamepadSupport then
		isNavigationFocused = useNavigationFocus()
	end

	local v5 = navigation.getParam("userId") or ""
	local param = navigation.getParam("homepageCarouselAbsolutePosition")
	local v6

	if FFlagGameJoinCardSourceAttribution then
		v6 = navigation.getParam("joinSource")
	else
		v6 = nil
	end

	local onClose = React.useCallback(function()
		navigation.goBack()
	end, { navigation })
	local v7

	if FFlagGameJoinCardAnalyticsCardId then
		v7 = React.useMemo(function()
			return HttpService:GenerateGUID(false)
		end, {})
	else
		v7 = nil
	end

	local eventIngest = useRoactService(AppEventIngestService)
	local guiService = useRoactService(AppGuiService)
	local v8

	if FFlagMobileGameJoinCardEDPFromTitle or FFlagMobileGameJoinCardEDPFromThumbnail then
		v8 = useRoactService(AppSessionService)
	else
		v8 = nil
	end

	local canUsePlatformChat = useAppPolicy(function(p)
		return p.getCanUsePlatformChat()
	end)

	local userId = tostring(Players.LocalPlayer and Players.LocalPlayer.UserId or "")
	local v9

	if FFlagFriendSortedByPresenceSignalsImplementation then
		local v10 = React.useMemo(function()
			return Signals.createComputed(function(p)
				local getPresenceByUserId = v2.GetPresenceByUserId
				local v10

				if FFlagJoinabilityCTARefactor and FFlagProfileCTAHydratePresenceFromMetadata then
					v10 = v4
				end

				return getPresenceByUserId(v5, v10).data(p)
			end)
		end, { v5 })

		v9 = SignalsReact.useSignalState(v10)
	else
		local v10 = useQuery(ApolloLocalState.queries.onlineFriendsByUserId, {
			fetchPolicy = "cache-only",
			variables = { userId = userId, sort = 1 }
		})

		v9 = React.useMemo(function()
			local onlineFriendsByUserId = v10.data and v10.data.onlineFriendsByUserId

			if not onlineFriendsByUserId then
				return nil
			end

			for _, onlineFriend in onlineFriendsByUserId do
				if onlineFriend.id == v5 then
					return onlineFriend.presence
				end
			end

			return nil
		end, { v10.data, v5 })
	end

	local v10 = FFlagCoplayHistoryGameJoinCard
		and v9
		and tostring(v9.universeId) ~= ""
		and v9.userPresenceType == PresenceTypes.InGame
		and {
			universeId = tostring(v9.universeId),
			experienceName = v9.lastLocation,
			userPresenceType = v9.userPresenceType
		}
		or { universeId = "", experienceName = "", userPresenceType = nil }

	local state, setState = React.useState(v10)

	React.useEffect(function()
		if
			not v9
			or tostring(v9.universeId) == ""
			or FFlagCoplayHistoryGameJoinCard and v9.userPresenceType ~= PresenceTypes.InGame
		then
			return
		end

		local v11 = {
			universeId = tostring(v9.universeId),
			experienceName = v9.lastLocation,
			userPresenceType = 0
		}
		local userPresenceType

		if FFlagCoplayHistoryGameJoinCard then
			userPresenceType = v9.userPresenceType
		end

		v11.userPresenceType = userPresenceType
		setState(v11)
	end, { v9 })

	local universeId = state.universeId
	local source

	if FFlagCoplayHistoryGameJoinCard then
		local gameJoinCardUniverse = resolveGameJoinCardUniverse(
			navigation.getParam("isCoplayInviteCard"),
			navigation.getParam("universeId"),
			state.userPresenceType,
			state.universeId
		)

		universeId = gameJoinCardUniverse.universeId
		source = gameJoinCardUniverse.source
	end

	local experienceName = state.experienceName

	React.useEffect(function()
		if v5 == "" then
			return
		end

		local universeId2

		if FFlagCoplayHistoryGameJoinCard then
			if universeId ~= "" then
				universeId2 = universeId
			end
		elseif v9 and v9.universeId ~= nil and tostring(v9.universeId) ~= "" then
			universeId2 = tostring(v9.universeId)
		end

		if FFlagJoinUserCTAsIxpEnabled then
			ixpServiceWrapper:LogFlagLinkedUserLayerExposure(FStringJoinUserCTAsIxpLayer)
		end

		local logGameJoinCardPageLoaded = useGameJoinCardAnalytics.logGameJoinCardPageLoaded
		local v11 = {
			friendId = v5,
			universeId = universeId2,
			absolutePosition = param,
			joinGameCardId = nil
		}
		local joinGameCardId

		if FFlagGameJoinCardAnalyticsCardId then
			joinGameCardId = v7
		end

		v11.joinGameCardId = joinGameCardId
		logGameJoinCardPageLoaded(v11)
	end, {})
	local v11

	if FFlagSocialCarouselBuildPresence then
		v11 = usePlayerName(v5)
	elseif FFlagSocialCarouselUseProfileStore then
		local v12 = React.useMemo(function()
			return v.fetchNamesByUserIds({ v5 })
		end, { v5 })

		local v13 = React.useMemo(function()
			return Signals.createComputed(function(p)
				local v13 = v12(p)
				local v14 = v13 and v13.data and v13.data[1]

				if v14 and v14.names then
					return (v14.names.getCombinedName(p))
				end

				return nil
			end)
		end, { v12 })

		v11 = SignalsReact.useSignalState(v13) or ""
	else
		local useUserProfilesFetch = UserProfiles.Hooks.useUserProfilesFetch
		local v12 = {
			userIds = { v5 },
			query = 0
		}
		local query

		if FFlagUserProfilePlatformProfile then
			query = UserProfiles.Queries.userProfilesCombinedNameByUserIds
		else
			query = UserProfiles.Queries.userProfilesCombinedAndPlatformByUserIds
		end

		v12.query = query
		local v13 = useUserProfilesFetch(v12)

		v11 = React.useMemo(function()
			if v13.data then
				return UserProfiles.Selectors.getCombinedNameFromId(v13.data, v5) or ""
			end

			return ""
		end, { v13.data, v5 })
	end

	local rootPlaceId

	if v9 and v9.rootPlaceId ~= nil then
		rootPlaceId = tostring(v9.rootPlaceId)
	else
		rootPlaceId = nil
	end

	local v12

	if FFlagCoplayHistoryGameJoinCard then
		local v13

		if source == UniverseSource.Coplay then
			v13 = universeId
		end

		v12 = useExperienceDetails(
			v13,
			FFlagMobileGameJoinCardVideo and navigation.getParam("isBannerVideoEnabled") == true
		)

		if source == UniverseSource.Coplay then
			experienceName = v12.name or ""
			rootPlaceId = v12.rootPlaceId
		end
	else
		v12 = nil
	end

	local v13 = useExperienceBannerImage(universeId, rootPlaceId)
	local thumbnailImageUrl

	if FFlagMobileGameJoinCardThumbnail and universeId ~= "" then
		thumbnailImageUrl = getRbxThumb(ThumbnailType.GameIcon, universeId, ThumbnailSize.Medium)
	end

	local useEffect = React.useEffect
	local function fn()
		if universeId == "" or FFlagCoplayHistoryGameJoinCard and v12 and v12.isLoading then
			return
		end

		GameJoinCardTelemetry.logBannerLoadResult(v13.status)
	end

	local status = v13.status
	local v14

	if FFlagCoplayHistoryGameJoinCard and v12 then
		v14 = v12.isLoading
	end

	useEffect(fn, { status, universeId, v14 })

	local onBeforeJoin = React.useCallback(function()
		if not FFlagJoinabilityCTARefactor then
			navigation.goBack()
		end
	end, { navigation })

	local onAgeCheckCompletion = useAgeCheckCompletionLogger(universeId)
	local analyticProps

	if FFlagGameJoinCardSourceAttribution then
		analyticProps = React.useMemo(function()
			if v6 == nil then
				return nil
			end

			return { context = v6.surface, subpage = v6.subpage }
		end, { v6 })
	end

	local v15 = {
		isHomePageCarousel = not FFlagGameJoinCardSourceAttribution or v6 == nil,
		analyticProps = analyticProps,
		joinAttemptOrigin = 0,
		presence = 0,
		onBeforeJoin = 0,
		onAgeCheckCompletion = 0
	}
	local joinAttemptOrigin

	if FFlagGameJoinCardSourceAttribution and v6 ~= nil then
		joinAttemptOrigin = v6.surface
	end

	v15.joinAttemptOrigin = joinAttemptOrigin

	v15.presence = v9 or v3
	v15.onBeforeJoin = onBeforeJoin
	v15.onAgeCheckCompletion = onAgeCheckCompletion
	local v16 = useJoinUserInExperience(v5, v15)
	local bannerVideoId

	if FFlagMobileGameJoinCardVideo then
		local v17

		if FFlagCoplayHistoryGameJoinCard and v12 and source == UniverseSource.Coplay then
			v17 = v12.playabilityStatus
		else
			v17 = v16.cachedPlayabilityStatus
		end

		bannerVideoId = useJoinCardBannerVideoId(universeId, v17, navigation.getParam("isBannerVideoEnabled") == true)
	end

	local bannerVideoPlaybackContext

	if FFlagMobileGameJoinCardVideo then
		bannerVideoPlaybackContext = navigation.getParam("videoPlaybackContext")
	end

	local v17, v18, localized

	if FFlagJoinabilityCTARefactor then
		v17, v18 = useJoinUserActions(
			v5,
			true,
			`{tostring(v9 and v9.userPresenceType)}:{tostring(v9 and v9.universeId)}:{tostring(v9 and v9.placeId)}:{tostring(v9 and v9.rootPlaceId)}:{tostring(v16.ageCheckRequired)}`
		)
		localized = useLocalization(Actions.TextKeys)

		if FFlagMobileGameJoinCardServerChatWithName then
			localized.chatWithName = useLocalization({
				chatWithName = {
					"Feature.Home.PeopleList.ChatWith",
					username = v11
				}
			}).chatWithName
		end
	end

	local v19

	if FFlagJoinabilityCTARefactor then
		v19 = v18
	end

	useLogActionsResolveTime(v19, true, GameJoinCardSurface.Mobile)

	local v20 = {
		userId = v5,
		universeId = universeId,
		absolutePosition = param,
		joinGameCardId = nil,
		joinAgeCheckUpsellFlow = 0
	}
	local joinGameCardId

	if FFlagGameJoinCardAnalyticsCardId then
		joinGameCardId = v7
	end

	v20.joinGameCardId = joinGameCardId
	v20.joinAgeCheckUpsellFlow = v16.joinAgeCheckUpsellFlow
	local onAgeCheckPressed = useAgeCheckPressLogger(v20)
	local v21

	if FFlagJoinabilityCTARefactor then
		if v18 == DataStatus.Ready then
			v21 = containsAction(v17, UserCtaAction.UnlockExperience)
		else
			v21 = false
		end
	else
		v21 = v16.ageCheckRequired == true
	end

	React.useEffect(function()
		if not v21 or universeId == "" then
			return
		end

		useGameJoinCardAnalytics.logJoinCardAgeCheckUpsellImpression({ universeId = universeId })
	end, { v21, universeId })

	local v22 = React.useCallback(function()
		local friendId = v5

		if friendId ~= "" then
			local logGameJoinCardButtonEvent = useGameJoinCardAnalytics.logGameJoinCardButtonEvent
			local joinGame = GameJoinCardButtonAction.JoinGame
			local universeId2

			if universeId ~= "" then
				universeId2 = universeId
			end

			local v22 = {
				friendId = friendId,
				universeId = universeId2,
				absolutePosition = param,
				joinGameCardId = nil
			}
			local joinGameCardId2

			if FFlagGameJoinCardAnalyticsCardId then
				joinGameCardId2 = v7
			end

			v22.joinGameCardId = joinGameCardId2
			logGameJoinCardButtonEvent(joinGame, v22)
		end

		if friendId == "" or not v9 then
			return
		end

		local placeId = (v9.placeId == nil or tostring(v9.placeId) == "") and "" or tostring(v9.placeId)

		local rootPlaceId2 = tonumber(v9.rootPlaceId)

		if placeId == "" or rootPlaceId2 == nil then
			return
		end

		gamePlayIntent(eventIngest, PeopleListInHomePage, {
			placeId = placeId,
			rootPlaceId = rootPlaceId2,
			friendId = friendId,
			joinAttemptId = HttpService:GenerateGUID(false)
		})
	end, dependencyArray(v5, universeId, param, v9))

	local v23 = React.useCallback(function()
		local v23

		if FFlagEnableSplitPane then
			v23 = navigation.push
		else
			v23 = navigation.navigate
		end

		v23(AppPage.ProfilePlatform, { detail = v5 })
	end, { navigation, v5 })

	local onViewProfile = React.useCallback(function(p)
		if v5 ~= "" then
			local v24 = {
				friendId = v5,
				universeId = nil,
				absolutePosition = nil,
				joinGameCardId = nil
			}
			local universeId2

			if universeId ~= "" then
				universeId2 = universeId
			end

			v24.universeId = universeId2
			v24.absolutePosition = param
			local joinGameCardId2

			if FFlagGameJoinCardAnalyticsCardId then
				joinGameCardId2 = v7
			end

			v24.joinGameCardId = joinGameCardId2

			if p == viewProfileSourceValues.UserTile then
				useGameJoinCardAnalytics.logGameJoinCardButtonEvent(
					GameJoinCardButtonAction.OpenProfileFromUserTile,
					v24
				)
			elseif p == viewProfileSourceValues.ViewProfileButton then
				useGameJoinCardAnalytics.logGameJoinCardButtonEvent(
					GameJoinCardButtonAction.OpenProfileFromViewProfile,
					v24
				)
			end
		end

		v23()
	end, dependencyArray(v23, v5, universeId, param))
	local v24

	if FFlagMobileGameJoinCardEDPFromTitle or FFlagMobileGameJoinCardEDPFromThumbnail then
		local useCallback = React.useCallback
		local function fn2()
			local v25

			if FFlagCoplayHistoryGameJoinCard then
				v25 = rootPlaceId
			else
				v25 = v9 and v9.rootPlaceId
			end

			local pid

			if v25 == nil or tostring(v25) == "" then
				pid = universeId
			else
				pid = tostring(v25)
			end

			local v26 = param or 0

			if v8 then
				SetGamePlaySession(v8, SessionType.StructuralIdentifier.GameDetailSource, false)
			end

			gameDetailReferral(eventIngest, "home", {
				ad = "no",
				friendId = v5,
				pg = "home",
				pid = pid,
				pos = v26,
				rowOnPage = 1,
				sortPos = v26,
				tis = 1,
				universeId = universeId
			})

			dispatch(OpenGameDetails(universeId, navigation))
		end

		local v25

		if FFlagCoplayHistoryGameJoinCard then
			v25 = rootPlaceId
		end

		v24 = useCallback(fn2, {
			dispatch,
			navigation,
			universeId,
			v9,
			param,
			v5,
			eventIngest,
			v8,
			v25
		})
	else
		v24 = nil
	end

	local onViewExperienceDetails

	if FFlagMobileGameJoinCardEDPFromTitle or FFlagMobileGameJoinCardEDPFromThumbnail then
		onViewExperienceDetails = React.useCallback(function(p)
			if v5 ~= "" then
				local v25 = {
					friendId = v5,
					universeId = nil,
					absolutePosition = nil,
					joinGameCardId = nil
				}
				local universeId2

				if universeId ~= "" then
					universeId2 = universeId
				end

				v25.universeId = universeId2
				v25.absolutePosition = param
				local joinGameCardId2

				if FFlagGameJoinCardAnalyticsCardId then
					joinGameCardId2 = v7
				end

				v25.joinGameCardId = joinGameCardId2
				local v26

				if p == viewEDPsourceValues.Thumbnail then
					v26 = GameJoinCardButtonAction.ViewExperienceDetailsFromThumbnail
				elseif p == viewEDPsourceValues.Title then
					v26 = GameJoinCardButtonAction.ViewExperienceDetailsFromTitle
				end

				if v26 then
					useGameJoinCardAnalytics.logGameJoinCardButtonEvent(v26, v25)
				end
			end

			if universeId ~= "" then
				v24()
			end
		end, { v24, universeId, v5, param, v7 })
	end

	local onJoin = React.useCallback(function()
		v22()
		v16.joinExperience()
	end, dependencyArray(v22, v16))

	local onChat = React.useCallback(function()
		if v5 == "" then
			return
		end

		local logGameJoinCardButtonEvent = useGameJoinCardAnalytics.logGameJoinCardButtonEvent
		local chat = GameJoinCardButtonAction.Chat
		local v25 = {
			friendId = v5,
			universeId = nil,
			absolutePosition = nil,
			joinGameCardId = nil
		}
		local universeId2

		if universeId ~= "" then
			universeId2 = universeId
		end

		v25.universeId = universeId2
		v25.absolutePosition = param
		local joinGameCardId2

		if FFlagGameJoinCardAnalyticsCardId then
			joinGameCardId2 = v7
		end

		v25.joinGameCardId = joinGameCardId2
		logGameJoinCardButtonEvent(chat, v25)

		if FFlagGameJoinCardChatEntryPoint then
			dispatch(EnteredChatFromEntryPoint(ChatEntryPointNames.GameJoinCard))
		end

		guiService:BroadcastNotification(v5, NotificationType.LAUNCH_CONVERSATION)
	end, dependencyArray(v5, universeId, param, navigation, guiService, dispatch))
	local areActionsLoading, joinCardActions

	if FFlagJoinabilityCTARefactor then
		areActionsLoading = v18 == DataStatus.NotReady
		joinCardActions = {}

		if v18 == DataStatus.Ready and localized ~= nil then
			local resolveJoinCardActions = Actions.resolveJoinCardActions
			local v25 = {
				localized = localized,
				userId = v5,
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
				absolutePosition = param,
				joinGameCardId = nil
			}
			local joinGameCardId2

			if FFlagGameJoinCardAnalyticsCardId then
				joinGameCardId2 = v7
			end

			telemetry.joinGameCardId = joinGameCardId2
			v25.telemetry = telemetry
			local placeId

			if v9 and v9.placeId ~= nil then
				placeId = tostring(v9.placeId)
			end

			local rootPlaceId2

			if FFlagCoplayHistoryGameJoinCard then
				if v9 and v9.rootPlaceId ~= nil then
					rootPlaceId2 = tostring(v9.rootPlaceId)
				end
			else
				rootPlaceId2 = rootPlaceId
			end

			v25.presence = { placeId = placeId, rootPlaceId = rootPlaceId2 }

			v25.experience = {
				isLoading = v16.isLoading,
				isInExperience = v16.isInExperience,
				joinExperience = v16.joinExperience,
				playExperience = v16.playExperience
			}

			v25.eventIngest = eventIngest
			v25.dispatch = dispatch
			v25.guiService = guiService
			v25.navigation = navigation
			v25.joinAgeCheckUpsellFlow = v16.joinAgeCheckUpsellFlow
			local joinCardActions2 = resolveJoinCardActions(v17, v25)

			for _, joinCardAction in joinCardActions2 do
				if not (joinCardAction.id ~= UserCtaAction.Chat or canUsePlatformChat) then
					continue
				end

				if joinCardAction.id == UserCtaAction.ViewProfile or joinCardAction.id == UserCtaAction.Chat then
					joinCardAction.keepOpenOnActivate = true
				end

				table.insert(joinCardActions, joinCardAction)
			end
		end
	else
		areActionsLoading = false
	end

	local createElement = React.createElement
	local v25 = {
		isNavigationFocused = isNavigationFocused,
		onClose = onClose,
		onJoin = onJoin,
		onViewProfile = onViewProfile,
		onViewExperienceDetails = onViewExperienceDetails,
		onChat = onChat,
		canUsePlatformChat = canUsePlatformChat,
		userId = v5,
		universeId = universeId,
		homepageCarouselAbsolutePosition = param,
		playerName = v11,
		experienceName = experienceName,
		bannerImageUrl = v13.url,
		thumbnailImageUrl = thumbnailImageUrl,
		bannerVideoId = bannerVideoId,
		bannerVideoPlaybackContext = bannerVideoPlaybackContext,
		isLoading = v16.isLoading,
		isInExperience = v16.isInExperience,
		ageCheckRequired = v16.ageCheckRequired,
		onAgeCheckPressed = onAgeCheckPressed,
		wasPlayabilityCached = v16.playabilityFromCache,
		actions = not FFlagJoinabilityCTARefactor and {} or joinCardActions,
		areActionsLoading = 0,
		isCoplayInviteCard = 0
	}

	if not FFlagJoinabilityCTARefactor then
		areActionsLoading = nil
	end

	v25.areActionsLoading = areActionsLoading
	local isCoplayInviteCard

	if FFlagCoplayHistoryGameJoinCard then
		isCoplayInviteCard = source == UniverseSource.Coplay
	end

	v25.isCoplayInviteCard = isCoplayInviteCard
	return createElement(MobileGameJoinCard, v25)
end

return MobileGameJoinCardContainer
