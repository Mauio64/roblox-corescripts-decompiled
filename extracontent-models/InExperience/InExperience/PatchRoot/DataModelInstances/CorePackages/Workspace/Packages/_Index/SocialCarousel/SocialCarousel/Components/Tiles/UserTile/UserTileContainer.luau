local IXPService = game:GetService("IXPService")

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local parent = SocialCarousel.Parent
local Cryo = require(parent.Cryo)
local Foundation = require(parent.Foundation)
local GameJoinCard = require(parent.GameJoinCard)
local PlayerContextualMenu = require(parent.PlayerContextualMenu)
local React = require(parent.React)
local Responsive = require(parent.Responsive)
local RobloxAppEnums = require(parent.RobloxAppEnums)
local DataHydration = require(parent.DataHydration)
local DataStatus = DataHydration.DataStatus
local UserProfiles = require(parent.UserProfiles)
local SocialCommon = require(parent.SocialCommon)
local SocialExperienceJoin = require(parent.SocialExperienceJoin)
local useJoinUserInExperience = SocialExperienceJoin.useJoinUserInExperience
local FriendsNetworking = require(parent.FriendsNetworking)
local Enums = FriendsNetworking.Enums
local FriendsCommon = require(parent.FriendsCommon)
local useGetPresenceByUserId = FriendsCommon.Hooks.useGetPresenceByUserId

local SharedFlags = require(parent.SharedFlags)
local FFlagSocialCarouselUseProfileStore = SharedFlags.FFlagSocialCarouselUseProfileStore
local SharedFlags2 = require(parent.SharedFlags)
local FFlagSocialCarouselInGameTitleMarquee = SharedFlags2.FFlagSocialCarouselInGameTitleMarquee
local SharedFlags3 = require(parent.SharedFlags)
local FFlagUserProfilePlatformProfile = SharedFlags3.FFlagUserProfilePlatformProfile
local SharedFlags4 = require(parent.SharedFlags)
local FFlagMobileGameJoinCardVideo = SharedFlags4.FFlagMobileGameJoinCardVideo
local SharedFlags5 = require(parent.SharedFlags)
local FFlagSocialCarouselBuildPresence = SharedFlags5.FFlagSocialCarouselBuildPresence
local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
local v = UserProfiles.Stores.UserProfileStore.get()
local PresenceTypes = SocialCommon.Enums.PresenceTypes
local SocialLuaAnalytics = require(parent.SocialLuaAnalytics)
local enums = SocialLuaAnalytics.Analytics.Enums
local Enums2 = require(SocialCarousel.Common.Enums)
local Localization = require(parent.Localization)
local useSocialCarouselAnalytics = require(SocialCarousel.Analytics.useSocialCarouselAnalytics)
local usePreferredInput = Responsive.usePreferredInput
local UniversalAppPolicy = require(parent.UniversalAppPolicy)
local useAppPolicy = UniversalAppPolicy.useAppPolicy
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useDeviceType = RobloxAppHooks.useDeviceType

