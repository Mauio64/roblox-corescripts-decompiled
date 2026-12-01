local TrustedFriendCandidates = script:FindFirstAncestor("TrustedFriendCandidates")
local parent = TrustedFriendCandidates.Parent
local AppCommonLib = require(parent.AppCommonLib)
local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)
local DataHydration = require(parent.DataHydration)
local UserList = require(parent.UserList)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization

local EventNames = require(TrustedFriendCandidates.Analytics.EventNames)
local TrustedFriendCandidateRow = require(TrustedFriendCandidates.Components.TrustedFriendCandidateRow)
local readCandidateProfileInsight = require(TrustedFriendCandidates.Components.TrustedFriendCandidateRow.readCandidateProfileInsight)
local fireAnalyticsEvent = require(TrustedFriendCandidates.Analytics.fireAnalyticsEvent)
local useFireRowSeenEvent = require(TrustedFriendCandidates.Analytics.useFireRowSeenEvent)
require(script.Parent.TrustedFriendCandidatesSectionView)

local TrustedConnectionsStore = DataHydration.TrustedConnections.TrustedConnectionsStore

local SharedFlags = require(parent.SharedFlags)
local FFlagFriendsLandingRefreshKeepsFilter = SharedFlags.FFlagFriendsLandingRefreshKeepsFilter

local User = UserList.Enums.EntityType.User

local function useTrustedFriendCandidatesSectionViewModel(data)
	local v = React.useMemo(function()
		return TrustedConnectionsStore.get().getTrustedFriendCandidates({ forceFetch = true })
	end, {})
	local v2 = SignalsReact.useSignalState(v.data)

	local v3 = useLocalization({ title = "Feature.Friends.Title.AddMoreTrustedFriends" })

	local entities = React.useMemo(function()
		local result = {}

		if v2 then
			for _, candidate in v2.candidates do
				table.insert(result, { id = candidate.id, type = User })
			end
		end

		return result
	end, { v2 })

	local hasMore = if v2 then v2.hasMore else false

	local ref = React.useRef(nil)

	local ref2 = React.useRef(AppCommonLib.Signal.new())
	local onLayoutChanged = React.useCallback(function()
		ref2.current:fire()
	end, {})

	local dataUpdatedTimestamp = React.useMemo(function()
		return os.clock()
	end, { entities })

	local v4 = useFireRowSeenEvent()
	local onRowAnalyticsInfo = v4.onRowAnalyticsInfo
	local sendImpressions = v4.sendImpressions

	local ref3 = React.useRef(false)
	local sendImpressions2 = React.useCallback(function(p)
		if not ref3.current then
			ref3.current = true
			fireAnalyticsEvent(EventNames.SectionSeen)
		end

		sendImpressions(p)
	end, { sendImpressions })

	local refreshSignal = data.refreshSignal
	local useEffect = React.useEffect
	local function fn()
		if not refreshSignal then
			return
		end

		local v5

		if FFlagFriendsLandingRefreshKeepsFilter then
			v5 = function()
				TrustedConnectionsStore.get().refetchTrustedFriendCandidates()

				for _, v6 in entities do
					readCandidateProfileInsight(v6.id)
				end
			end
		else
			v5 = TrustedConnectionsStore.get().refetchTrustedFriendCandidates
		end

		local connection = refreshSignal:connect(v5)

		return function()
			connection:disconnect()
		end
	end

	local v5

	if FFlagFriendsLandingRefreshKeepsFilter then
		v5 = entities
	end

	useEffect(fn, { refreshSignal, v5 })

	local onAddPress = data.onAddPress
	local onAcceptPress = data.onAcceptPress
	local renderRow = React.useCallback(function(createRow, entity, absolutePosition: number)
		return React.createElement(TrustedFriendCandidateRow, {
			createRow = createRow,
			entity = entity,
			absolutePosition = absolutePosition,
			impressionsTag = "TRUSTED_FRIEND_CANDIDATES_ROW_IMPRESSIONS",
			onAnalyticsInfo = onRowAnalyticsInfo,
			onAddPress = onAddPress,
			onAcceptPress = onAcceptPress
		})
	end, { onAddPress, onAcceptPress, onRowAnalyticsInfo })

	return {
		isVisible = #entities > 0,
		title = v3.title,
		entities = entities,
		hasMore = hasMore,
		onLoadMore = TrustedConnectionsStore.get().loadMoreTrustedFriendCandidates,
		renderRow = renderRow,
		onRowSelected = data.onRowSelected,
		layoutOrder = data.layoutOrder,
		containerRef = ref,
		onLayoutChanged = onLayoutChanged,
		impressions = {
			pageContext = data.pageContext,
			dataUpdatedTimestamp = dataUpdatedTimestamp,
			impressionsTag = "TRUSTED_FRIEND_CANDIDATES_ROW_IMPRESSIONS",
			sendImpressions = sendImpressions2,
			scrollViewPositionChangedSignal = ref2.current
		}
	}
end

return useTrustedFriendCandidatesSectionViewModel
