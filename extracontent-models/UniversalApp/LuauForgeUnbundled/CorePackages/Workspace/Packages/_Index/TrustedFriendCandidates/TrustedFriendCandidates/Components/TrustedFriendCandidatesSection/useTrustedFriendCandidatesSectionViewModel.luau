local AppCommonLib = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/AppCommonLib")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/React")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/SignalsReact")
local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/DataHydration")
local UserList = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/UserList")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/Localization").Hooks.useLocalization

local EventNames = require("@game/CorePackages/Workspace/Packages/_Index/TrustedFriendCandidates/TrustedFriendCandidates/Analytics/EventNames")
local TrustedFriendCandidateRow = require("@game/CorePackages/Workspace/Packages/_Index/TrustedFriendCandidates/TrustedFriendCandidates/Components/TrustedFriendCandidateRow")
local readCandidateProfileInsight = require("@game/CorePackages/Workspace/Packages/_Index/TrustedFriendCandidates/TrustedFriendCandidates/Components/TrustedFriendCandidateRow/readCandidateProfileInsight")
local fireAnalyticsEvent = require("@game/CorePackages/Workspace/Packages/_Index/TrustedFriendCandidates/TrustedFriendCandidates/Analytics/fireAnalyticsEvent")
local useFireRowSeenEvent = require("@game/CorePackages/Workspace/Packages/_Index/TrustedFriendCandidates/TrustedFriendCandidates/Analytics/useFireRowSeenEvent")
require("@game/CorePackages/Workspace/Packages/_Index/TrustedFriendCandidates/TrustedFriendCandidates/Components/TrustedFriendCandidatesSection/TrustedFriendCandidatesSectionView")

local trustedConnectionsStore = DataHydration.TrustedConnections.TrustedConnectionsStore

local fFlagFriendsLandingRefreshKeepsFilter = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/SharedFlags").FFlagFriendsLandingRefreshKeepsFilter

local user = UserList.Enums.EntityType.User

local function useTrustedFriendCandidatesSectionViewModel(data)
	local v5 = React.useMemo(function()
		return trustedConnectionsStore.get().getTrustedFriendCandidates({
			forceFetch = true
		})
	end, {})
	local v6 = SignalsReact.useSignalState(v5.data)

	local v7 = useLocalization({ title = "Feature.Friends.Title.AddMoreTrustedFriends" })

	local v8 = React.useMemo(function()
		local result = {}

		if v6 then
			for k, candidate in v6.candidates do
				table.insert(result, { id = candidate.id, type = user })
			end
		end

		return result
	end, { v6 })

	local v9 = if v6 then v6.hasMore else false

	local ref = React.useRef(nil)

	local ref2 = React.useRef(AppCommonLib.Signal.new())
	local v10 = React.useCallback(function()
		ref2.current:fire()
	end, {})

	local v11 = React.useMemo(function()
		return os.clock()
	end, { v8 })

	local v12 = useFireRowSeenEvent()
	local onRowAnalyticsInfo = v12.onRowAnalyticsInfo
	local sendImpressions = v12.sendImpressions

	local ref3 = React.useRef(false)
	local v13 = React.useCallback(function(p2)
		if not ref3.current then
			ref3.current = true
			fireAnalyticsEvent(EventNames.SectionSeen)
		end

		sendImpressions(p2)
	end, { sendImpressions })

	local refreshSignal = data.refreshSignal
	local function fn()
		if not refreshSignal then
			return
		end

		local v15

		if fFlagFriendsLandingRefreshKeepsFilter then
			v15 = function()
				trustedConnectionsStore.get().refetchTrustedFriendCandidates()

				for k, v16 in v8 do
					readCandidateProfileInsight(v16.id)
				end
			end
		else
			v15 = trustedConnectionsStore.get().refetchTrustedFriendCandidates
		end

		local connection = refreshSignal:connect(v15)

		return function()
			connection:disconnect()
		end
	end

	React.useEffect(fn, { refreshSignal, if fFlagFriendsLandingRefreshKeepsFilter then v8 else nil })

	local onAddPress = data.onAddPress
	local onAcceptPress = data.onAcceptPress
	local v16 = React.useCallback(function(p2, p3, p4)
		return React.createElement(TrustedFriendCandidateRow, {
			createRow = p2,
			entity = p3,
			absolutePosition = p4,
			impressionsTag = "TRUSTED_FRIEND_CANDIDATES_ROW_IMPRESSIONS",
			onAnalyticsInfo = onRowAnalyticsInfo,
			onAddPress = onAddPress,
			onAcceptPress = onAcceptPress
		})
	end, { onAddPress, onAcceptPress, onRowAnalyticsInfo })

	return {
		isVisible = #v8 > 0,
		title = v7.title,
		entities = v8,
		hasMore = v9,
		onLoadMore = trustedConnectionsStore.get().loadMoreTrustedFriendCandidates,
		renderRow = v16,
		onRowSelected = data.onRowSelected,
		layoutOrder = data.layoutOrder,
		containerRef = ref,
		onLayoutChanged = v10,
		impressions = {
			pageContext = data.pageContext,
			dataUpdatedTimestamp = v11,
			impressionsTag = "TRUSTED_FRIEND_CANDIDATES_ROW_IMPRESSIONS",
			sendImpressions = v13,
			scrollViewPositionChangedSignal = ref2.current
		}
	}
end

return useTrustedFriendCandidatesSectionViewModel
