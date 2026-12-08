local CaptureService = game:GetService("CaptureService")

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local parent = MomentsCreation.Parent

local MomentsCommon = require(parent.MomentsCommon)
require(parent.MomentsTypes)

local EventNames = MomentsCommon.Analytics.EventNames
local fireAnalyticsEvent = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local makeCreationEventFields = require(MomentsCreation.Analytics.makeCreationEventFields)
local normalizeMomentMetadata = require(MomentsCreation.Utils.normalizeMomentMetadata)
local GetFFlagMomentsUseUploadPostAsync = MomentsCommon.Flags.GetFFlagMomentsUseUploadPostAsync
local makePostMetadata = require(MomentsCreation.Utils.makePostMetadata)
local FFlagMomentsCreationSessionId = require(MomentsCreation.Flags.FFlagMomentsCreationSessionId)
local FFlagMomentsCreateMomentOutcomeEvents = require(MomentsCreation.Flags.FFlagMomentsCreateMomentOutcomeEvents)

local game2 = game

local engineFeature = game:GetEngineFeature("CaptureServiceUploadUniverseIdOverride")

game:DefineFastString("MomentsUploadUniverseId", "8357232245")

local function injectUniverseIdOverride(p)
	local gameId = game2.GameId

	if gameId ~= nil and gameId > 0 then
		return p
	end

	local clone = table.clone(p)
	clone.universeIdOverride = tonumber(game:GetFastString("MomentsUploadUniverseId"))
	return clone
end

local function makePublishedFields(p, p2: string?) -- 1 equivalent call inferred from this helper
	local captureDescriptorFields = makeCreationEventFields.makeCaptureDescriptorFields(p)

	for k, v in makeCreationEventFields.makeCreationBaseFields(p2) do
		captureDescriptorFields[k] = v
	end

	return captureDescriptorFields
end

local function createMoment(p, p2, p3, p4: string?, p5): boolean
	local v

	if engineFeature then
		local gameId = game2.GameId

		if gameId == nil or not (gameId > 0) then
			v = table.clone(p2)
			v.universeIdOverride = tonumber(game:GetFastString("MomentsUploadUniverseId"))
		else
			v = p2
		end
	else
		v = p2
	end

	local momentMetadata = normalizeMomentMetadata(v)

	local fFlagMomentsUseUploadPostAsync = GetFFlagMomentsUseUploadPostAsync()
	local success, result

	if fFlagMomentsUseUploadPostAsync then
		local v2

		if FFlagMomentsCreationSessionId then
			v2 = p4
		end

		local postMetadata = makePostMetadata(p2, p, v2)

		if FFlagMomentsCreateMomentOutcomeEvents then
			fireAnalyticsEvent(EventNames.EditingFlowMomentPublished, makePublishedFields(p, p4)) -- inferred equivalent call

			success, result = pcall(function()
				return (p5 or game:GetService("MomentsService")):CreatePostAsync(postMetadata)
			end)
		else
			success, result = pcall(function()
				(p5 or game:GetService("MomentsService")):CreatePostAsync(postMetadata)
			end)
		end
	else
		success, result = pcall(function()
			CaptureService:UploadCaptureAndPostMoment(p, momentMetadata, p3)
		end)
	end

	if success then
		if FFlagMomentsCreateMomentOutcomeEvents and fFlagMomentsUseUploadPostAsync then
			local assetId

			if result ~= nil then
				assetId = result.assetId
			end

			local operationId

			if result ~= nil then
				operationId = result.operationId
			end

			local assetId2

			if not (assetId == nil or assetId == 0) then
				assetId2 = tostring(assetId)
			end

			local v2 = {
				assetId = assetId2,
				localId = tostring(p.LocalId),
				captureType = makeCreationEventFields.enumName(p.CaptureType)
			}

			if FFlagMomentsCreationSessionId and operationId ~= nil and operationId ~= "" then
				v2.correlationId = operationId
			end

			for k, v3 in makeCreationEventFields.makeCreationBaseFields(p4) do
				v2[k] = v3
			end

			fireAnalyticsEvent(EventNames.EditingFlowMomentPostedToFeed, v2)
			return true
		else
			local captureDescriptorFields = makeCreationEventFields.makeCaptureDescriptorFields(p)

			for k, v2 in makeCreationEventFields.makeCreationBaseFields(p4) do
				captureDescriptorFields[k] = v2
			end

			fireAnalyticsEvent(EventNames.EditingFlowMomentPublished, captureDescriptorFields)
			return true
		end
	else
		local v2 = {
			captureType = makeCreationEventFields.enumName(p.CaptureType),
			localId = tostring(p.LocalId),
			error = tostring(result),
			status = "GenericFailure"
		}

		for k, v3 in makeCreationEventFields.makeCreationBaseFields(p4) do
			v2[k] = v3
		end

		fireAnalyticsEvent(EventNames.UploadCaptureFailed, v2)
		return false
	end
end

return createMoment
