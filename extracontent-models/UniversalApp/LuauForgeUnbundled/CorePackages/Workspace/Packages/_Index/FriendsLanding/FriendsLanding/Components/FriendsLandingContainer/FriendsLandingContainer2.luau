local dependencies = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/dependencies")

local ixpServiceWrapper = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/IxpServiceWrapper").IXPServiceWrapper
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/React")
local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/Cryo")
local useAppPolicy = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/UniversalAppPolicy").useAppPolicy
local useGetFriendsCountByUserId = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/FriendsHydrationReact").useGetFriendsCountByUserId

local getRbxthumbWithTypeSizeAndOptions = dependencies.getRbxthumbWithTypeSizeAndOptions
local userLibConstants = dependencies.UserLibConstants

local FriendsLandingPage = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Components/FriendsLandingPage")
local FriendsLandingContext = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/FriendsLandingContext")

local presenceType = dependencies.RoduxPresence.Enums.PresenceType

local presenceType2 = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/GraphQLServer").types.PresenceType

local FriendsCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/FriendsCommon")
local useFriendsListOrderedByPresence = FriendsCommon.Hooks.useFriendsListOrderedByPresence
local useDecoratedTrustedConnections = FriendsCommon.Hooks.useDecoratedTrustedConnections
local useLocalUserId = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/RobloxAppHooks").useLocalUserId
local filterStates = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Friends/filterStates")
local FFlagFriendsLandingLayerExposure = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Flags/FFlagFriendsLandingLayerExposure")

local appUserLayers = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/ExperimentLayers").AppUserLayers
local fFlagConnectionManagementChips = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/SharedFlags").FFlagConnectionManagementChips
local FFlagFriendsPageUserListCtaEnabled = require("@game/CorePackages/Workspace/Packages/_Index/FriendsLanding/FriendsLanding/Flags/FFlagFriendsPageUserListCtaEnabled")

local entityType = if FFlagFriendsPageUserListCtaEnabled then require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/UserList").Enums.EntityType else nil

local fFlagFriendsDeepLinkScrollToCandidates = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsLanding/SharedFlags").FFlagFriendsDeepLinkScrollToCandidates

local defineFastInt = game:DefineFastInt("FriendsLandingPageSize", 50)
local v5 = { skipFetch = true }

local v6 = {
	[presenceType2.Offline] = presenceType.Offline,
	[presenceType2.Online] = presenceType.Online,
	[presenceType2.InGame] = presenceType.InGame,
	[presenceType2.InStudio] = presenceType.InStudio
}

function LUAUWEAVE_MODULE_GLOBALS_evu_FriendsLandingContainer(p2)
	React.useEffect(function()
		ixpServiceWrapper:LogFlagLinkedUserLayerExposure(appUserLayers.ConnectionsHubExposureLayer)

		if FFlagFriendsLandingLayerExposure then
			ixpServiceWrapper:LogFlagLinkedUserLayerExposure(appUserLayers.SocialFriendsLandingLayer)
		end
	end, {})

	local v7 = useLocalUserId()

	local v8 = if v7 then tostring(v7) else nil
	local v9 = useGetFriendsCountByUserId(v8, v5) or 0

	local v10 = useAppPolicy(function(p3)
		return p3.getShowDisplayName()
	end)

	local v11 = React.useContext(FriendsLandingContext.Context)

	local v12 = useFriendsListOrderedByPresence({
		userId = v7,
		pageSize = defineFastInt
	})

	local v13 = false
	local v14

	if fFlagConnectionManagementChips then
		if fFlagFriendsDeepLinkScrollToCandidates then
			local v15 = useDecoratedTrustedConnections(v12.onlineFriends)
			v14 = v15.friends
			v13 = v15.isLoading
		else
			v14 = useDecoratedTrustedConnections(v12.onlineFriends)
		end
	else
		v14 = nil
	end

	local useMemo = React.useMemo
	local function fn()
		local v15

		if not (v12.onlineFriends and v12.offlineFriends) then
			v15 = {}

			return v15
		end

		if v11.filter == filterStates.All then
			return (Cryo.List.join(v12.onlineFriends, v12.offlineFriends))
		end

		if v11.filter == filterStates.Offline then
			return v12.offlineFriends
		end

		if v11.filter == filterStates.Online then
			return v12.onlineFriends
		end

		if fFlagConnectionManagementChips and v11.filter == filterStates.Trusted then
			return v14 or {}
		end

		local onlineFriends = v12.onlineFriends
		v15 = Cryo.List.filter(onlineFriends, function(p3)
			return p3.presence and p3.presence.userPresenceType == presenceType2.InGame
		end)

		return v15
	end

	local v15

	if fFlagConnectionManagementChips then
		v15 = { v11.filter, v12.onlineFriends, v12.offlineFriends, v14 }
	else
		v15 = { v11.filter, v12.onlineFriends, v12.offlineFriends }
	end

	local v16 = useMemo(fn, v15)

	local v17 = React.useMemo(function()
		return Cryo.List.map(v16, function(p3, p4)
			local rbxthumbWithTypeSizeAndOptions = getRbxthumbWithTypeSizeAndOptions(
				p3.id,
				userLibConstants.RbxthumbTypes.Avatar,
				352
			)

			local v18 = if p3.presence then v6[p3.presence.userPresenceType] else presenceType.Offline

			local v19 = {
				id = p3.id,
				type = 0,
				username = "",
				thumbnail = 0,
				userPresenceType = 0,
				universeId = 0,
				lastLocation = 0
			}
			local v20 = if FFlagFriendsPageUserListCtaEnabled then entityType.User else nil
			v19.type = v20

			v19.thumbnail = rbxthumbWithTypeSizeAndOptions

			v19.userPresenceType = v18
			local v21 = if p3.presence then p3.presence.universeId or nil else nil
			v19.universeId = v21
			local v22 = if p3.presence then p3.presence.lastLocation else nil
			v19.lastLocation = v22
			return v19
		end)
	end, { v16 })

	local createElement = React.createElement

	local v20 = if fFlagFriendsDeepLinkScrollToCandidates then v12.isLoading or v13 else nil
	local v19 = {
		totalFriendCount = v9,
		initialFriendsLoading = v20,
		friends = fFlagConnectionManagementChips and not v17 and {} or v17,
		fetchMoreFriends = 0,
		refreshFriends = 0,
		enableDisplayNamePolicy = 0,
		localUserId = 0
	}
	local v21 = if v12 and not v12.isEndOfList then v12.fetchMoreFriends else nil
	v19.fetchMoreFriends = v21
	v19.refreshFriends = v12.refreshFriendsData

	v19.enableDisplayNamePolicy = v10
	v19.localUserId = v7
	return createElement(FriendsLandingPage, v19)
end

return LUAUWEAVE_MODULE_GLOBALS_evu_FriendsLandingContainer
