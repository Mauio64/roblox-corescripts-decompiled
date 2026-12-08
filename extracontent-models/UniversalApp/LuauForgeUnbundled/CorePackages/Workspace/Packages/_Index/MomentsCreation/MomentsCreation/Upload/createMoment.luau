local CaptureService = game:GetService("CaptureService")

local MomentsCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/MomentsCreation/MomentsCommon")
require("@game/CorePackages/Workspace/Packages/_Index/MomentsCreation/MomentsTypes")

local eventNames = MomentsCommon.Analytics.EventNames
local fireAnalyticsEvent = require("@game/CorePackages/Workspace/Packages/_Index/MomentsCreation/MomentsCreation/Analytics/fireAnalyticsEvent")
local makeCreationEventFields = require("@game/CorePackages/Workspace/Packages/_Index/MomentsCreation/MomentsCreation/Analytics/makeCreationEventFields")
local normalizeMomentMetadata = require("@game/CorePackages/Workspace/Packages/_Index/MomentsCreation/MomentsCreation/Utils/normalizeMomentMetadata")
local getFFlagMomentsUseUploadPostAsync = MomentsCommon.Flags.GetFFlagMomentsUseUploadPostAsync
local makePostMetadata = require("@game/CorePackages/Workspace/Packages/_Index/MomentsCreation/MomentsCreation/Utils/makePostMetadata")
local FFlagMomentsCreationSessionId = require("@game/CorePackages/Workspace/Packages/_Index/MomentsCreation/MomentsCreation/Flags/FFlagMomentsCreationSessionId")
local FFlagMomentsCreateMomentOutcomeEvents = require("@game/CorePackages/Workspace/Packages/_Index/MomentsCreation/MomentsCreation/Flags/FFlagMomentsCreateMomentOutcomeEvents")

local game2 = game

local engineFeature = game:GetEngineFeature("CaptureServiceUploadUniverseIdOverride")

game:DefineFastString("MomentsUploadUniverseId", "8357232245")

local function injectUniverseIdOverride(p2)
	local gameId = game2.GameId

	if gameId ~= nil and gameId > 0 then
		return p2
	end

	local clone = table.clone(p2)
	clone.universeIdOverride = tonumber(game:GetFastString("MomentsUploadUniverseId"))
	return clone
end

local function makePublishedFields(p2, p3)
	local captureDescriptorFields = makeCreationEventFields.makeCaptureDescriptorFields(p2)

	for k, v5 in makeCreationEventFields.makeCreationBaseFields(p3) do
		captureDescriptorFields[k] = v5
	end

	return captureDescriptorFields
end

local function createMoment(p2, p3, p4, p5, p6): boolean
	local v5

	if engineFeature then
		local gameId = game2.GameId

		if gameId == nil or not (gameId > 0) then
			v5 = table.clone(p3)
			v5.universeIdOverride = tonumber(game:GetFastString("MomentsUploadUniverseId"))
		else
			v5 = p3
		end
	else
		v5 = p3
	end

	local v6 = normalizeMomentMetadata(v5)

	local fFlagMomentsUseUploadPostAsync = getFFlagMomentsUseUploadPostAsync()
	local success, result

	if fFlagMomentsUseUploadPostAsync then
		local v8 = if FFlagMomentsCreationSessionId then p5 else nil
		local v9 = makePostMetadata(p3, p2, v8)

		if FFlagMomentsCreateMomentOutcomeEvents then
			local editingFlowMomentPublished = eventNames.EditingFlowMomentPublished
			local captureDescriptorFields = makeCreationEventFields.makeCaptureDescriptorFields(p2)

			for k, v11 in makeCreationEventFields.makeCreationBaseFields(p5) do
				captureDescriptorFields[k] = v11
			end

			fireAnalyticsEvent(editingFlowMomentPublished, captureDescriptorFields)

			success, result = pcall(function()
				return (p6 or game:GetService("MomentsService")):CreatePostAsync(v9)
			end)
		else
			success, result = pcall(function()
				(p6 or game:GetService("MomentsService")):CreatePostAsync(v9)
			end)
		end
	else
		success, result = pcall(function()
			CaptureService:UploadCaptureAndPostMoment(p2, v6, p4)
		end)
	end

	if success then
		if FFlagMomentsCreateMomentOutcomeEvents and fFlagMomentsUseUploadPostAsync then
			local assetId = if result ~= nil then result.assetId else nil
			local operationId = if result ~= nil then result.operationId else nil

			local v8 = if assetId ~= nil and assetId ~= 0 then tostring(assetId) else nil
			local v7 = {
				assetId = v8,
				localId = tostring(p2.LocalId),
				captureType = makeCreationEventFields.enumName(p2.CaptureType)
			}

			if FFlagMomentsCreationSessionId and operationId ~= nil and operationId ~= "" then
				v7.correlationId = operationId
			end

			for k, v9 in makeCreationEventFields.makeCreationBaseFields(p5) do
				v7[k] = v9
			end

			fireAnalyticsEvent(eventNames.EditingFlowMomentPostedToFeed, v7)
			return true
		else
			local captureDescriptorFields = makeCreationEventFields.makeCaptureDescriptorFields(p2)

			for k, v7 in makeCreationEventFields.makeCreationBaseFields(p5) do
				captureDescriptorFields[k] = v7
			end

			fireAnalyticsEvent(eventNames.EditingFlowMomentPublished, captureDescriptorFields)
			return true
		end
	else
		local v7 = {
			captureType = makeCreationEventFields.enumName(p2.CaptureType),
			localId = tostring(p2.LocalId),
			error = tostring(result),
			status = "GenericFailure"
		}

		for k, v8 in makeCreationEventFields.makeCreationBaseFields(p5) do
			v7[k] = v8
		end

		fireAnalyticsEvent(eventNames.UploadCaptureFailed, v7)
		return false
	end
end

return createMoment
