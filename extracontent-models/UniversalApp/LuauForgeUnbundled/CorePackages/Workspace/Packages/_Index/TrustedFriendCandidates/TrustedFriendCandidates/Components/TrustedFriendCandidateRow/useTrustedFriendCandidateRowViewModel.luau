local React = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/React")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/SignalsReact")
local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/DataHydration")
local profileInsightsStore = require("@game/CorePackages/Workspace/Packages/_Index/TrustedFriendCandidates/DataHydration/ProfileInsights").ProfileInsightsStore
local UserList = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/UserList")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/Localization").Hooks.useLocalization
local useGetPresenceByUserId = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/FriendsCommon").Hooks.useGetPresenceByUserId
local contextualInfoTypes = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/SocialCommon").Enums.ContextualInfoTypes

local EventNames = require("@game/CorePackages/Workspace/Packages/_Index/TrustedFriendCandidates/TrustedFriendCandidates/Analytics/EventNames")
local fireAnalyticsEvent = require("@game/CorePackages/Workspace/Packages/_Index/TrustedFriendCandidates/TrustedFriendCandidates/Analytics/fireAnalyticsEvent")
require("@game/CorePackages/Workspace/Packages/_Index/TrustedFriendCandidates/TrustedFriendCandidates/Analytics/useFireRowSeenEvent")
local getCandidateContextText = require("@game/CorePackages/Workspace/Packages/_Index/TrustedFriendCandidates/TrustedFriendCandidates/Components/TrustedFriendCandidateRow/getCandidateContextText")
local readCandidateProfileInsight = require("@game/CorePackages/Workspace/Packages/_Index/TrustedFriendCandidates/TrustedFriendCandidates/Components/TrustedFriendCandidateRow/readCandidateProfileInsight")

local fFlagFriendsLandingRefreshKeepsFilter = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/SharedFlags").FFlagFriendsLandingRefreshKeepsFilter

local dataStatus = DataHydration.DataStatus
local trustedConnectionStatus = DataHydration.TrustedConnections.TrustedConnectionsEnums.TrustedConnectionStatus
local trustedConnectionsStore = DataHydration.TrustedConnections.TrustedConnectionsStore
local buttonTypes = UserList.Enums.ButtonTypes

local v5 = { contextualInfo = true }

local function noop() end

local function useTrustedFriendCandidateRowViewModel(data)
	local id = data.entity.id
	local onAddPress = data.onAddPress
	local onAcceptPress = data.onAcceptPress

	local v6 = React.useMemo(function()
		if fFlagFriendsLandingRefreshKeepsFilter then
			return readCandidateProfileInsight(id)
		end

		return profileInsightsStore.get().GetProfileInsight(id, {
			rankingStrategy = "tf_candidates"
		})
	end, { id })
	local v7 = SignalsReact.useSignalState(v6.data)
	local v8 = SignalsReact.useSignalState(v6.status)

	local status = trustedConnectionsStore.get().getStatus(id)
	local v9 = SignalsReact.useSignalState(status.data)
	local v10 = SignalsReact.useSignalState(status.status)

	local v11 = useGetPresenceByUserId(id)

	local v13 = useLocalization({
		singularMutualConnection = "Feature.Friends.Label.MutualFriendTitle",
		mutualConnections = {
			"Feature.Friends.Label.MutualFriendsTitle",
			numConnections = v7 and v7.mutualFriends and #v7.mutualFriends or 0
		},
		fromQrCode = "Feature.Friends.Description.FromQrCode",
		fromContacts = "Feature.Friends.Description.FromContacts",
		fromSearch = "Feature.PlayerSearchResults.Label.FromSearch"
	})

	local singularMutualConnection = v13.singularMutualConnection
	local mutualConnections = v13.mutualConnections
	local fromQrCode = v13.fromQrCode
	local fromContacts = v13.fromContacts
	local fromSearch = v13.fromSearch
	local v14, v15 = React.useMemo(function()
		return getCandidateContextText(v7, {
			singularMutualConnection = singularMutualConnection,
			mutualConnections = mutualConnections,
			fromQrCode = fromQrCode,
			fromContacts = fromContacts,
			fromSearch = fromSearch
		})
	end, {
		v7,
		singularMutualConnection,
		mutualConnections,
		fromQrCode,
		fromContacts,
		fromSearch
	})
	local v16 = React.useMemo(function()
		if v14 then
			return { text = v14 }
		end

		return nil
	end, { v14 })

	local absolutePosition = data.absolutePosition
	local v17 = React.useMemo(function()
		local v18 = {
			targetUserId = id,
			absolutePosition = absolutePosition,
			contextType = v15,
			friendRequestOriginSource = 0,
			candidateState = 0
		}

		local v19 = if v15 == contextualInfoTypes.FriendRequestOrigin and v7 then v7.friendRequestOriginSource else nil
		v18.friendRequestOriginSource = v19

		v18.candidateState = v9
		return v18
	end, { id, absolutePosition, v7, v15, v9 })

	local v18 = not (v8 == dataStatus.NotReady) and v10 ~= dataStatus.NotReady
	local onAnalyticsInfo = data.onAnalyticsInfo
	React.useEffect(function()
		onAnalyticsInfo(v17, v18)
	end, { onAnalyticsInfo, v17, v18 })

	local v19 = {
		primaryCta = React.useMemo(function()
			if v9 == trustedConnectionStatus.RequestReceived then
				return {
					type = buttonTypes.Accept,
					onActivated = function()
						fireAnalyticsEvent(EventNames.AcceptClicked, v17)
						onAcceptPress(id)
					end
				}
			end

			if v9 == trustedConnectionStatus.RequestSent then
				return {
					type = buttonTypes.Pending,
					isDisabled = true,
					onActivated = noop
				}
			end

			if v9 == nil then
				return {
					type = buttonTypes.Add,
					isDisabled = true,
					isLoading = true,
					onActivated = noop
				}
			end

			return {
				type = buttonTypes.Add,
				onActivated = function()
					fireAnalyticsEvent(EventNames.AddClicked, v17)
					onAddPress(id, function()
						trustedConnectionsStore.get().refetchStatus(id)
					end)
				end
			}
		end, { id, v9, onAddPress, onAcceptPress, v17 }),
		contextualInfo = v16,
		loadingState = 0,
		presence = 0
	}

	local v20 = if v8 == dataStatus.NotReady then v5 else nil
	v19.loadingState = v20
	local v21 = if v11 then v11.userPresenceType else nil
	v19.presence = v21
	return v19
end

return useTrustedFriendCandidateRowViewModel
