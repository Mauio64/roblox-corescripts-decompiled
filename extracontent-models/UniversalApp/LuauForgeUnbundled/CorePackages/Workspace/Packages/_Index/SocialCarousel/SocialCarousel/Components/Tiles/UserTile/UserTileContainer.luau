local IXPService = game:GetService("IXPService")

local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/Cryo")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/Foundation")
local GameJoinCard = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/GameJoinCard")
local PlayerContextualMenu = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/PlayerContextualMenu")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/React")
local Responsive = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/Responsive")
local RobloxAppEnums = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/RobloxAppEnums")
local dataStatus = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/DataHydration").DataStatus
local UserProfiles = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/UserProfiles")
local SocialCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SocialCommon")
local useJoinUserInExperience = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SocialExperienceJoin").useJoinUserInExperience
local enums = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/NetworkingFriends").Enums
local useGetPresenceByUserId = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/FriendsCommon").Hooks.useGetPresenceByUserId

local fFlagSocialCarouselUseProfileStore = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SharedFlags").FFlagSocialCarouselUseProfileStore
local fFlagSocialCarouselInGameTitleMarquee = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SharedFlags").FFlagSocialCarouselInGameTitleMarquee
local fFlagUserProfilePlatformProfile = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SharedFlags").FFlagUserProfilePlatformProfile
local fFlagMobileGameJoinCardVideo = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SharedFlags").FFlagMobileGameJoinCardVideo
local fFlagSocialCarouselBuildPresence = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SharedFlags").FFlagSocialCarouselBuildPresence
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SignalsReact")
local v5 = UserProfiles.Stores.UserProfileStore.get()
local presenceTypes = SocialCommon.Enums.PresenceTypes
local enums2 = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SocialLuaAnalytics").Analytics.Enums
local Enums = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Common/Enums")
local Localization = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/Localization")
local useSocialCarouselAnalytics = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Analytics/useSocialCarouselAnalytics")
local usePreferredInput = Responsive.usePreferredInput
local useAppPolicy = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/UniversalAppPolicy").useAppPolicy
local useDeviceType = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/RobloxAppHooks").useDeviceType

local useNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/Navigation").useNavigation
local useDispatch = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/RoactUtils").Hooks.RoactRodux.useDispatch

local view = Foundation.View
local appPage = RobloxAppEnums.AppPage
local useLocalization = Localization.Hooks.useLocalization
local tile = Enums.Tile

local module15 = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Components/Tiles/UserTile/UserTile")
local userTileEventHandlers = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/UserTile").UserTileEventHandlers
local focusNavigationEventNameEnum = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/FocusNavigationUtils").FocusNavigationEventNameEnum
local Constants = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Common/Constants")
local TILE_CLICK_TARGETS = Constants.ANALYTICS.TILE_CLICK_TARGETS
local useSocialCarouselContext = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Contexts/useSocialCarouselContext")
local useBuildCard = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Components/Tiles/UserTile/useBuildCard")

local desktopGameJoinCardContainer = GameJoinCard.DesktopGameJoinCardContainer
local useAgeCheckCompletionLogger = GameJoinCard.Analytics.useAgeCheckUpsellAnalytics.useAgeCheckCompletionLogger
local useGameJoinCardNavigation = GameJoinCard.useGameJoinCardNavigation
local gameJoinCardTTI = GameJoinCard.Telemetry.GameJoinCardTTI

local defineFastString = game:DefineFastString(
	"SocialCarouselVendorImagePath",
	"rbxasset://textures/ui/Shell/Icons/PlatformLogo.png"
)
local fFlagEnableSplitPane = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SharedFlags").FFlagEnableSplitPane
local FFlagSocialCarouselEnableUserSeenEvents = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Flags/FFlagSocialCarouselEnableUserSeenEvents")

local FFlagSocialCarouselUseConsolePolicyForCta = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Flags/FFlagSocialCarouselUseConsolePolicyForCta")

