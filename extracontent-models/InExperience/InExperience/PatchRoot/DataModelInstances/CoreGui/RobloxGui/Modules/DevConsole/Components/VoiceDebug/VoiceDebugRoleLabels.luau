local ShouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugOperationLabels = require(script.Parent.VoiceDebugOperationLabels)
local VoiceDebugRoleConstants = require(script.Parent.VoiceDebugRoleConstants)

local EventName = VoiceDebugRoleConstants.EventName
local OperationType = VoiceDebugRoleConstants.OperationType
local Text = VoiceDebugRoleConstants.Text

local v = {
	[EventName.VoiceSetupFailed] = Text.VoiceSetupFailedLabel,
	[EventName.ReJoinedVoice] = Text.Reconnected,
	[EventName.ReJoinedVoiceV2] = Text.Reconnected,
	[EventName.ClientRetryJoin] = Text.Reconnecting,
	[EventName.ClientRetryJoinWithConfig] = Text.Reconnecting
}

local set = { [EventName.ClientRetryJoin] = true, [EventName.ClientRetryJoinWithConfig] = true }

local set2 = {
	[EventName.ReJoinedVoice] = true,
	[EventName.ReJoinedVoiceV2] = true,
	[EventName.JoinedVoice] = true,
	[EventName.JoinedVoiceV2] = true,
	[EventName.VoiceSetupFailed] = true
}

local v2 = {
	[EventName.JoinedVoice] = Text.JoinSucceededNote,
	[EventName.JoinedVoiceV2] = Text.JoinSucceededNote,
	[EventName.VoiceChatSubscriptionInitialBatchEmpty] = Text.JoinedHearsNoOneNote,
	[EventName.VoiceMigration] = Text.MigrationNote,
	[EventName.ACSCleanup] = Text.TeardownConfirmedNote
}

local v3 = {
	[OperationType.ClientJoinOperation] = Text.JoinedVoiceLabel,
	[OperationType.ClientLeaveOperation] = Text.LeftVoiceLabel,
	[OperationType.ClientMuteUnmuteOperation] = Text.MicToggledLabel,
	[OperationType.ClientPeerLocalMuteUnmuteOperation] = Text.PeerHearingToggledLabel
}
local VoiceDebugRoleLabels = {}

function VoiceDebugRoleLabels.getPlayerEventLabels()
	if ShouldShowVoiceDebugRoleViews() then
		return v
	end

	return {}
end

function VoiceDebugRoleLabels.getCreatorEventNotes()
	if ShouldShowVoiceDebugRoleViews() then
		return v2
	end

	return {}
end

function VoiceDebugRoleLabels.getPlayerOperationLabels()
	if ShouldShowVoiceDebugRoleViews() then
		return v3
	end

	return {}
end

function VoiceDebugRoleLabels.labelForEvent(p: string, p2: string)
	if not ShouldShowVoiceDebugRoleViews() then
		return ""
	end

	if p == VoiceDebugViewerRole.Player then
		return v[p2] or VoiceDebugOperationLabels.labelForEventName(p2)
	end

	local labelForEventName = VoiceDebugOperationLabels.labelForEventName(p2)
	local v4 = v2[p2]

	if v4 then
		return labelForEventName .. Text.CreatorNoteSeparator .. v4
	end

	return labelForEventName
end

function VoiceDebugRoleLabels.labelForOperation(p: string, p2: string, value: string)
	if not ShouldShowVoiceDebugRoleViews() then
		return ""
	end

	if p == VoiceDebugViewerRole.Player then
		return v3[p2] or VoiceDebugOperationLabels.labelForOperationType(p2)
	end

	local v4 = value:match("::(.+)$") or value
	return VoiceDebugOperationLabels.labelForOperationType(p2) .. Text.OperationStateSeparator .. VoiceDebugOperationLabels.humanizeName(v4)
end

function VoiceDebugRoleLabels.isReconnecting(items): boolean
	if not ShouldShowVoiceDebugRoleViews() then
		return false
	end

	for _, item in items do
		if set[item] then
			return true
		end

		if set2[item] then
			return false
		end
	end

	return false
end

return VoiceDebugRoleLabels
