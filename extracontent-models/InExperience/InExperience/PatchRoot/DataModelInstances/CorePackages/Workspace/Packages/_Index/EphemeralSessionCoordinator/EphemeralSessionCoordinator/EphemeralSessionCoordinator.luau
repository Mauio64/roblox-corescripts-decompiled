local FriendsCallingService = game:GetService("FriendsCallingService")

local ephemeralSessionCoordinator = script:FindFirstAncestor("EphemeralSessionCoordinator")
local parent = ephemeralSessionCoordinator.Parent

local React = require(parent.React)
local SignalsReact = require(parent.SignalsReact)
local useSignalState = SignalsReact.useSignalState
local RoactUtils = require(parent.RoactUtils)
local RoactRodux = RoactUtils.Hooks.RoactRodux
local useDispatch = RoactRodux.useDispatch
local useSelector = RoactRodux.useSelector

local GetFriendsCallingStore = require(parent.FriendsCalling.GetFriendsCallingStore)
local Http = require(parent.SquadsCore.Http)
local Thunks = require(parent.SquadsCore.Thunks)
local leaveSquad = Thunks.leaveSquad
local Hooks = require(parent.SquadsCore.Hooks)
local useCurrentSquadId = Hooks.useCurrentSquadId

local SquadExternalContractProvider = require(parent.SquadsCore.SquadExternalContractProvider)
local SquadExternalContractContext = SquadExternalContractProvider.SquadExternalContractContext

local Logger = require(ephemeralSessionCoordinator.Logger)

local NetworkingSquads = Http.NetworkingSquads
local NetworkStatus = Http.RoduxNetworking.Enum.NetworkStatus

local v = { Call = "Call", Squad = "Squad", None = "None" }

local function selectIsSquadPaused(p)
	local squad = p.Squad and p.Squad.Squad

	if squad and squad.currentSquadPersist then
		return squad.currentSquadPersist.isPaused
	end

	return false
end

local function selectIsJoiningSquad(p): boolean
	if p.Squad == nil then
		return false
	end

	return NetworkingSquads.JoinSquad.getStatus(p, {}) == NetworkStatus.Fetching
		or NetworkingSquads.CreateOrJoinSquad.getStatus(p, {}) == NetworkStatus.Fetching
		or NetworkingSquads.ActOnPartyNudge.getStatus(p, {}) == NetworkStatus.Fetching
end

local function endCall(p: string) -- 1 equivalent call inferred from this helper
	local success, result = pcall(function()
		FriendsCallingService:EndCall(p, "LuaEndAction")
	end)

	if not success then
		Logger:warning("FriendsCallingService:EndCall failed for {}: {}", p, (tostring(result)))
	end

	return success
end

local function isCallLive(p: string): boolean
	for _, child in FriendsCallingService:GetChildren() do
		if child.ClassName == "FriendsCallingInstance" and child.CallId == p then
			return child.Phase ~= Enum.FriendsCallingPhase.Ended
		end
	end

	return false
end

local function pickWinner(data, p: string, p2: string, p3: string?): string
	if data == nil then
		return "Call"
	end

	local v2

	if data.callId == p then
		v2 = p2 ~= p3 or data.isJoiningSquad
	elseif data.winner == "Squad" then
		v2 = data.squadId == p2
	else
		v2 = false
	end

	return if v2 then "Squad" else "Call"
end

local function resolveConflict(current, p: string?, p2: string?, current2: string?)
	if p == nil or p2 == nil then
		return "None", false
	end

	if current ~= nil and current.callId == p and current.squadId == p2 then
		return current.winner, false
	end

	local v2

	if current == nil then
		v2 = v.Call
	else
		local v3

		if current.callId == p then
			v3 = p2 ~= current2 or current.isJoiningSquad
		elseif current.winner == v.Squad then
			v3 = current.squadId == p2
		else
			v3 = false
		end

		v2 = if v3 then v.Squad else v.Call
	end

	if v2 == "Squad" then
		Logger:info("Squad {} is newer than call {}, ending the call", p2, p)

		v2 = not endCall(p) and (isCallLive(p) and "Call" or "None") or "Squad" -- inferred equivalent call
	end

	return v2, v2 == "Call"
end

local function EphemeralSessionCoordinator(): nil
	local v2 = useDispatch()
	local v3 = React.useContext(SquadExternalContractContext)
	local callId = useSignalState(GetFriendsCallingStore(false).getCallId)
	local v4 = useCurrentSquadId()
	local v5 = useSelector(selectIsSquadPaused)
	local isJoiningSquad = useSelector(selectIsJoiningSquad)
	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)

	React.useEffect(function()
		if v5 then
			ref.current = nil
			return
		end

		local current = ref.current

		if current == nil or current.callId ~= callId then
			ref2.current = nil
		end

		local conflict, v6 = resolveConflict(current, callId, v4, ref2.current)
		ref.current = {
			callId = callId,
			squadId = v4,
			isJoiningSquad = isJoiningSquad,
			winner = conflict
		}

		if v6 then
			Logger:info("Call {} is active in squad {}, leaving the squad", callId, v4)
			ref2.current = v4
			v2(leaveSquad(nil, v3.setSquadPrompt, nil, v3.squadLocation, true))
		end
	end, { callId, v4, v5, isJoiningSquad, v2, v3.setSquadPrompt, v3.squadLocation })

	return nil
end

return EphemeralSessionCoordinator