local Navigation = require(parent.Navigation)
local useNavigation = Navigation.useNavigation
local RoactUtils = require(parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch

local View = Foundation.View
local AppPage = RobloxAppEnums.AppPage
local useLocalization = Localization.Hooks.useLocalization
local Tile = Enums2.Tile

local UserTile = require(script.Parent.UserTile)
local UserTile2 = require(parent.UserTile)
local UserTileEventHandlers = UserTile2.UserTileEventHandlers
local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local Constants = require(SocialCarousel.Common.Constants)
local TILE_CLICK_TARGETS = Constants.ANALYTICS.TILE_CLICK_TARGETS
local useSocialCarouselContext = require(SocialCarousel.Contexts.useSocialCarouselContext)
local useBuildCard = require(script.Parent.useBuildCard)

local DesktopGameJoinCardContainer = GameJoinCard.DesktopGameJoinCardContainer
local useAgeCheckCompletionLogger = GameJoinCard.Analytics.useAgeCheckUpsellAnalytics.useAgeCheckCompletionLogger
local useGameJoinCardNavigation = GameJoinCard.useGameJoinCardNavigation
local GameJoinCardTTI = GameJoinCard.Telemetry.GameJoinCardTTI

local defineFastString = game:DefineFastString(
	"SocialCarouselVendorImagePath",
	"rbxasset://textures/ui/Shell/Icons/PlatformLogo.png"
)
local SharedFlags6 = require(parent.SharedFlags)
local FFlagEnableSplitPane = SharedFlags6.FFlagEnableSplitPane
local FFlagSocialCarouselEnableUserSeenEvents = require(SocialCarousel.Flags.FFlagSocialCarouselEnableUserSeenEvents)

local FFlagSocialCarouselUseConsolePolicyForCta = require(SocialCarousel.Flags.FFlagSocialCarouselUseConsolePolicyForCta)

local FFlagSocialCarouselFixGameJoinCardDismiss = require(SocialCarousel.Flags.FFlagSocialCarouselFixGameJoinCardDismiss)
local FFlagSocialCarouselShowPlusBadge = require(SocialCarousel.Flags.FFlagSocialCarouselShowPlusBadge)
local SharedFlags7 = require(parent.SharedFlags)
local FFlagSocialCarouselInGamePlayIcon = SharedFlags7.FFlagSocialCarouselInGamePlayIcon
local SharedFlags8 = require(parent.SharedFlags)
local FFlagSocialCarouselInGameTileInstantJoin = SharedFlags8.FFlagSocialCarouselInGameTileInstantJoin
local SharedFlags9 = require(parent.SharedFlags)
local FFlagSocialCarouselInGameTextInstantJoin = SharedFlags9.FFlagSocialCarouselInGameTextInstantJoin
local DiscoveryAnalytics

if FFlagSocialCarouselInGameTileInstantJoin or FFlagSocialCarouselInGameTextInstantJoin then
	DiscoveryAnalytics = require(parent.DiscoveryAnalytics)
else
	DiscoveryAnalytics = nil
end

local HttpService

if FFlagSocialCarouselInGameTileInstantJoin or FFlagSocialCarouselInGameTextInstantJoin then
	HttpService = game:GetService("HttpService")
else
	HttpService = nil
end

local SharedFlags10 = require(parent.SharedFlags)
local FFlagConsoleOpenMobileGameJoinCard = SharedFlags10.FFlagConsoleOpenMobileGameJoinCard
local SharedFlags11 = require(parent.SharedFlags)
local FFlagConsoleOpenGameJoinCard = SharedFlags11.FFlagConsoleOpenGameJoinCard
local SharedFlags12 = require(parent.SharedFlags)
local FFlagShowRequestsInCarouselForAllUsers = SharedFlags12.FFlagShowRequestsInCarouselForAllUsers
local SharedFlags13 = require(parent.SharedFlags)
local FFlagMobileGameJoinCardTTITracking = SharedFlags13.FFlagMobileGameJoinCardTTITracking
local SharedFlags14 = require(parent.SharedFlags)
local FFlagMobileGameJoinCardGamepadSupport = SharedFlags14.FFlagMobileGameJoinCardGamepadSupport
local SharedFlags15 = require(parent.SharedFlags)
local FFlagDesktopGameJoinCardGamepadSupport = SharedFlags15.FFlagDesktopGameJoinCardGamepadSupport
local SharedFlags16 = require(parent.SharedFlags)
local FFlagCoplayHistoryGameJoinCard = SharedFlags16.FFlagCoplayHistoryGameJoinCard
local useFriendCoplayHistory

if FFlagCoplayHistoryGameJoinCard then
	useFriendCoplayHistory = require(SocialCarousel.Hooks.useFriendCoplayHistory)
else
	useFriendCoplayHistory = nil
end

local defineFastFlag = game:DefineFastFlag("EnableFriendCarouselInGameFriendExposureLogging_v2", false)

local defineFastString2 = game:DefineFastString(
	"SocialViewFriendSortInGameFriendsLayer",
	"Social.ViewFriendSortInGameFriends"
)

local function fn(item)
	if FFlagShowRequestsInCarouselForAllUsers and item.tileType == Tile.FriendRequest then
		return Enum.FriendStatus.FriendRequestReceived
	end

	if item.tileType ~= Tile.Recommendation or item.isFriendWithUser then
		return Enum.FriendStatus.Friend
	end

	if item.hasIncomingFriendRequest then
		return Enum.FriendStatus.FriendRequestReceived
	end

	if item.hasPendingFriendRequest then
		return Enum.FriendStatus.FriendRequestSent
	end

	return Enum.FriendStatus.NotFriend
end

local function fn2(p, p2): boolean -- 1 equivalent call inferred from this helper
	return p ~= nil or p2 == DataStatus.Ready or p2 == DataStatus.Failed
end

local function fn3(item, flag: boolean?, presence) -- 1 equivalent call inferred from this helper
	if flag and presence then
		local clone = table.clone(item)
		clone.presence = presence
		return clone
	end

	return item
end

return function(props)
	local ref = React.useRef(nil)
	local v2 = useDispatch()
	local v3 = useNavigation()
	local v4

	if FFlagMobileGameJoinCardGamepadSupport or FFlagDesktopGameJoinCardGamepadSupport then
		v4 = useDeviceType()
	end

	local preferredInput = usePreferredInput()
	local isConsole = preferredInput == Responsive.Input.Directional
	local v5

	if FFlagSocialCarouselUseConsolePolicyForCta or FFlagMobileGameJoinCardGamepadSupport then
		v5 = useAppPolicy(function(p)
			return p.getUseConsoleGameJoinCard()
		end)
	else
		v5 = isConsole
	end

	if FFlagDesktopGameJoinCardGamepadSupport and v4 == RobloxAppEnums.DeviceType.Desktop then
		v5 = false
	end

	local v6 = preferredInput == Responsive.Input.Directional

	local isPhoneOrTablet = v4 == RobloxAppEnums.DeviceType.Phone or v4 == RobloxAppEnums.DeviceType.Tablet
	local v7

	if FFlagMobileGameJoinCardGamepadSupport then
		v7 = isPhoneOrTablet or preferredInput == Responsive.Input.Touch
	else
		v7 = preferredInput == Responsive.Input.Touch
	end

	local v8 = v7 or FFlagConsoleOpenMobileGameJoinCard and v5
	local v9 = useSocialCarouselContext()
	local v10 = useSocialCarouselAnalytics()
	local userPressed = v10.userPressed
	local userSeen = v10.userSeen
	local v11 = useLocalization({
		suggestedLabel = "Feature.Friends.Label.Suggested",
		friendRequestLabel = FFlagShowRequestsInCarouselForAllUsers and "Feature.Friends.Label.FriendRequest" or nil,
		playedWithLabel = FFlagCoplayHistoryGameJoinCard and "Feature.GameJoin.Label.PlayedWith" or nil
	})
	local v12, v13, v14

	if FFlagShowRequestsInCarouselForAllUsers then
		v12 = props.item.tileType == Tile.FriendRequest
		local v15

		if v12 then
			v15 = props.item.id
		end

		v13, v14 = useGetPresenceByUserId(v15)
	else
		v12 = nil
		v13 = nil
	end

	local v15 = React.useMemo(function()
		if not FFlagShowRequestsInCarouselForAllUsers then
			return props.item
		end

		return fn3(props.item, v12, v13) -- inferred equivalent call
	end, { props.item, v12, v13 })
	local v16 = fn2(v13, v14) -- inferred equivalent call
	local v17 = React.useMemo(function()
		if FFlagShowRequestsInCarouselForAllUsers and v12 and v16 then
			local clone = table.clone(props.item)
			clone.presence = v13 or { userPresenceType = PresenceTypes.Offline }

			return clone
		end

		return props.item
	end, { props.item, v12, v13, v16 })

	local subjectPresence = not (FFlagShowRequestsInCarouselForAllUsers and v12) and props.item.presence and {
		locationString = props.item.presence.lastLocation,
		locationPlaceId = props.item.presence.placeId,
		locationRootPlaceId = props.item.presence.rootPlaceId,
		locationUniverseId = props.item.presence.universeId,
		status = props.item.presence.userPresenceType
	} or nil
	local v18, v19, platformProfileId

	if FFlagSocialCarouselUseProfileStore then
		local v20 = React.useMemo(function()
			return v.fetchNamesByUserIds({ props.item.id }, nil, FFlagUserProfilePlatformProfile)
		end, { props.item.id })

		local v21 = React.useMemo(function()
			return Signals.createComputed(function(p)
				local v21 = v20(p)
				local v22 = v21 and v21.data and v21.data[1]

				if v22 and v22.names then
					return (v22.names.getCombinedName(p))
				end

				return nil
			end)
		end, { v20 })

		local v22 = React.useMemo(function()
			return Signals.createComputed(function(p)
				local v22 = v20(p)
				local v23 = v22 and v22.data and v22.data[1]

				if v23 and v23.names then
					return (v23.names.getPlatformName(p))
				end

				return nil
			end)
		end, { v20 })

		v18 = SignalsReact.useSignalState(v21)
		v19 = SignalsReact.useSignalState(v22)

		local v23 = React.useMemo(function()
			return Signals.createComputed(function(p)
				local v23 = v20(p)
				local v24 = v23 and v23.data and v23.data[1]

				if v24 then
					return (v24.getPlatformProfileId(p))
				end

				return nil
			end)
		end, { v20 })

		platformProfileId = SignalsReact.useSignalState(v23)
	else
		local v20 = UserProfiles.Hooks.useUserProfilesFetch({
			userIds = { props.item.id },
			query = UserProfiles.Queries.userProfilesDisplayUserPlatformNamesByUserIds
		})

		v18 = React.useMemo(function()
			if v20.data then
				return UserProfiles.Selectors.getCombinedNameFromId(v20.data, props.item.id)
			end

			return nil
		end, { v20.data })

		v19 = React.useMemo(function()
			if v20.data then
				return UserProfiles.Selectors.getPlatformNameFromId(v20.data, props.item.id)
			end

			return nil
		end, { v20.data })

		platformProfileId = React.useMemo(function()
			if v20.data then
				return UserProfiles.Selectors.getPlatformProfileIdFromId(v20.data, props.item.id)
			end

			return nil
		end, { v20.data, props.item.id })
	end

	local isRobloxSubscriber

	if FFlagSocialCarouselShowPlusBadge then
		isRobloxSubscriber = UserProfiles.Hooks.useIsRobloxSubscriber(props.item.id)
	end

	local state, setState = React.useState(false)
	local setOpenGameJoinCardUserId = v9.setOpenGameJoinCardUserId

	if setOpenGameJoinCardUserId then
		state = v9.openGameJoinCardUserId == props.item.id

		setState = function(p)
			if p then
				setOpenGameJoinCardUserId(props.item.id)
			else
				setOpenGameJoinCardUserId(function(p2: string?)
					return if p2 ~= props.item.id then p2 else nil
				end)
			end
		end
	end

	local v20

	if FFlagSocialCarouselBuildPresence then
		v20 = useBuildCard({
			userId = props.item.id,
			playerName = v18 or "",
			presence = props.item.presence,
			preferredInput = preferredInput,
			isPhoneOrTablet = isPhoneOrTablet,
			anchorRef = ref
		})
	else
		v20 = nil
	end

	local v21

	if FFlagMobileGameJoinCardGamepadSupport then
		v21 = v8
	end

	local v22

	if FFlagMobileGameJoinCardGamepadSupport or FFlagDesktopGameJoinCardGamepadSupport then
		v22 = v5
	end

	local joinSheetUserIdRef

	if FFlagSocialCarouselInGameTitleMarquee then
		joinSheetUserIdRef = v9.joinSheetUserIdRef
	else
		joinSheetUserIdRef = nil
	end

	local v23

	if FFlagShowRequestsInCarouselForAllUsers then
		v23 = React.useCallback(function()
			local v24

			if FFlagEnableSplitPane then
				v24 = v3.push
			else
				v24 = v3.navigate
			end

			v24(AppPage.ProfilePlatform, {
				detail = props.item.id,
				extraProps = { source = enums.Sources.HomePageFriendsCarousel }
			})
		end, { v3, props.item.id })
	else
		v23 = nil
	end

	local v24 = FFlagSocialCarouselInGamePlayIcon

	if v24 then
		if props.item.onActivated == nil and props.item.tileType == Tile.Friend and props.item.presence ~= nil then
			v24 = props.item.presence.userPresenceType == PresenceTypes.InGame
		else
			v24 = false
		end
	end

	local mostFrequentUniverseId, v25

	if FFlagCoplayHistoryGameJoinCard then
		local v26 = not v5 or FFlagConsoleOpenGameJoinCard or FFlagConsoleOpenMobileGameJoinCard and v8

		if v26 then
			if
				props.item.onActivated == nil
				and props.item.tileType == Tile.Friend
				and props.item.presence ~= nil
				and props.item.presence.userPresenceType == PresenceTypes.Online
			then
				local isInBuild = FFlagSocialCarouselBuildPresence and v20.isInBuild
				v26 = not isInBuild
			else
				v26 = false
			end
		end

		local v27 = useFriendCoplayHistory(props.item.id, v26)

		if v26 then
			mostFrequentUniverseId = v27.mostFrequentUniverseId
		else
			mostFrequentUniverseId = nil
		end

		v25 = not (mostFrequentUniverseId == nil)
	else
		v25 = nil
		mostFrequentUniverseId = nil
	end

	local v26

	if FFlagSocialCarouselInGameTileInstantJoin or FFlagSocialCarouselInGameTextInstantJoin then
		v26 = useJoinUserInExperience(props.item.id, {
			isHomePageCarousel = true,
			homepageCarouselAbsolutePosition = props.index,
			presence = props.item.presence,
			onAgeCheckCompletion = useAgeCheckCompletionLogger(not props.item.presence and "" or tostring(props.item.presence.universeId))
		})
	else
		v26 = nil
	end

	local useCallback = React.useCallback
	local function fn4(_, tileClickTarget: string?)
		if
			(FFlagSocialCarouselInGameTileInstantJoin or FFlagSocialCarouselInGameTextInstantJoin)
			and v24
			and not v26.isLoading
			and (FFlagSocialCarouselInGameTileInstantJoin or tileClickTarget ~= TILE_CLICK_TARGETS.AVATAR)
		then
			local presence = props.item.presence
			local placeId = (not presence or presence.placeId == nil) and "" or tostring(presence.placeId)
			local rootPlaceId

			if presence then
				rootPlaceId = tonumber(presence.rootPlaceId)
			end

			if placeId ~= "" and rootPlaceId ~= nil then
				DiscoveryAnalytics.Events.gamePlayIntent(
					v9.eventIngest,
					DiscoveryAnalytics.Constants.Context.PeopleListInHomePage,
					{
						placeId = placeId,
						rootPlaceId = rootPlaceId,
						friendId = props.item.id,
						joinAttemptId = HttpService:GenerateGUID(false)
					}
				)
			end

			userPressed(v17, { absolutePosition = props.index, tileClickTarget = tileClickTarget })

			v26.joinExperience()
		else
			if props.item.onActivated then
				props.item.onActivated(props.item)
			else
				local v27

				if props.item.presence == nil then
					v27 = false
				else
					v27 = props.item.presence.userPresenceType == PresenceTypes.InGame
				end

				local v28 = v5 and v27

				if FFlagShowRequestsInCarouselForAllUsers and v12 and v23 then
					v23()
				elseif
					v28
					and not (FFlagConsoleOpenMobileGameJoinCard and v8 and v27)
					and not FFlagConsoleOpenGameJoinCard
				then
					v2(PlayerContextualMenu.openPlayerContextualMenu({
						subjectUserId = props.item.id,
						subjectPresence = subjectPresence,
						robloxFriendshipStatus = fn(props.item),
						friendshipOriginSourceType = Enums.FriendshipOriginSourceType.FriendRecommendations.rawValue()
					}))
				elseif props.item.presence and props.item.presence.userPresenceType == PresenceTypes.InGame then
					if defineFastFlag then
						IXPService:LogFlagLinkedUserLayerExposure(defineFastString2)
					end

					if v8 then
						if FFlagMobileGameJoinCardTTITracking then
							GameJoinCardTTI.trackMobileCardClickStart()
						end

						if joinSheetUserIdRef ~= nil then
							joinSheetUserIdRef.current = props.item.id
						end

						local navigate = v3.navigate
						local gameJoinCard = AppPage.GameJoinCard
						local v29 = {
							userId = props.item.id,
							homepageCarouselAbsolutePosition = props.index,
							isBannerVideoEnabled = 0,
							videoPlaybackContext = 0
						}
						local isBannerVideoEnabled

						if FFlagMobileGameJoinCardVideo then
							isBannerVideoEnabled = v9.isJoinCardVideoEnabled
						end

						v29.isBannerVideoEnabled = isBannerVideoEnabled
						local videoPlaybackContext

						if FFlagMobileGameJoinCardVideo then
							videoPlaybackContext = v9.videoPlaybackContext
						end

						v29.videoPlaybackContext = videoPlaybackContext
						navigate(gameJoinCard, v29)
					else
						setState(not state)
					end
				elseif FFlagSocialCarouselBuildPresence and v20.isInBuild and v20.canOpen then
					v20.onActivated()
				elseif FFlagCoplayHistoryGameJoinCard and v25 then
					if v8 then
						if FFlagMobileGameJoinCardTTITracking then
							GameJoinCardTTI.trackMobileCardClickStart()
						end

						if joinSheetUserIdRef ~= nil then
							joinSheetUserIdRef.current = props.item.id
						end

						local navigate = v3.navigate
						local gameJoinCard = AppPage.GameJoinCard
						local v29 = {
							userId = props.item.id,
							homepageCarouselAbsolutePosition = props.index,
							universeId = mostFrequentUniverseId,
							isCoplayInviteCard = true,
							isBannerVideoEnabled = 0,
							videoPlaybackContext = 0
						}
						local isBannerVideoEnabled

						if FFlagMobileGameJoinCardVideo then
							isBannerVideoEnabled = v9.isJoinCardVideoEnabled
						end

						v29.isBannerVideoEnabled = isBannerVideoEnabled
						local videoPlaybackContext

						if FFlagMobileGameJoinCardVideo then
							videoPlaybackContext = v9.videoPlaybackContext
						end

						v29.videoPlaybackContext = videoPlaybackContext
						navigate(gameJoinCard, v29)
					else
						setState(not state)
					end
				elseif FFlagShowRequestsInCarouselForAllUsers and v23 then
					v23()
				else
					local v29

					if FFlagEnableSplitPane then
						v29 = v3.push
					else
						v29 = v3.navigate
					end

					v29(AppPage.ProfilePlatform, {
						detail = props.item.id,
						extraProps = { source = enums.Sources.HomePageFriendsCarousel }
					})
				end
			end

			local v27 = { absolutePosition = props.index, tileClickTarget = 0 }

			if not (FFlagSocialCarouselInGamePlayIcon and v24) then
				tileClickTarget = nil
			end

			v27.tileClickTarget = tileClickTarget
			userPressed(v17, v27)
		end
	end

	local item = props.item
	local v27

	if FFlagSocialCarouselInGamePlayIcon then
		v27 = v24
	end

	local joinExperience

	if FFlagSocialCarouselInGameTileInstantJoin or FFlagSocialCarouselInGameTextInstantJoin then
		joinExperience = v26.joinExperience
	end

	local isLoading

	if FFlagSocialCarouselInGameTileInstantJoin or FFlagSocialCarouselInGameTextInstantJoin then
		isLoading = v26.isLoading
	end

	local eventIngest

	if FFlagSocialCarouselInGameTileInstantJoin or FFlagSocialCarouselInGameTextInstantJoin then
		eventIngest = v9.eventIngest
	end

	local v28

	if FFlagSocialCarouselInGameTitleMarquee then
		v28 = joinSheetUserIdRef
	end

	local v29

	if FFlagShowRequestsInCarouselForAllUsers then
		v29 = v12
	end

	local v30

	if FFlagShowRequestsInCarouselForAllUsers then
		v30 = v23
	end

	local v31

	if FFlagShowRequestsInCarouselForAllUsers then
		v31 = v3
	end

	local v32 = {
		item,
		state,
		v27,
		joinExperience,
		isLoading,
		eventIngest,
		v21,
		v22,
		v28,
		FFlagSocialCarouselBuildPresence and v20,
		v29,
		v30,
		v31,
		v17,
		v2,
		userPressed,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil,
		nil
	}

	local index = props.index
	local isJoinCardVideoEnabled

	if FFlagMobileGameJoinCardVideo then
		isJoinCardVideoEnabled = v9.isJoinCardVideoEnabled
	end

	local videoPlaybackContext

	if FFlagMobileGameJoinCardVideo then
		videoPlaybackContext = v9.videoPlaybackContext
	end

	local v42

	if FFlagCoplayHistoryGameJoinCard then
		v42 = v25
	end

	local v43

	if FFlagCoplayHistoryGameJoinCard then
		v43 = mostFrequentUniverseId
	end

	v32[17], v32[18], v32[19], v32[20], v32[21], v32[22], v32[23], v32[24] = v5, index, v8, subjectPresence, isJoinCardVideoEnabled, videoPlaybackContext, v42, v43
	local v44 = useCallback(fn4, v32)
	local onActivated

	if FFlagSocialCarouselInGamePlayIcon then
		onActivated = React.useCallback(function()
			v44(nil, TILE_CLICK_TARGETS.AVATAR)
		end, { v44 })
	else
		onActivated = v44
	end

	local onTextActivated

	if FFlagSocialCarouselInGamePlayIcon then
		onTextActivated = React.useCallback(function()
			v44(nil, TILE_CLICK_TARGETS.TILE_TEXT)
		end, { v44 })
	end

	local onPlayIconActivated

	if FFlagSocialCarouselInGamePlayIcon then
		onPlayIconActivated = React.useCallback(function()
			v44(nil, TILE_CLICK_TARGETS.PLAY_ICON)
		end, { v44 })
	end

	local useMemo = React.useMemo
	local function fn5()
		if FFlagShowRequestsInCarouselForAllUsers and v12 then
			return v11.friendRequestLabel
		end

		if props.item.tileType == Tile.Recommendation then
			return v11.suggestedLabel
		end

		if props.item.presence and props.item.presence.userPresenceType == PresenceTypes.InGame then
			return props.item.presence.lastLocation
		end

		if FFlagCoplayHistoryGameJoinCard and v25 then
			return v11.playedWithLabel
		end

		return nil
	end

	local item2 = props.item

	local friendRequestLabel = v11.friendRequestLabel
	local suggestedLabel = v11.suggestedLabel
	local v50

	if FFlagCoplayHistoryGameJoinCard then
		v50 = v25
	end

	local v51

	if FFlagCoplayHistoryGameJoinCard then
		v51 = v11.playedWithLabel
	end

	local contextualText = useMemo(fn5, { item2, v12, friendRequestLabel, suggestedLabel, v50, v51 })
	local contextualInfo

	if FFlagSocialCarouselBuildPresence and v20.isInBuild then
		contextualInfo = v20.contextualInfo
	end

	local state2, setState2 = React.useState(nil)

	local ref2 = React.useRef(nil)

	local useCallback2 = React.useCallback
	local function fn6()
		if FFlagShowRequestsInCarouselForAllUsers and v23 then
			v23()
		else
			local v54

			if FFlagEnableSplitPane then
				v54 = v3.push
			else
				v54 = v3.navigate
			end

			v54(AppPage.ProfilePlatform, {
				detail = props.item.id,
				extraProps = { source = enums.Sources.HomePageFriendsCarousel }
			})
		end

		userPressed(v17, { absolutePosition = props.index })
	end

	local item3 = props.item
	local index2 = props.index
	local v55

	if FFlagShowRequestsInCarouselForAllUsers then
		v55 = v23
	end

	local navigate

	if not FFlagShowRequestsInCarouselForAllUsers then
		navigate = v3.navigate
	end

	local v56

	if not FFlagShowRequestsInCarouselForAllUsers then
		v56 = v3.push
	end

	local onActivated2 = useCallback2(fn6, { item3, index2, v55, navigate, v56, userPressed, v17 })

	local buttons = React.useMemo(function()
		return {
			{
				onActivated = onActivated2,
				focusEventName = FocusNavigationEventNameEnum.ViewProfile
			},
			{
				onActivated = function() end
			}
		}
	end, { onActivated2 })

	local onCardGuiObjectChanged = React.useCallback(function(current)
		ref2.current = current

		if setState2 then
			setState2(current)
		end
	end, { setState2 })

	React.useEffect(function()
		if v9.unifiedLogging then
			v9.unifiedLogging.tagTileForImpressions(ref, props.index)
		end
	end, { props.index })

	React.useEffect(function()
		v9.onSuccessfulRender(Constants.ANALYTICS.UI_LOADING_EVENTS.CAROUSEL_FRIEND)

		if FFlagSocialCarouselEnableUserSeenEvents and not FFlagShowRequestsInCarouselForAllUsers then
			userSeen(props.item, { absolutePosition = props.index })
		end
	end, {})

	local ref3 = React.useRef(nil)
	React.useEffect(function()
		if
			FFlagShowRequestsInCarouselForAllUsers
			and FFlagSocialCarouselEnableUserSeenEvents
			and (not v12 or v16)
			and ref3.current ~= props.item.id
		then
			ref3.current = props.item.id
			userSeen(v17, { absolutePosition = props.index })
		end
	end, { v17, v12, v16, userSeen, props.item.id, props.index })

	if FFlagShowRequestsInCarouselForAllUsers then
		React.useEffect(function()
			if props.onTileContentChanged then
				props.onTileContentChanged(props.item.id, props.index, v17)
			end
		end, { props.item.id, props.index, v17, props.onTileContentChanged })
	else
		React.useEffect(function()
			if props.onTileContentChanged then
				props.onTileContentChanged(props.item.id, props.index)
			end
		end, { props.item.id, props.index })
	end

	local onClose

	if FFlagSocialCarouselFixGameJoinCardDismiss then
		local id = props.item.id
		onClose = React.useCallback(function()
			if setOpenGameJoinCardUserId then
				setOpenGameJoinCardUserId(function(p: string?)
					return if p ~= id then p else nil
				end)
			elseif setState then
				setState(false)
			end
		end, { id, setOpenGameJoinCardUserId })
	else
		onClose = React.useCallback(function()
			if setState then
				setState(false)
			end
		end, {})
	end

	if FFlagDesktopGameJoinCardGamepadSupport and isConsole then
		isConsole = v4 ~= RobloxAppEnums.DeviceType.Desktop
	end

	if FFlagConsoleOpenGameJoinCard then
		isConsole = v5
	end

	local v62

	if not (FFlagConsoleOpenGameJoinCard and isConsole) then
		if not (FFlagDesktopGameJoinCardGamepadSupport and not isConsole) then
			v62 = state2
		end
	end

	local isFocused = useGameJoinCardNavigation(v62, isConsole and not FFlagConsoleOpenGameJoinCard, ref)

	local presence = props.item.presence
	local v64 = presence and presence.userPresenceType == PresenceTypes.InGame
	local v65

	if state or isFocused then
		v65 = (v64 or FFlagCoplayHistoryGameJoinCard and v25) and subjectPresence ~= nil
	else
		v65 = isFocused
	end

	local v66 = v64 and isConsole and v65
	local v67

	if FFlagCoplayHistoryGameJoinCard then
		v67 = v65 and v64
	else
		v67 = v65
	end

	React.useEffect(function()
		if defineFastFlag and v67 then
			IXPService:LogFlagLinkedUserLayerExposure(defineFastString2)
		end
	end, { v67 })

	local createElement = React.createElement

	local join = Cryo.Dictionary.join

	if not FFlagShowRequestsInCarouselForAllUsers then
		v15 = nil
	end

	local v68 = {
		item = v15,
		itemSize = UDim2.fromScale(1, 1),
		onActivated = onActivated,
		name = 0,
		contextualText = 0,
		overlayIcon = 0,
		contextualInfo = 0,
		contextualInfoIcon = 0,
		tileRef = 0,
		titleIcon = 0,
		isRobloxSubscriber = 0,
		showPlayIcon = 0,
		onPlayIconActivated = 0,
		onTextActivated = 0
	}
	local name

	if props.item.tileType == Tile.Recommendation then
		name = v19
	else
		name = v18
	end

	v68.name = name
	v68.contextualText = contextualText
	local overlayIcon

	if FFlagShowRequestsInCarouselForAllUsers and v12 then
		overlayIcon = Foundation.Enums.IconName.PersonPlus
	end

	v68.overlayIcon = overlayIcon
	local contextualInfo2

	if FFlagSocialCarouselBuildPresence and contextualInfo then
		contextualInfo2 = contextualInfo.text
	end

	v68.contextualInfo = contextualInfo2
	local contextualInfoIcon

	if FFlagSocialCarouselBuildPresence and contextualInfo then
		contextualInfoIcon = contextualInfo.icon
	end

	v68.contextualInfoIcon = contextualInfoIcon

	v68.tileRef = ref
	local titleIcon

	if props.item.tileType == Tile.Recommendation then
		titleIcon = defineFastString
	end

	v68.titleIcon = titleIcon

	if not FFlagSocialCarouselShowPlusBadge then
		isRobloxSubscriber = nil
	end

	v68.isRobloxSubscriber = isRobloxSubscriber
	local showPlayIcon

	if FFlagSocialCarouselInGamePlayIcon then
		showPlayIcon = v24
	end

	v68.showPlayIcon = showPlayIcon

	if not (FFlagSocialCarouselInGamePlayIcon and v24) then
		onPlayIconActivated = nil
	end

	v68.onPlayIconActivated = onPlayIconActivated

	if not (FFlagSocialCarouselInGamePlayIcon and v24) then
		onTextActivated = nil
	end

	v68.onTextActivated = onTextActivated
	local element = createElement(UserTile, join(props, v68))

	local createElement2 = React.createElement
	local v75 = {
		Size = props.itemSize,
		LayoutOrder = props.index,
		BackgroundTransparency = 1,
		ref = ref,
		stateLayer = { affordance = Foundation.Enums.StateLayerAffordance.None }
	}
	local gameJoinCardPopover

	if not (FFlagSocialCarouselBuildPresence and v20.isInBuild or not (subjectPresence and presence)) then
		local createElement3 = React.createElement
		local v78 = {
			layoutOrder = 1,
			playerName = v18 or "",
			platformName = v19 or "",
			platformProfileId = platformProfileId,
			universeId = 0,
			experienceName = 0,
			userId = 0,
			presence = 0,
			anchorRef = 0,
			isOpen = 0,
			onClose = 0,
			homepageCarouselAbsolutePosition = 0,
			showGamepadJoinFocus = 0,
			onCardGuiObjectChanged = 0,
			isFocused = 0,
			isConsole = 0,
			experienceUtilities = 0,
			isCoplayInviteCard = 0
		}
		local universeId

		if FFlagCoplayHistoryGameJoinCard and v65 and mostFrequentUniverseId ~= nil then
			universeId = mostFrequentUniverseId
		else
			universeId = tostring(presence.universeId)
		end

		v78.universeId = universeId

		v78.experienceName = presence.lastLocation
		v78.userId = props.item.id
		v78.presence = presence
		v78.anchorRef = ref
		v78.isOpen = v65 == true
		v78.onClose = onClose
		v78.homepageCarouselAbsolutePosition = props.index
		v78.showGamepadJoinFocus = v66 == true
		v78.onCardGuiObjectChanged = onCardGuiObjectChanged
		v78.isFocused = isFocused
		v78.isConsole = isConsole
		local experienceUtilities

		if FFlagSocialCarouselInGameTileInstantJoin or FFlagSocialCarouselInGameTextInstantJoin then
			experienceUtilities = v26
		end

		v78.experienceUtilities = experienceUtilities
		local isCoplayInviteCard

		if FFlagCoplayHistoryGameJoinCard then
			if v65 == true then
				isCoplayInviteCard = v25 == true
			else
				isCoplayInviteCard = false
			end
		end

		v78.isCoplayInviteCard = isCoplayInviteCard
		gameJoinCardPopover = createElement3(DesktopGameJoinCardContainer, v78)
	end

	local buildJoinCardPopover

	if FFlagSocialCarouselBuildPresence then
		buildJoinCardPopover = v20.popover
	end

	local createElement3 = React.createElement
	local v79 = { tileRef = ref, buttons = nil, onTileActivated = 0 }
	local buttons2

	if v6 then
		buttons2 = buttons
	end

	v79.buttons = buttons2
	function v79.onTileActivated() end

	local v76 = {
		UserTile = element,
		GameJoinCardPopover = gameJoinCardPopover,
		BuildJoinCardPopover = buildJoinCardPopover,
		TileEventHandlers = createElement3(UserTileEventHandlers, v79),
		CardEventHandlers = 0
	}
	local cardEventHandlers

	if v6 and state2 then
		cardEventHandlers = React.createElement(UserTileEventHandlers, {
			tileRef = ref2,
			buttons = buttons,
			onTileActivated = function() end
		})
	end

	v76.CardEventHandlers = cardEventHandlers
	return createElement2(View, v75, v76)
end
