local ShouldShowVoiceDebugRoleViews = require(script.Parent.Parent.ShouldShowVoiceDebugRoleViews)
local VoiceDebugFieldMeta = require(script.Parent.VoiceDebugFieldMeta)
local VoiceDebugRoleConstants = require(script.Parent.VoiceDebugRoleConstants)

local QualityRating = VoiceDebugRoleConstants.QualityRating
local CandidatePath = VoiceDebugRoleConstants.CandidatePath

local v = { incomingLossPercent = true, outgoingLossPercent = true }

local function severityForQuality(p: string, value: number?) -- 1 equivalent call inferred from this helper
	if v[p] and type(value) == "number" and VoiceDebugRoleConstants.POOR_LOSS_PERCENT <= value then
		return "error"
	end

	return VoiceDebugFieldMeta.getFieldSeverity(p, value)
end

local VoiceDebugRoleDerived = {}

function VoiceDebugRoleDerived.rateConnectionQuality(data)
	if not ShouldShowVoiceDebugRoleViews() then
		return nil
	end

	local v2 = {
		rttMs = data.rttMs,
		incomingLossPercent = data.incomingLossPercent,
		incomingJitterMs = data.incomingJitterMs,
		outgoingLossPercent = data.outgoingLossPercent,
		outgoingJitterMs = data.outgoingJitterMs
	}
	local v3 = false
	local flag = false

	for _, v4 in VoiceDebugRoleConstants.QUALITY_FIELD_KEYS do
		local v5 = severityForQuality(v4, v2[v4]) -- inferred equivalent call

		if v5 == "error" then
			return QualityRating.Poor
		end

		v3 = v5 == "warn" or v3

		if v5 ~= nil then
			flag = true
		end
	end

	if v3 then
		return QualityRating.Fair
	end

	return if flag then QualityRating.Good else nil
end

function VoiceDebugRoleDerived.connectionStateFromIce(p: string?, p2: string?)
	if not ShouldShowVoiceDebugRoleViews() then
		return nil
	end

	local v2 = nil

	for _, v3 in { p, p2 } do
		local v4 = v3 and VoiceDebugRoleConstants.ICE_CONNECTION_STATE_MAPPING[v3]

		if
			v4
			and (v2 == nil or VoiceDebugRoleConstants.CONNECTION_STATE_RANK[v4] > VoiceDebugRoleConstants.CONNECTION_STATE_RANK[v2])
		then
			v2 = v4
		end
	end

	return v2
end

function VoiceDebugRoleDerived.candidatePathFromPair(p: string?, p2: string?)
	if not ShouldShowVoiceDebugRoleViews() then
		return nil
	end

	local v2

	if p == nil then
		v2 = false
	else
		v2 = p ~= ""
	end

	local v3

	if p2 == nil then
		v3 = false
	else
		v3 = p2 ~= ""
	end

	if not (v2 or v3) then
		return nil
	end

	if p == VoiceDebugRoleConstants.RELAY_CANDIDATE_TYPE or p2 == VoiceDebugRoleConstants.RELAY_CANDIDATE_TYPE then
		return CandidatePath.Relayed
	end

	return if v2 and v3 then CandidatePath.Direct else nil
end

function VoiceDebugRoleDerived.summarizeOperations(items, p: string, p2: number?)
	if not ShouldShowVoiceDebugRoleViews() then
		return { count = 0, perMinute = 0 }
	end

	local v2 = nil
	local v3 = nil

	for _, item in items do
		local timestampSeconds = item.timestampSeconds

		if type(timestampSeconds) ~= "number" then
			continue
		end

		if v2 == nil or v2 < timestampSeconds then
			v2 = timestampSeconds
		end

		if v3 == nil or timestampSeconds < v3 then
			v3 = timestampSeconds
		end
	end

	local count = 0
	local v4 = p2 or v2
	local count2 = 0

	for _, item in items do
		if item.operationType ~= p then
			continue
		end

		count += 1
		local timestampSeconds = item.timestampSeconds

		if
			v4 ~= nil
			and type(timestampSeconds) == "number"
			and v4 - VoiceDebugRoleConstants.OPERATION_RATE_WINDOW_SECONDS <= timestampSeconds
		then
			count2 += 1
		end
	end

	local v5 = VoiceDebugRoleConstants.OPERATION_RATE_WINDOW_SECONDS

	if v4 ~= nil and v3 ~= nil then
		v5 = math.clamp(
			v4 - v3,
			VoiceDebugRoleConstants.SECONDS_PER_MINUTE,
			VoiceDebugRoleConstants.OPERATION_RATE_WINDOW_SECONDS
		)
	end

	return {
		count = count,
		perMinute = count2 / (v5 / VoiceDebugRoleConstants.SECONDS_PER_MINUTE)
	}
end

return VoiceDebugRoleDerived
