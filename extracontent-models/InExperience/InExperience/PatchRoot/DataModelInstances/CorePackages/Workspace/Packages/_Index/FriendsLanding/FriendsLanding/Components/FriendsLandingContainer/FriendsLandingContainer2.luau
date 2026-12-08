local FriendsLanding = script:FindFirstAncestor("FriendsLanding")

local dependencies = require(FriendsLanding.dependencies)
local parent = FriendsLanding.Parent
local IXPServiceWrapper = require(parent.IXPServiceWrapper)
local ixpServiceWrapper = IXPServiceWrapper.IXPServiceWrapper
local React = require(parent.React)
local Cryo = require(parent.Cryo)
local UniversalAppPolicy = require(parent.UniversalAppPolicy)
local useAppPolicy = UniversalAppPolicy.useAppPolicy
local FriendsHydrationReact = require(parent.FriendsHydrationReact)
local useGetFriendsCountByUserId = FriendsHydrationReact.useGetFriendsCountByUserId

local getRbxthumbWithTypeSizeAndOptions = dependencies.getRbxthumbWithTypeSizeAndOptions
local userLibConstants = dependencies.UserLibConstants

local FriendsLandingPage = require(FriendsLanding.Components.FriendsLandingPage)
local FriendsLandingContext = require(FriendsLanding.FriendsLandingContext)

local presenceType = dependencies.RoduxPresence.Enums.PresenceType

local GraphQLServer = require(parent.GraphQLServer)
local presenceType2 = GraphQLServer.types.PresenceType

local FriendsCommon = require(parent.FriendsCommon)
local useFriendsListOrderedByPresence = FriendsCommon.Hooks.useFriendsListOrderedByPresence
local useDecoratedTrustedConnections = FriendsCommon.Hooks.useDecoratedTrustedConnections
local RobloxAppHooks = require(parent.RobloxAppHooks)
local useLocalUserId = RobloxAppHooks.useLocalUserId
local filterStates = require(FriendsLanding.Friends.filterStates)
local FFlagFriendsLandingLayerExposure = require(FriendsLanding.Flags.FFlagFriendsLandingLayerExposure)

local ExperimentLayers = require(parent.ExperimentLayers)
local AppUserLayers = ExperimentLayers.AppUserLayers
local SharedFlags = require(parent.SharedFlags)
local FFlagConnectionManagementChips = SharedFlags.FFlagConnectionManagementChips
local FFlagFriendsPageUserListCtaEnabled = require(FriendsLanding.Flags.FFlagFriendsPageUserListCtaEnabled)
local entityType

if FFlagFriendsPageUserListCtaEnabled then
	local UserList = require(parent.UserList)
	entityType = UserList.Enums.EntityType
else
	entityType = nil
end

local SharedFlags2 = require(parent.SharedFlags)
local FFlagFriendsDeepLinkScrollToCandidates = SharedFlags2.FFlagFriendsDeepLinkScrollToCandidates

local defineFastInt = game:DefineFastInt("FriendsLandingPageSize", 50)
local v = { skipFetch = true }

local v2 = {
	[presenceType2.Offline] = presenceType.Offline,
	[presenceType2.Online] = presenceType.Online,
	[presenceType2.InGame] = presenceType.InGame,
	[presenceType2.InStudio] = presenceType.InStudio
}

