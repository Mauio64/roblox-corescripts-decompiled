local FriendsCallingService = game:GetService("FriendsCallingService")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/EphemeralSessionCoordinator/React")
local useSignalState = require("@game/CorePackages/Workspace/Packages/_Workspace/EphemeralSessionCoordinator/SignalsReact").useSignalState
local roactRodux = require("@game/CorePackages/Workspace/Packages/_Workspace/EphemeralSessionCoordinator/RoactUtils").Hooks.RoactRodux
local useDispatch = roactRodux.useDispatch
local useSelector = roactRodux.useSelector

local GetFriendsCallingStore = require("@game/CorePackages/Workspace/Packages/_Index/EphemeralSessionCoordinator/FriendsCalling/GetFriendsCallingStore")
local Http = require("@game/CorePackages/Workspace/Packages/_Index/EphemeralSessionCoordinator/SquadsCore/Http")
local leaveSquad = require("@game/CorePackages/Workspace/Packages/_Index/EphemeralSessionCoordinator/SquadsCore/Thunks").leaveSquad
local useCurrentSquadId = require("@game/CorePackages/Workspace/Packages/_Index/EphemeralSessionCoordinator/SquadsCore/Hooks").useCurrentSquadId

local squadExternalContractContext = require("@game/CorePackages/Workspace/Packages/_Index/EphemeralSessionCoordinator/SquadsCore/SquadExternalContractProvider").SquadExternalContractContext

local Logger = require("@game/CorePackages/Workspace/Packages/_Index/EphemeralSessionCoordinator/EphemeralSessionCoordinator/Logger")

local networkingSquads = Http.NetworkingSquads
local networkStatus = Http.RoduxNetworking.Enum.NetworkStatus

local v5 = { Call = "Call", Squad = "Squad", None = "None" }

local function selectIsSquadPaused(p2)
	local squad = p2.Squad and p2.Squad.Squad

	if squad and squad.currentSquadPersist then
		return squad.currentSquadPersist.isPaused
	end

	return false
end

local function selectIsJoiningSquad(p2): boolean
	if p2.Squad == nil then
		return false
	end

	return networkingSquads.JoinSquad.getStatus(p2, {}) == networkStatus.Fetching
		or networkingSquads.CreateOrJoinSquad.getStatus(p2, {}) == networkStatus.Fetching
		or networkingSquads.ActOnPartyNudge.getStatus(p2, {}) == networkStatus.Fetching
end

local function endCall(p2)
	local success, result = pcall(function()
		FriendsCallingService:EndCall(p2, "LuaEndAction")
	end)

	if not success then
		Logger:warning("FriendsCallingService:EndCall failed for {}: {}", p2, (tostring(result)))
	end

	return success
end

local function isCallLive(p2): boolean
	for i, child in FriendsCallingService:GetChildren() do
		if child.ClassName == "FriendsCallingInstance" and child.CallId == p2 then
			return child.Phase ~= Enum.FriendsCallingPhase.Ended
		end
	end

	return false
end

local function pickWinner(data, p2, p3, p4): string
	if data == nil then
		return "Call"
	end

	local v6

	if data.callId == p2 then
		v6 = p3 ~= p4 or data.isJoiningSquad
	else
		v6 = data.winner == "Squad" and data.squadId == p3
	end

	if v6 then
		return "Squad"
	end

	return "Call"
end

local function resolveConflict(current, p2, p3, current2)
	if p2 == nil or p3 == nil then
		return "None", false
	end

	if current ~= nil and current.callId == p2 and current.squadId == p3 then
		return current.winner, false
	end

	local v6

	if current == nil then
		v6 = v5.Call
	else
		local v7

		if current.callId == p2 then
			v7 = p3 ~= current2 or current.isJoiningSquad
		else
			v7 = current.winner == v5.Squad and current.squadId == p3
		end

		v6 = if v7 then v5.Squad else v5.Call
	end

	if v6 ~= "Squad" then
		return v6, v6 == "Call"
	end

	Logger:info("Squad {} is newer than call {}, ending the call", p3, p2)
	local success, result = pcall(function()
		FriendsCallingService:EndCall(p2, "LuaEndAction")
	end)

	if not success then
		Logger:warning("FriendsCallingService:EndCall failed for {}: {}", p2, (tostring(result)))
	end

	v6 = not success and (isCallLive(p2) and "Call" or "None") or v6

	return v6, v6 == "Call"
end

local function EphemeralSessionCoordinator(): nil
	local v6 = useDispatch()
	local v7 = React.useContext(squadExternalContractContext)
	local v8 = useSignalState(GetFriendsCallingStore(false).getCallId)
	local v9 = useCurrentSquadId()
	local v10 = useSelector(selectIsSquadPaused)
	local v11 = useSelector(selectIsJoiningSquad)
	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)

	React.useEffect(function()
		if v10 then
			ref.current = nil
			return
		end

		local current = ref.current

		if current == nil or current.callId ~= v8 then
			ref2.current = nil
		end

		local conflict, v12 = resolveConflict(current, v8, v9, ref2.current)
		ref.current = {
			callId = v8,
			squadId = v9,
			isJoiningSquad = v11,
			winner = conflict
		}

		if v12 then
			Logger:info("Call {} is active in squad {}, leaving the squad", v8, v9)
			ref2.current = v9
			v6(leaveSquad(nil, v7.setSquadPrompt, nil, v7.squadLocation, true))
		end
	end, { v8, v9, v10, v11, v6, v7.setSquadPrompt, v7.squadLocation })

	return nil
end

return EphemeralSessionCoordinator
