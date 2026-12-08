local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/React")
local RealtimeDelivery = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/RealtimeDelivery")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/SignalsReact")

local CallCardStatus = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/CallCard/CallCardStatus")
local getCallCard = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/CallCard/getCallCard")
require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/CallCard/mapCallCard")
local parseCallCard = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/CallCard/parseCallCard")

local FFlagFriendsCallingDebugTraceLua = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/FriendsCalling/FFlagFriendsCallingDebugTraceLua")
local GetFriendsCallingStore = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/FriendsCalling/GetFriendsCallingStore")
local logFriendsCallingTelemetry = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/FriendsCalling/logFriendsCallingTelemetry")
local FriendsCallingTelemetryEvent = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/FriendsCalling/FriendsCallingTelemetryEvent")
local FriendsCallingTelemetryEventType = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/FriendsCalling/FriendsCallingTelemetryEventType")
local FriendsCallingTelemetrySurface = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/FriendsCalling/FriendsCallingTelemetrySurface")

local useSignalState = SignalsReact.useSignalState

local set = {
	[CallCardStatus.Answered] = true,
	[CallCardStatus.Declined] = true,
	[CallCardStatus.Cancelled] = true,
	[CallCardStatus.Missed] = true
}

local friendsCallingPhase = Enum.FriendsCallingPhase

local v5 = {
	[friendsCallingPhase.Ringing] = CallCardStatus.Ringing,
	[friendsCallingPhase.Active] = CallCardStatus.Ongoing,
	[friendsCallingPhase.Ended] = CallCardStatus.Ended
}

local function sameSnapshot(data, data2): boolean
	if data == nil or data2 == nil then
		return data == data2
	end

	return data.callId == data2.callId
		and data.status == data2.status
		and data.otherCallId == data2.otherCallId
		and data.initiatorUserId == data2.initiatorUserId
end

local function useCallCard(p2)
	local callId = p2.callId
	local state, setState = React.useState(nil)
	local ref = React.useRef(0)
	local ref2 = React.useRef(nil)

	local v6 = if state == nil or state.callId ~= callId then p2 else state
	local ref3 = React.useRef(v6)
	ref3.current = v6

	local v7 = React.useMemo(function()
		return Signals.createComputed(function(p3)
			local callId2 = nil
			local v8 = nil

			for k, v9 in GetFriendsCallingStore(p3).getCalls(p3) do
				if v9.callId == callId then
					v8 = v9
				elseif v9.callId ~= "" and callId2 == nil then
					callId2 = v9.callId
				end
			end

			local v9 = {
				callId = callId,
				status = 0,
				otherCallId = 0,
				initiatorUserId = 0
			}

			local v10 = if v8 ~= nil then v5[v8.phase] else nil
			v9.status = v10
			v9.otherCallId = callId2
			local v11 = if v8 ~= nil then v8.initiatorUserId else nil
			v9.initiatorUserId = v11
			return v9
		end, sameSnapshot)
	end, { callId })
	local v8 = useSignalState(v7)

	if v8.callId ~= callId then
		v8 = nil
	end

	local status = if v8 ~= nil then v8.status else nil

	local v9 = React.useCallback(function()
		if v7(false).status ~= nil or set[ref3.current.status] then
			return
		end

		ref.current += 1
		local current = ref.current
		getCallCard(callId, function(p3)
			if current == ref.current then
				local v11 = parseCallCard.applyCallCardRefresh(p2, p3)

				if FFlagFriendsCallingDebugTraceLua then
					logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallCard, FriendsCallingTelemetryEvent.CallCardRefreshed, FriendsCallingTelemetryEventType.CheckPoint, callId, {
						status = v11.status
					})
				end

				setState(v11)
			elseif FFlagFriendsCallingDebugTraceLua then
				logFriendsCallingTelemetry(FriendsCallingTelemetrySurface.CallCard, FriendsCallingTelemetryEvent.CallCardRefreshStale, FriendsCallingTelemetryEventType.CheckPoint, callId)
			end
		end)
	end, { callId, v7, p2 })

	React.useEffect(function()
		return function()
			ref.current += 1
		end
	end, {})

	React.useEffect(function()
		local v10 = if status ~= nil then callId else nil

		if ref2.current == callId and v10 == nil then
			v9()
		end

		ref2.current = v10
	end, { callId, status, v9 })

	RealtimeDelivery.useRealtimeNamespace("CallV2", function(list)
		if typeof(list) ~= "table" then
			return
		end

		for i, item in ipairs(list) do
			if typeof(item) == "table" and item.type == "CallCardUpdated" and item.callId == callId then
				v9()
				break
			end
		end
	end, { callId, v9 })

	RealtimeDelivery.useRealtimeConnectionStateChanged("CallV2", function(p3, p4)
		if p3 == Enum.ConnectionState.Connected and p4 then
			v9()
		end
	end, { v9 })

	local otherCallId = if v8 ~= nil then v8.otherCallId else nil
	local initiatorUserId = if v8 ~= nil then v8.initiatorUserId else nil
	local Players = game:GetService("Players")
	local localPlayer = Players.LocalPlayer
	local v10

	if initiatorUserId == nil or initiatorUserId == 0 or localPlayer == nil then
		v10 = v6.isInitiator
	else
		v10 = localPlayer.UserId == initiatorUserId
	end

	if status == nil then
		local v11 = false
		local v12 = nil

		if not FFlagFriendsCallingDebugTraceLua then
			return v6, otherCallId, false, v12, nil
		end

		if state == nil or state.callId ~= callId then
			return v6, otherCallId, v11, v12, "message"
		end

		return v6, otherCallId, v11, v12, "refresh"
	else
		local v11 = {
			callId = v6.callId,
			isInitiator = v10,
			status = status,
			durationSeconds = nil,
			enableJoin = v6.enableJoin
		}

		local v12 = true
		local v13 = if FFlagFriendsCallingDebugTraceLua then status else nil

		if FFlagFriendsCallingDebugTraceLua then
			return v11, otherCallId, true, v13, "live"
		end

		return v11, otherCallId, v12, v13, nil
	end
end

return useCallCard