function FriendsLandingContainer(_)
	React.useEffect(function()
		ixpServiceWrapper:LogFlagLinkedUserLayerExposure(AppUserLayers.ConnectionsHubExposureLayer)

		if FFlagFriendsLandingLayerExposure then
			ixpServiceWrapper:LogFlagLinkedUserLayerExposure(AppUserLayers.SocialFriendsLandingLayer)
		end
	end, {})

	local v3 = useLocalUserId()
	local v4

	if v3 then
		v4 = tostring(v3)
	end

	local totalFriendCount = useGetFriendsCountByUserId(v4, v) or 0

	local enableDisplayNamePolicy = useAppPolicy(function(p)
		return p.getShowDisplayName()
	end)

	local v5 = React.useContext(FriendsLandingContext.Context)

	local v6 = useFriendsListOrderedByPresence({ userId = v3, pageSize = defineFastInt })

	local v7 = false
	local v8

	if FFlagConnectionManagementChips then
		if FFlagFriendsDeepLinkScrollToCandidates then
			local v9 = useDecoratedTrustedConnections(v6.onlineFriends)
			v8 = v9.friends
			v7 = v9.isLoading
		else
			v8 = useDecoratedTrustedConnections(v6.onlineFriends)
		end
	else
		v8 = nil
	end

	local useMemo = React.useMemo
	local function fn()
		if not (v6.onlineFriends and v6.offlineFriends) then
			return {}
		end

		if v5.filter == filterStates.All then
			return (Cryo.List.join(v6.onlineFriends, v6.offlineFriends))
		end

		if v5.filter == filterStates.Offline then
			return v6.offlineFriends
		end

		if v5.filter == filterStates.Online then
			return v6.onlineFriends
		end

		if FFlagConnectionManagementChips and v5.filter == filterStates.Trusted then
			return v8 or {}
		end

		local onlineFriends = v6.onlineFriends
		return (Cryo.List.filter(onlineFriends, function(p)
			return p.presence and p.presence.userPresenceType == presenceType2.InGame
		end))
	end

	local v9

	if FFlagConnectionManagementChips then
		v9 = { v5.filter, v6.onlineFriends, v6.offlineFriends, v8 }
	else
		v9 = { v5.filter, v6.onlineFriends, v6.offlineFriends }
	end

	local v10 = useMemo(fn, v9)

	local v11 = React.useMemo(function()
		return Cryo.List.map(v10, function(p, _)
			local rbxthumbWithTypeSizeAndOptions = getRbxthumbWithTypeSizeAndOptions(
				p.id,
				userLibConstants.RbxthumbTypes.Avatar,
				352
			)
			local userPresenceType

			if p.presence then
				userPresenceType = v2[p.presence.userPresenceType]
			else
				userPresenceType = presenceType.Offline
			end

			local v11 = {
				id = p.id,
				type = 0,
				username = "",
				thumbnail = 0,
				userPresenceType = 0,
				universeId = 0,
				lastLocation = 0
			}
			local v12

			if FFlagFriendsPageUserListCtaEnabled then
				v12 = entityType.User
			end

			v11.type = v12

			v11.thumbnail = rbxthumbWithTypeSizeAndOptions

			v11.userPresenceType = userPresenceType
			local universeId

			if p.presence then
				universeId = p.presence.universeId or nil
			end

			v11.universeId = universeId
			local lastLocation

			if p.presence then
				lastLocation = p.presence.lastLocation
			end

			v11.lastLocation = lastLocation
			return v11
		end)
	end, { v10 })

	local createElement = React.createElement
	local initialFriendsLoading

	if FFlagFriendsDeepLinkScrollToCandidates then
		initialFriendsLoading = v6.isLoading or v7
	end

	local v12 = {
		totalFriendCount = totalFriendCount,
		initialFriendsLoading = initialFriendsLoading,
		friends = FFlagConnectionManagementChips and not v11 and {} or v11,
		fetchMoreFriends = 0,
		refreshFriends = 0,
		enableDisplayNamePolicy = 0,
		localUserId = 0
	}
	local fetchMoreFriends

	if v6 and not v6.isEndOfList then
		fetchMoreFriends = v6.fetchMoreFriends
	end

	v12.fetchMoreFriends = fetchMoreFriends
	v12.refreshFriends = v6.refreshFriendsData

	v12.enableDisplayNamePolicy = enableDisplayNamePolicy
	v12.localUserId = v3
	return createElement(FriendsLandingPage, v12)
end

return FriendsLandingContainer
