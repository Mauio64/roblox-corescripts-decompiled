local TrustedFriendCandidates = script:FindFirstAncestor("TrustedFriendCandidates")
local parent = TrustedFriendCandidates.Parent

local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)
local DataHydration = require(parent.DataHydration)
local ProfileInsights = require(parent.DataHydration.ProfileInsights)
local ProfileInsightsStore = ProfileInsights.ProfileInsightsStore
local UserList = require(parent.UserList)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local FriendsCommon = require(parent.FriendsCommon)
local useGetPresenceByUserId = FriendsCommon.Hooks.useGetPresenceByUserId
local SocialCommon = require(parent.SocialCommon)
local ContextualInfoTypes = SocialCommon.Enums.ContextualInfoTypes

local EventNames = require(TrustedFriendCandidates.Analytics.EventNames)
local fireAnalyticsEvent = require(TrustedFriendCandidates.Analytics.fireAnalyticsEvent)
require(TrustedFriendCandidates.Analytics.useFireRowSeenEvent)
local getCandidateContextText = require(script.Parent.getCandidateContextText)
local readCandidateProfileInsight = require(script.Parent.readCandidateProfileInsight)

local SharedFlags = require(parent.SharedFlags)
local FFlagFriendsLandingRefreshKeepsFilter = SharedFlags.FFlagFriendsLandingRefreshKeepsFilter

local DataStatus = DataHydration.DataStatus
local TrustedConnectionStatus = DataHydration.TrustedConnections.TrustedConnectionsEnums.TrustedConnectionStatus
local TrustedConnectionsStore = DataHydration.TrustedConnections.TrustedConnectionsStore
local ButtonTypes = UserList.Enums.ButtonTypes

local v = { contextualInfo = true }

local function noop() end

local function useTrustedFriendCandidateRowViewModel(data)
	local id = data.entity.id
	local onAddPress = data.onAddPress
	local onAcceptPress = data.onAcceptPress

	local v2 = React.useMemo(function()
		if FFlagFriendsLandingRefreshKeepsFilter then
			return readCandidateProfileInsight(id)
		end

		return ProfileInsightsStore.get().GetProfileInsight(id, {
			rankingStrategy = "tf_candidates"
		})
	end, { id })
	local v3 = SignalsReact.useSignalState(v2.data)
	local v4 = SignalsReact.useSignalState(v2.status)

	local status = TrustedConnectionsStore.get().getStatus(id)
	local candidateState = SignalsReact.useSignalState(status.data)
	local v5 = SignalsReact.useSignalState(status.status)

	local v6 = useGetPresenceByUserId(id)

	local v7 = useLocalization({
		singularMutualConnection = "Feature.Friends.Label.MutualFriendTitle",
		mutualConnections = {
			"Feature.Friends.Label.MutualFriendsTitle",
			numConnections = v3 and v3.mutualFriends and #v3.mutualFriends or 0
		},
		fromQrCode = "Feature.Friends.Description.FromQrCode",
		fromContacts = "Feature.Friends.Description.FromContacts",
		fromSearch = "Feature.PlayerSearchResults.Label.FromSearch"
	})

	local singularMutualConnection = v7.singularMutualConnection
	local mutualConnections = v7.mutualConnections
	local fromQrCode = v7.fromQrCode
	local fromContacts = v7.fromContacts
	local fromSearch = v7.fromSearch
	local text, contextType = React.useMemo(function()
		return getCandidateContextText(v3, {
			singularMutualConnection = singularMutualConnection,
			mutualConnections = mutualConnections,
			fromQrCode = fromQrCode,
			fromContacts = fromContacts,
			fromSearch = fromSearch
		})
	end, { v3, singularMutualConnection, mutualConnections, fromQrCode, fromContacts, fromSearch })
	local contextualInfo = React.useMemo(function()
		if text then
			return { text = text }
		end

		return nil
	end, { text })

	local absolutePosition = data.absolutePosition
	local v8 = React.useMemo(function()
		local v8 = {
			targetUserId = id,
			absolutePosition = absolutePosition,
			contextType = contextType,
			friendRequestOriginSource = 0,
			candidateState = 0
		}
		local friendRequestOriginSource

		if contextType == ContextualInfoTypes.FriendRequestOrigin and v3 then
			friendRequestOriginSource = v3.friendRequestOriginSource
		end

		v8.friendRequestOriginSource = friendRequestOriginSource

		v8.candidateState = candidateState
		return v8
	end, { id, absolutePosition, v3, contextType, candidateState })
	local v9

	if v4 == DataStatus.NotReady then
		v9 = false
	else
		v9 = v5 ~= DataStatus.NotReady
	end

	local onAnalyticsInfo = data.onAnalyticsInfo
	React.useEffect(function()
		onAnalyticsInfo(v8, v9)
	end, { onAnalyticsInfo, v8, v9 })

	local v10 = {
		primaryCta = React.useMemo(function()
			if candidateState == TrustedConnectionStatus.RequestReceived then
				return {
					type = ButtonTypes.Accept,
					onActivated = function()
						fireAnalyticsEvent(EventNames.AcceptClicked, v8)
						onAcceptPress(id)
					end
				}
			end

			if candidateState == TrustedConnectionStatus.RequestSent then
				return { type = ButtonTypes.Pending, isDisabled = true, onActivated = noop }
			end

			if candidateState == nil then
				return {
					type = ButtonTypes.Add,
					isDisabled = true,
					isLoading = true,
					onActivated = noop
				}
			end

			return {
				type = ButtonTypes.Add,
				onActivated = function()
					fireAnalyticsEvent(EventNames.AddClicked, v8)
					onAddPress(id, function()
						TrustedConnectionsStore.get().refetchStatus(id)
					end)
				end
			}
		end, { id, candidateState, onAddPress, onAcceptPress, v8 }),
		contextualInfo = contextualInfo,
		loadingState = 0,
		presence = 0
	}
	local loadingState

	if v4 == DataStatus.NotReady then
		loadingState = v
	end

	v10.loadingState = loadingState
	local presence

	if v6 then
		presence = v6.userPresenceType
	end

	v10.presence = presence
	return v10
end

return useTrustedFriendCandidateRowViewModel
