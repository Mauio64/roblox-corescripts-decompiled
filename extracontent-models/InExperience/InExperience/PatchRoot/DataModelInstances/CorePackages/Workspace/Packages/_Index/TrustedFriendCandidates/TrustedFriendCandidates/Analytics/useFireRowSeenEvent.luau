local parent = script:FindFirstAncestor("TrustedFriendCandidates").Parent

local React = require(parent.React)

local EventNames = require(script.Parent.EventNames)
local fireAnalyticsEvent = require(script.Parent.fireAnalyticsEvent)

local function fireRowSeenEvent(list)
	if #list == 0 then
		return
	end

	local targetUserId = ""
	local absolutePosition = ""
	local contextType = ""
	local friendRequestOriginSource = ""
	local candidateState = ""

	for _, item in list do
		targetUserId ..= item.targetUserId .. ","
		absolutePosition ..= item.absolutePosition .. ","
		contextType ..= (item.contextType or "") .. ","
		friendRequestOriginSource ..= (item.friendRequestOriginSource or "") .. ","
		candidateState ..= (item.candidateState or "") .. ","
	end

	fireAnalyticsEvent(EventNames.RowSeen, {
		targetUserId = targetUserId,
		absolutePosition = absolutePosition,
		contextType = contextType,
		friendRequestOriginSource = friendRequestOriginSource,
		candidateState = candidateState
	})
end

local function useFireRowSeenEvent()
	local ref = React.useRef({})

	local ref2 = React.useRef({})

	return {
		onRowAnalyticsInfo = React.useCallback(function(info, isReady: boolean)
			ref.current[info.absolutePosition] = { info = info, isReady = isReady }

			if isReady and ref2.current[info.targetUserId] == false then
				ref2.current[info.targetUserId] = true
				fireRowSeenEvent({ info })
			end
		end, {}),
		sendImpressions = React.useCallback(function(items)
			local infos = {}

			for _, item in items do
				local v = ref.current[item]

				if not (v and ref2.current[v.info.targetUserId] == nil) then
					continue
				end

				ref2.current[v.info.targetUserId] = v.isReady

				if v.isReady then
					table.insert(infos, v.info)
				end
			end

			fireRowSeenEvent(infos)
		end, {})
	}
end

return useFireRowSeenEvent