local FFlagSocialCarouselFixGameJoinCardDismiss = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Flags/FFlagSocialCarouselFixGameJoinCardDismiss")
local FFlagSocialCarouselShowPlusBadge = require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Flags/FFlagSocialCarouselShowPlusBadge")
local fFlagSocialCarouselInGamePlayIcon = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SharedFlags").FFlagSocialCarouselInGamePlayIcon
local fFlagSocialCarouselInGameTileInstantJoin = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SharedFlags").FFlagSocialCarouselInGameTileInstantJoin
local fFlagSocialCarouselInGameTextInstantJoin = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SharedFlags").FFlagSocialCarouselInGameTextInstantJoin
local v6

if fFlagSocialCarouselInGameTileInstantJoin or fFlagSocialCarouselInGameTextInstantJoin then
	v6 = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/DiscoveryAnalytics")
else
	v6 = nil
end

local HttpService

if fFlagSocialCarouselInGameTileInstantJoin or fFlagSocialCarouselInGameTextInstantJoin then
	HttpService = game:GetService("HttpService")
else
	HttpService = nil
end

local fFlagConsoleOpenMobileGameJoinCard = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SharedFlags").FFlagConsoleOpenMobileGameJoinCard
local fFlagConsoleOpenGameJoinCard = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SharedFlags").FFlagConsoleOpenGameJoinCard
local fFlagShowRequestsInCarouselForAllUsers = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SharedFlags").FFlagShowRequestsInCarouselForAllUsers
local fFlagMobileGameJoinCardTTITracking = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SharedFlags").FFlagMobileGameJoinCardTTITracking
local fFlagMobileGameJoinCardGamepadSupport = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SharedFlags").FFlagMobileGameJoinCardGamepadSupport
local fFlagDesktopGameJoinCardGamepadSupport = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SharedFlags").FFlagDesktopGameJoinCardGamepadSupport
local fFlagCoplayHistoryGameJoinCard = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCarousel/SharedFlags").FFlagCoplayHistoryGameJoinCard

local v7 = if fFlagCoplayHistoryGameJoinCard then require("@game/CorePackages/Workspace/Packages/_Index/SocialCarousel/SocialCarousel/Hooks/useFriendCoplayHistory") else nil

local defineFastFlag = game:DefineFastFlag("EnableFriendCarouselInGameFriendExposureLogging_v2", false)

local defineFastString2 = game:DefineFastString(
	"SocialViewFriendSortInGameFriendsLayer",
	"Social.ViewFriendSortInGameFriends"
)

local function fn(item)
	if fFlagShowRequestsInCarouselForAllUsers and item.tileType == tile.FriendRequest then
		return Enum.FriendStatus.FriendRequestReceived
	end

	if item.tileType ~= tile.Recommendation or item.isFriendWithUser then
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

