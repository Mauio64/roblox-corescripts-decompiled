local React = require("@game/CorePackages/Workspace/Packages/_Workspace/TrustedFriendCandidates/React")

local EventNames = require("@game/CorePackages/Workspace/Packages/_Index/TrustedFriendCandidates/TrustedFriendCandidates/Analytics/EventNames")
local fireAnalyticsEvent = require("@game/CorePackages/Workspace/Packages/_Index/TrustedFriendCandidates/TrustedFriendCandidates/Analytics/fireAnalyticsEvent")

local function fireRowSeenEvent(list)
	if #list == 0 then
		return
	end

	local v5 = ""
	local v6 = ""
	local v7 = ""
	local v8 = ""
	local v9 = ""

	for k, item in list do
		v5 ..= item.targetUserId .. ","
		v6 ..= item.absolutePosition .. ","
		v7 ..= (item.contextType or "") .. ","
		v8 ..= (item.friendRequestOriginSource or "") .. ","
		v9 ..= (item.candidateState or "") .. ","
	end

	fireAnalyticsEvent(EventNames.RowSeen, {
		targetUserId = v5,
		absolutePosition = v6,
		contextType = v7,
		friendRequestOriginSource = v8,
		candidateState = v9
	})
end

local function useFireRowSeenEvent()
	local ref = React.useRef({})

	local ref2 = React.useRef({})

	return {
		onRowAnalyticsInfo = React.useCallback(function(p2, p3)
			ref.current[p2.absolutePosition] = { info = p2, isReady = p3 }

			if p3 and ref2.current[p2.targetUserId] == false then
				ref2.current[p2.targetUserId] = true
				fireRowSeenEvent({ p2 })
			end
		end, {}),
		sendImpressions = React.useCallback(function(items)
			local infos = {}

			for k, item in items do
				local v5 = ref.current[item]

				if not (v5 and ref2.current[v5.info.targetUserId] == nil) then
					continue
				end

				ref2.current[v5.info.targetUserId] = v5.isReady

				if v5.isReady then
					table.insert(infos, v5.info)
				end
			end

			fireRowSeenEvent(infos)
		end, {})
	}
end

return useFireRowSeenEvent
