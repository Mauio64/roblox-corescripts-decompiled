local ShouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleConstants = require(script.Parent.VoiceDebugRoleConstants)

local EventName = VoiceDebugRoleConstants.EventName
local OperationType = VoiceDebugRoleConstants.OperationType

local set = { [VoiceDebugViewerRole.Player] = true, [VoiceDebugViewerRole.Creator] = true }

local creatorSet = { [VoiceDebugViewerRole.Creator] = true }

local v = {
	rttMs = creatorSet,
	incomingStreams = creatorSet,
	outgoingStreams = creatorSet,
	incomingJitterMs = creatorSet,
	outgoingJitterMs = creatorSet,
	incomingPackets = creatorSet,
	outgoingPackets = creatorSet,
	incomingPacketsLost = creatorSet,
	outgoingPacketsLost = creatorSet,
	incomingPacketsDiscarded = creatorSet,
	outgoingPacketsDiscarded = creatorSet,
	jitterBufferDelayMs = creatorSet,
	incomingBitrateKbps = creatorSet,
	outgoingBitrateKbps = creatorSet,
	outgoingCodec = creatorSet,
	incomingLossPercent = creatorSet,
	outgoingLossPercent = creatorSet
}

local v2 = {
	[EventName.VoiceSetupFailed] = set,
	[EventName.ReJoinedVoice] = set,
	[EventName.ReJoinedVoiceV2] = set,
	[EventName.ClientRetryJoin] = set,
	[EventName.ClientRetryJoinWithConfig] = set,
	[EventName.JoinedVoice] = creatorSet,
	[EventName.JoinedVoiceV2] = creatorSet,
	[EventName.VoiceChatSubscriptionInitialBatchEmpty] = creatorSet,
	[EventName.VoiceMigration] = creatorSet,
	[EventName.ACSCleanup] = creatorSet,
	[EventName.VoiceChatPlayerMuteStatusChangedEvent] = creatorSet,
	[EventName.VoiceChatPlayerMuteStateChangedClientToServer] = creatorSet,
	[EventName.VoiceChatPlayerMuteStateChangedServerToClient] = creatorSet
}

local v3 = {
	[OperationType.ClientJoinOperation] = set,
	[OperationType.ClientLeaveOperation] = set,
	[OperationType.ClientMuteUnmuteOperation] = set,
	[OperationType.ClientPeerLocalMuteUnmuteOperation] = set,
	[OperationType.ConnectOperation] = creatorSet
}

local v4 = {
	[OperationType.ClientLeaveOperation] = creatorSet,
	[OperationType.ClientCullingOperation] = creatorSet
}

local v5 = { OperationType.ClientLeaveOperation, OperationType.ClientCullingOperation }

local function allows(p, p2: string?, p3: string?): boolean
	if p2 == nil or p3 == nil then
		return false
	end

	local v6 = p[p3]
	return v6 ~= nil and v6[p2] == true
end

local function canSeeStat(p: string?, item: string?): boolean -- 1 equivalent call inferred from this helper
	if not ShouldShowVoiceDebugRoleViews() or (p == nil or item == nil) then
		return false
	end

	local v6 = v[item]
	return v6 ~= nil and v6[p] == true
end

local VoiceDebugRoleAccess = {}

function VoiceDebugRoleAccess.getStatFields()
	if ShouldShowVoiceDebugRoleViews() then
		return v
	end

	return {}
end

function VoiceDebugRoleAccess.getEventNames()
	if ShouldShowVoiceDebugRoleViews() then
		return v2
	end

	return {}
end

function VoiceDebugRoleAccess.getOperationTypes()
	if ShouldShowVoiceDebugRoleViews() then
		return v3
	end

	return {}
end

function VoiceDebugRoleAccess.getSummarizedOperationTypes()
	if ShouldShowVoiceDebugRoleViews() then
		return v4
	end

	return {}
end

function VoiceDebugRoleAccess.getSummarizedOperationOrder()
	if ShouldShowVoiceDebugRoleViews() then
		return v5
	end

	return {}
end

VoiceDebugRoleAccess.canSeeStat = canSeeStat

function VoiceDebugRoleAccess.canSeeEvent(p: string?, p2: string?): boolean
	if not ShouldShowVoiceDebugRoleViews() or (p == nil or p2 == nil) then
		return false
	end

	local v6 = v2[p2]
	return v6 ~= nil and v6[p] == true
end

function VoiceDebugRoleAccess.canSeeOperation(p: string?, p2: string?): boolean
	if not ShouldShowVoiceDebugRoleViews() or (p == nil or p2 == nil) then
		return false
	end

	local v6 = v3[p2]
	return v6 ~= nil and v6[p] == true
end

function VoiceDebugRoleAccess.canSeeOperationSummary(p: string?, p2: string?): boolean
	if not ShouldShowVoiceDebugRoleViews() or (p == nil or p2 == nil) then
		return false
	end

	local v6 = v4[p2]
	return v6 ~= nil and v6[p] == true
end

function VoiceDebugRoleAccess.filterStatKeys(p: string?, items)
	if not ShouldShowVoiceDebugRoleViews() then
		return {}
	end

	local result = {}

	for _, item in items do
		if canSeeStat(p, item) then -- inferred equivalent call
			table.insert(result, item)
		end
	end

	return result
end

return VoiceDebugRoleAccess