return function(props)
	local ref = React.useRef(nil)
	local v8 = useDispatch()
	local v9 = useNavigation()
	local v10

	if fFlagMobileGameJoinCardGamepadSupport or fFlagDesktopGameJoinCardGamepadSupport then
		v10 = useDeviceType()
	end

	local v11 = usePreferredInput()
	local v12 = v11 == Responsive.Input.Directional
	local v13

	if FFlagSocialCarouselUseConsolePolicyForCta or fFlagMobileGameJoinCardGamepadSupport then
		v13 = useAppPolicy(function(p2)
			return p2.getUseConsoleGameJoinCard()
		end)
	else
		v13 = v12
	end

	if fFlagDesktopGameJoinCardGamepadSupport and v10 == RobloxAppEnums.DeviceType.Desktop then
		v13 = false
	end

	local v14 = v11 == Responsive.Input.Directional

	local v15 = v10 == RobloxAppEnums.DeviceType.Phone or v10 == RobloxAppEnums.DeviceType.Tablet

	local v17 = (if fFlagMobileGameJoinCardGamepadSupport then v15 or v11 == Responsive.Input.Touch else v11 == Responsive.Input.Touch)
		or fFlagConsoleOpenMobileGameJoinCard and v13

	local v18 = useSocialCarouselContext()
	local v19 = useSocialCarouselAnalytics()
	local userPressed = v19.userPressed
	local userSeen = v19.userSeen
	local v20 = useLocalization({
		suggestedLabel = "Feature.Friends.Label.Suggested",
		friendRequestLabel = fFlagShowRequestsInCarouselForAllUsers and "Feature.Friends.Label.FriendRequest" or nil,
		playedWithLabel = fFlagCoplayHistoryGameJoinCard and "Feature.GameJoin.Label.PlayedWith" or nil
	})
	local v21, v22, v23

	if fFlagShowRequestsInCarouselForAllUsers then
		v21 = props.item.tileType == tile.FriendRequest

		local v25 = if v21 then props.item.id else nil
		v22, v23 = useGetPresenceByUserId(v25)
	else
		v21 = nil
		v22 = nil
	end

	local v24 = React.useMemo(function()
		if not fFlagShowRequestsInCarouselForAllUsers then
			return props.item
		end

		local item = props.item
		local v25 = v22

		if v21 and v25 then
			local clone = table.clone(item)
			clone.presence = v25
			return clone
		end

		return item
	end, { props.item, v21, v22 })
	local v25 = v22 ~= nil or v23 == dataStatus.Ready or v23 == dataStatus.Failed

	local v26 = React.useMemo(function()
		if fFlagShowRequestsInCarouselForAllUsers and v21 and v25 then
			local clone = table.clone(props.item)
			clone.presence = v22 or { userPresenceType = presenceTypes.Offline }

			return clone
		end

		return props.item
	end, { props.item, v21, v22, v25 })

	local v27 = not (fFlagShowRequestsInCarouselForAllUsers and v21) and props.item.presence and {
		locationString = props.item.presence.lastLocation,
		locationPlaceId = props.item.presence.placeId,
		locationRootPlaceId = props.item.presence.rootPlaceId,
		locationUniverseId = props.item.presence.universeId,
		status = props.item.presence.userPresenceType
	} or nil
	local v28, v29, v30

	if fFlagSocialCarouselUseProfileStore then
		local v31 = React.useMemo(function()
			return v5.fetchNamesByUserIds({ props.item.id }, nil, fFlagUserProfilePlatformProfile)
		end, { props.item.id })

		local v32 = React.useMemo(function()
			return Signals.createComputed(function(p2)
				local v33 = v31(p2)
				local v34 = v33 and v33.data and v33.data[1]

				if v34 and v34.names then
					return (v34.names.getCombinedName(p2))
				end

				return nil
			end)
		end, { v31 })

		local v33 = React.useMemo(function()
			return Signals.createComputed(function(p2)
				local v34 = v31(p2)
				local v35 = v34 and v34.data and v34.data[1]

				if v35 and v35.names then
					return (v35.names.getPlatformName(p2))
				end

				return nil
			end)
		end, { v31 })

		v28 = SignalsReact.useSignalState(v32)
		v29 = SignalsReact.useSignalState(v33)

		local v34 = React.useMemo(function()
			return Signals.createComputed(function(p2)
				local v35 = v31(p2)
				local v36 = v35 and v35.data and v35.data[1]

				if v36 then
					return (v36.getPlatformProfileId(p2))
				end

				return nil
			end)
		end, { v31 })

		v30 = SignalsReact.useSignalState(v34)
	else
		local v31 = UserProfiles.Hooks.useUserProfilesFetch({
			userIds = { props.item.id },
			query = UserProfiles.Queries.userProfilesDisplayUserPlatformNamesByUserIds
		})

		v28 = React.useMemo(function()
			if v31.data then
				return UserProfiles.Selectors.getCombinedNameFromId(v31.data, props.item.id)
			end

			return nil
		end, { v31.data })

		v29 = React.useMemo(function()
			if v31.data then
				return UserProfiles.Selectors.getPlatformNameFromId(v31.data, props.item.id)
			end

			return nil
		end, { v31.data })

		v30 = React.useMemo(function()
			if v31.data then
				return UserProfiles.Selectors.getPlatformProfileIdFromId(v31.data, props.item.id)
			end

			return nil
		end, { v31.data, props.item.id })
	end

	local v31 = if FFlagSocialCarouselShowPlusBadge then UserProfiles.Hooks.useIsRobloxSubscriber(props.item.id) else nil

	local state, setState = React.useState(false)
	local setOpenGameJoinCardUserId = v18.setOpenGameJoinCardUserId

	if setOpenGameJoinCardUserId then
		state = v18.openGameJoinCardUserId == props.item.id

		setState = function(p2)
			if p2 then
				setOpenGameJoinCardUserId(props.item.id)
			else
				setOpenGameJoinCardUserId(function(p3)
					if p3 == props.item.id then
						return nil
					end

					return p3
				end)
			end
		end
	end

	local v32

	if fFlagSocialCarouselBuildPresence then
		v32 = useBuildCard({
			userId = props.item.id,
			playerName = v28 or "",
			presence = props.item.presence,
			preferredInput = v11,
			isPhoneOrTablet = v15,
			anchorRef = ref
		})
	else
		v32 = nil
	end

	local v33 = if fFlagMobileGameJoinCardGamepadSupport then v17 else nil
	local v34

	if fFlagMobileGameJoinCardGamepadSupport or fFlagDesktopGameJoinCardGamepadSupport then
		v34 = v13
	end

	local joinSheetUserIdRef = if fFlagSocialCarouselInGameTitleMarquee then v18.joinSheetUserIdRef else nil
	local v35

	if fFlagShowRequestsInCarouselForAllUsers then
		v35 = React.useCallback(function()
			local v36 = if fFlagEnableSplitPane then v9.push else v9.navigate
			v36(appPage.ProfilePlatform, {
				detail = props.item.id,
				extraProps = { source = enums2.Sources.HomePageFriendsCarousel }
			})
		end, { v9, props.item.id })
	else
		v35 = nil
	end

	local v36 = fFlagSocialCarouselInGamePlayIcon

	if v36 then
		if
			props.item.onActivated == nil
			and props.item.tileType == tile.Friend
			and props.item.presence ~= nil
		then
			v36 = props.item.presence.userPresenceType == presenceTypes.InGame
		else
			v36 = false
		end
	end

	local mostFrequentUniverseId, v37

	if fFlagCoplayHistoryGameJoinCard then
		local v38 = not v13 or fFlagConsoleOpenGameJoinCard or fFlagConsoleOpenMobileGameJoinCard and v17

		if v38 then
			if
				props.item.onActivated == nil
				and props.item.tileType == tile.Friend
				and props.item.presence ~= nil
				and props.item.presence.userPresenceType == presenceTypes.Online
			then
				local isInBuild = fFlagSocialCarouselBuildPresence and v32.isInBuild
				v38 = not isInBuild
			else
				v38 = false
			end
		end

		local v39 = v7(props.item.id, v38)
		mostFrequentUniverseId = if v38 then v39.mostFrequentUniverseId else nil
		v37 = not (mostFrequentUniverseId == nil)
	else
		v37 = nil
		mostFrequentUniverseId = nil
	end

	local v38

	if fFlagSocialCarouselInGameTileInstantJoin or fFlagSocialCarouselInGameTextInstantJoin then
		v38 = useJoinUserInExperience(props.item.id, {
			isHomePageCarousel = true,
			homepageCarouselAbsolutePosition = props.index,
			presence = props.item.presence,
			onAgeCheckCompletion = useAgeCheckCompletionLogger(not props.item.presence and "" or tostring(props.item.presence.universeId))
		})
	else
		v38 = nil
	end

	local useCallback = React.useCallback
	local function fn2(p2, tileClickTarget)
		if
			(fFlagSocialCarouselInGameTileInstantJoin or fFlagSocialCarouselInGameTextInstantJoin)
			and v36
			and not v38.isLoading
			and (fFlagSocialCarouselInGameTileInstantJoin or tileClickTarget ~= TILE_CLICK_TARGETS.AVATAR)
		then
			local presence = props.item.presence
			local v39 = (not presence or presence.placeId == nil) and "" or tostring(presence.placeId)
			local rootPlaceId = if presence then tonumber(presence.rootPlaceId) else nil

			if v39 ~= "" and rootPlaceId ~= nil then
				v6.Events.gamePlayIntent(v18.eventIngest, v6.Constants.Context.PeopleListInHomePage, {
					placeId = v39,
					rootPlaceId = rootPlaceId,
					friendId = props.item.id,
					joinAttemptId = HttpService:GenerateGUID(false)
				})
			end

			userPressed(v26, {
				absolutePosition = props.index,
				tileClickTarget = tileClickTarget
			})

			v38.joinExperience()
		else
			if props.item.onActivated then
				props.item.onActivated(props.item)
			else
				local v39

				if props.item.presence == nil then
					v39 = false
				else
					v39 = props.item.presence.userPresenceType == presenceTypes.InGame
				end

				local v40 = v13 and v39

				if fFlagShowRequestsInCarouselForAllUsers and v21 and v35 then
					v35()
				elseif
					v40
					and not (fFlagConsoleOpenMobileGameJoinCard and v17 and v39)
					and not fFlagConsoleOpenGameJoinCard
				then
					v8(PlayerContextualMenu.openPlayerContextualMenu({
						subjectUserId = props.item.id,
						subjectPresence = v27,
						robloxFriendshipStatus = fn(props.item),
						friendshipOriginSourceType = enums.FriendshipOriginSourceType.FriendRecommendations.rawValue()
					}))
				elseif
					props.item.presence
					and props.item.presence.userPresenceType == presenceTypes.InGame
				then
					if defineFastFlag then
						IXPService:LogFlagLinkedUserLayerExposure(defineFastString2)
					end

					if v17 then
						if fFlagMobileGameJoinCardTTITracking then
							gameJoinCardTTI.trackMobileCardClickStart()
						end

						if joinSheetUserIdRef ~= nil then
							joinSheetUserIdRef.current = props.item.id
						end

						local navigate = v9.navigate
						local gameJoinCard = appPage.GameJoinCard
						local v41 = {
							userId = props.item.id,
							homepageCarouselAbsolutePosition = props.index,
							isBannerVideoEnabled = 0,
							videoPlaybackContext = 0
						}

						local v42 = if fFlagMobileGameJoinCardVideo then v18.isJoinCardVideoEnabled else nil
						v41.isBannerVideoEnabled = v42

						local v43 = if fFlagMobileGameJoinCardVideo then v18.videoPlaybackContext else nil
						v41.videoPlaybackContext = v43
						navigate(gameJoinCard, v41)
					else
						setState(not state)
					end
				elseif fFlagSocialCarouselBuildPresence and v32.isInBuild and v32.canOpen then
					v32.onActivated()
				elseif fFlagCoplayHistoryGameJoinCard and v37 then
					if v17 then
						if fFlagMobileGameJoinCardTTITracking then
							gameJoinCardTTI.trackMobileCardClickStart()
						end

						if joinSheetUserIdRef ~= nil then
							joinSheetUserIdRef.current = props.item.id
						end

						local navigate = v9.navigate
						local gameJoinCard = appPage.GameJoinCard
						local v41 = {
							userId = props.item.id,
							homepageCarouselAbsolutePosition = props.index,
							universeId = mostFrequentUniverseId,
							isCoplayInviteCard = true,
							isBannerVideoEnabled = 0,
							videoPlaybackContext = 0
						}

						local v42 = if fFlagMobileGameJoinCardVideo then v18.isJoinCardVideoEnabled else nil
						v41.isBannerVideoEnabled = v42

						local v43 = if fFlagMobileGameJoinCardVideo then v18.videoPlaybackContext else nil
						v41.videoPlaybackContext = v43
						navigate(gameJoinCard, v41)
					else
						setState(not state)
					end
				elseif fFlagShowRequestsInCarouselForAllUsers and v35 then
					v35()
				else
					local v41 = if fFlagEnableSplitPane then v9.push else v9.navigate
					v41(appPage.ProfilePlatform, {
						detail = props.item.id,
						extraProps = { source = enums2.Sources.HomePageFriendsCarousel }
					})
				end
			end

			local v41 = { absolutePosition = props.index, tileClickTarget = 0 }

			if not (fFlagSocialCarouselInGamePlayIcon and v36) then
				tileClickTarget = nil
			end

			v41.tileClickTarget = tileClickTarget
			userPressed(v26, v41)
		end
	end

	local item = props.item
	local v41 = if fFlagSocialCarouselInGamePlayIcon then v36 else nil
	local joinExperience

	if fFlagSocialCarouselInGameTileInstantJoin or fFlagSocialCarouselInGameTextInstantJoin then
		joinExperience = v38.joinExperience
	end

	local isLoading

	if fFlagSocialCarouselInGameTileInstantJoin or fFlagSocialCarouselInGameTextInstantJoin then
		isLoading = v38.isLoading
	end

	local eventIngest

	if fFlagSocialCarouselInGameTileInstantJoin or fFlagSocialCarouselInGameTextInstantJoin then
		eventIngest = v18.eventIngest
	end

	local v42 = if fFlagSocialCarouselInGameTitleMarquee then joinSheetUserIdRef else nil
	local v44 = if fFlagShowRequestsInCarouselForAllUsers then v21 else nil
	local v45 = if fFlagShowRequestsInCarouselForAllUsers then v35 else nil
	local v39 = {
		item,
		state,
		v41,
		joinExperience,
		isLoading,
		eventIngest,
		v33,
		v34,
		v42,
		fFlagSocialCarouselBuildPresence and v32,
		v44,
		v45,
		if fFlagShowRequestsInCarouselForAllUsers then v9 else nil,
		v26,
		v8,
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

	local isJoinCardVideoEnabled = if fFlagMobileGameJoinCardVideo then v18.isJoinCardVideoEnabled else nil
	local videoPlaybackContext = if fFlagMobileGameJoinCardVideo then v18.videoPlaybackContext else nil
	local v48 = if fFlagCoplayHistoryGameJoinCard then v37 else nil
	v39[17], v39[18], v39[19], v39[20], v39[21], v39[22], v39[23], v39[24] = v13, index, v17, v27, isJoinCardVideoEnabled, videoPlaybackContext, v48, if fFlagCoplayHistoryGameJoinCard then mostFrequentUniverseId else nil
	local v50 = useCallback(fn2, v39)
	local v51

	if fFlagSocialCarouselInGamePlayIcon then
		v51 = React.useCallback(function()
			v50(nil, TILE_CLICK_TARGETS.AVATAR)
		end, { v50 })
	else
		v51 = v50
	end

	local v52

	if fFlagSocialCarouselInGamePlayIcon then
		v52 = React.useCallback(function()
			v50(nil, TILE_CLICK_TARGETS.TILE_TEXT)
		end, { v50 })
	end

	local v53

	if fFlagSocialCarouselInGamePlayIcon then
		v53 = React.useCallback(function()
			v50(nil, TILE_CLICK_TARGETS.PLAY_ICON)
		end, { v50 })
	end

	local useMemo = React.useMemo
	local function fn3()
		if fFlagShowRequestsInCarouselForAllUsers and v21 then
			return v20.friendRequestLabel
		end

		if props.item.tileType == tile.Recommendation then
			return v20.suggestedLabel
		end

		if props.item.presence and props.item.presence.userPresenceType == presenceTypes.InGame then
			return props.item.presence.lastLocation
		end

		if fFlagCoplayHistoryGameJoinCard and v37 then
			return v20.playedWithLabel
		end

		return nil
	end

	local item2 = props.item

	local friendRequestLabel = v20.friendRequestLabel
	local suggestedLabel = v20.suggestedLabel
	local v56 = if fFlagCoplayHistoryGameJoinCard then v37 else nil
	local v57 = if fFlagCoplayHistoryGameJoinCard then v20.playedWithLabel else nil
	local v58 = useMemo(fn3, {
		item2,
		v21,
		friendRequestLabel,
		suggestedLabel,
		v56,
		v57
	})

	local contextualInfo = if fFlagSocialCarouselBuildPresence and v32.isInBuild then v32.contextualInfo else nil

	local state2, setState2 = React.useState(nil)

	local ref2 = React.useRef(nil)

	local useCallback2 = React.useCallback
	local function fn4()
		if fFlagShowRequestsInCarouselForAllUsers and v35 then
			v35()
		else
			local v60 = if fFlagEnableSplitPane then v9.push else v9.navigate
			v60(appPage.ProfilePlatform, {
				detail = props.item.id,
				extraProps = { source = enums2.Sources.HomePageFriendsCarousel }
			})
		end

		userPressed(v26, { absolutePosition = props.index })
	end

	local item3 = props.item
	local index2 = props.index
	local v61 = if fFlagShowRequestsInCarouselForAllUsers then v35 else nil
	local navigate = if not fFlagShowRequestsInCarouselForAllUsers then v9.navigate else nil
	local v62 = if not fFlagShowRequestsInCarouselForAllUsers then v9.push else nil
	local v63 = useCallback2(fn4, {
		item3,
		index2,
		v61,
		navigate,
		v62,
		userPressed,
		v26
	})

	local v64 = React.useMemo(function()
		return {
			{
				onActivated = v63,
				focusEventName = focusNavigationEventNameEnum.ViewProfile
			},
			{
				onActivated = function() end
			}
		}
	end, { v63 })

	local v65 = React.useCallback(function(current)
		ref2.current = current

		if setState2 then
			setState2(current)
		end
	end, { setState2 })

	React.useEffect(function()
		if v18.unifiedLogging then
			v18.unifiedLogging.tagTileForImpressions(ref, props.index)
		end
	end, { props.index })

	React.useEffect(function()
		v18.onSuccessfulRender(Constants.ANALYTICS.UI_LOADING_EVENTS.CAROUSEL_FRIEND)

		if FFlagSocialCarouselEnableUserSeenEvents and not fFlagShowRequestsInCarouselForAllUsers then
			userSeen(props.item, { absolutePosition = props.index })
		end
	end, {})

	local ref3 = React.useRef(nil)
	React.useEffect(function()
		if
			fFlagShowRequestsInCarouselForAllUsers
			and FFlagSocialCarouselEnableUserSeenEvents
			and (not v21 or v25)
			and ref3.current ~= props.item.id
		then
			ref3.current = props.item.id
			userSeen(v26, { absolutePosition = props.index })
		end
	end, { v26, v21, v25, userSeen, props.item.id, props.index })

	if fFlagShowRequestsInCarouselForAllUsers then
		React.useEffect(function()
			if props.onTileContentChanged then
				props.onTileContentChanged(props.item.id, props.index, v26)
			end
		end, { props.item.id, props.index, v26, props.onTileContentChanged })
	else
		React.useEffect(function()
			if props.onTileContentChanged then
				props.onTileContentChanged(props.item.id, props.index)
			end
		end, { props.item.id, props.index })
	end

	local v66

	if FFlagSocialCarouselFixGameJoinCardDismiss then
		local id = props.item.id
		v66 = React.useCallback(function()
			if setOpenGameJoinCardUserId then
				setOpenGameJoinCardUserId(function(p2)
					if p2 == id then
						return nil
					end

					return p2
				end)
			elseif setState then
				setState(false)
			end
		end, { id, setOpenGameJoinCardUserId })
	else
		v66 = React.useCallback(function()
			if setState then
				setState(false)
			end
		end, {})
	end

	if fFlagDesktopGameJoinCardGamepadSupport and v12 then
		v12 = v10 ~= RobloxAppEnums.DeviceType.Desktop
	end

	if fFlagConsoleOpenGameJoinCard then
		v12 = v13
	end

	local v68

	if not (fFlagConsoleOpenGameJoinCard and v12) then
		if not (fFlagDesktopGameJoinCardGamepadSupport and not v12) then
			v68 = state2
		end
	end

	local v69 = useGameJoinCardNavigation(v68, v12 and not fFlagConsoleOpenGameJoinCard, ref)

	local presence = props.item.presence
	local v70 = presence and presence.userPresenceType == presenceTypes.InGame
	local v71

	if state or v69 then
		v71 = (v70 or fFlagCoplayHistoryGameJoinCard and v37) and v27 ~= nil
	else
		v71 = v69
	end

	local v72 = v70 and v12 and v71
	local v73 = if fFlagCoplayHistoryGameJoinCard then v71 and v70 else v71
	React.useEffect(function()
		if defineFastFlag and v73 then
			IXPService:LogFlagLinkedUserLayerExposure(defineFastString2)
		end
	end, { v73 })

	local createElement = React.createElement

	local join = Cryo.Dictionary.join

	if not fFlagShowRequestsInCarouselForAllUsers then
		v24 = nil
	end

	local v75 = {
		item = v24,
		itemSize = UDim2.fromScale(1, 1),
		onActivated = v51,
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

	local v76 = if props.item.tileType == tile.Recommendation then v29 else v28
	v75.name = v76
	v75.contextualText = v58

	local v77 = if fFlagShowRequestsInCarouselForAllUsers and v21 then Foundation.Enums.IconName.PersonPlus else nil
	v75.overlayIcon = v77

	local v78 = if fFlagSocialCarouselBuildPresence and contextualInfo then contextualInfo.text else nil
	v75.contextualInfo = v78

	local v79 = if fFlagSocialCarouselBuildPresence and contextualInfo then contextualInfo.icon else nil
	v75.contextualInfoIcon = v79

	v75.tileRef = ref
	local v80 = if props.item.tileType == tile.Recommendation then defineFastString else nil
	v75.titleIcon = v80

	if not FFlagSocialCarouselShowPlusBadge then
		v31 = nil
	end

	v75.isRobloxSubscriber = v31
	v75.showPlayIcon = if fFlagSocialCarouselInGamePlayIcon then v36 else nil

	if not (fFlagSocialCarouselInGamePlayIcon and v36) then
		v53 = nil
	end

	v75.onPlayIconActivated = v53

	if not (fFlagSocialCarouselInGamePlayIcon and v36) then
		v52 = nil
	end

	v75.onTextActivated = v52
	local element = createElement(module15, join(props, v75))

	local createElement2 = React.createElement
	local v83 = {
		Size = props.itemSize,
		LayoutOrder = props.index,
		BackgroundTransparency = 1,
		ref = ref,
		stateLayer = { affordance = Foundation.Enums.StateLayerAffordance.None }
	}
	local v85

	if not (fFlagSocialCarouselBuildPresence and v32.isInBuild or not (v27 and presence)) then
		local createElement3 = React.createElement

		local v88 = if fFlagCoplayHistoryGameJoinCard and v71 and mostFrequentUniverseId ~= nil then mostFrequentUniverseId else tostring(presence.universeId)
		local v87 = {
			layoutOrder = 1,
			playerName = v28 or "",
			platformName = v29 or "",
			platformProfileId = v30,
			universeId = v88,
			experienceName = presence.lastLocation,
			userId = props.item.id,
			presence = presence,
			anchorRef = ref,
			isOpen = v71 == true,
			onClose = v66,
			homepageCarouselAbsolutePosition = props.index,
			showGamepadJoinFocus = v72 == true,
			onCardGuiObjectChanged = v65,
			isFocused = v69,
			isConsole = v12,
			experienceUtilities = 0,
			isCoplayInviteCard = 0
		}
		local v89 = if fFlagSocialCarouselInGameTileInstantJoin or fFlagSocialCarouselInGameTextInstantJoin then v38 else nil
		v87.experienceUtilities = v89

		local v90 = if fFlagCoplayHistoryGameJoinCard then v71 == true and v37 == true else nil
		v87.isCoplayInviteCard = v90
		v85 = createElement3(desktopGameJoinCardContainer, v87)
	end

	local v86 = if fFlagSocialCarouselBuildPresence then v32.popover else nil
	local v84 = {
		UserTile = element,
		GameJoinCardPopover = v85,
		BuildJoinCardPopover = v86,
		TileEventHandlers = React.createElement(userTileEventHandlers, {
			tileRef = ref,
			buttons = if v14 then v64 else nil,
			onTileActivated = function() end
		}),
		CardEventHandlers = 0
	}
	local v90

	if v14 and state2 then
		v90 = React.createElement(userTileEventHandlers, {
			tileRef = ref2,
			buttons = v64,
			onTileActivated = function() end
		})
	end

	v84.CardEventHandlers = v90
	return createElement2(view, v83, v84)
end
