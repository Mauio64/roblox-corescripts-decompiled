local AssetService = game:GetService("AssetService")
local AvatarCreationService = game:GetService("AvatarCreationService")
local ExperienceAuthService = game:GetService("ExperienceAuthService")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local CorePackages = game:GetService("CorePackages")
local SignalsExperimental = require(CorePackages.Packages.SignalsExperimental)

local parent = script.Parent
local FFlagUseSignalsForPublishAssetPrompt = require(parent.Flags.FFlagUseSignalsForPublishAssetPrompt)

require(parent.Stores.GetIECPublishPromptStore.createIECPublishPromptStore)
local OpenPublishAssetPrompt = require(parent.Thunks.OpenPublishAssetPrompt)
local OpenPublishAvatarPrompt = require(parent.Thunks.OpenPublishAvatarPrompt)
local OpenPublishAvatarAssetPrompt = require(parent.Thunks.OpenPublishAvatarAssetPrompt)
local OpenPublishMakeupLookPrompt = require(parent.Thunks.OpenPublishMakeupLookPrompt)
local OpenResultModal = require(parent.Thunks.OpenResultModal)
local SetHumanoidModel = require(parent.Actions.SetHumanoidModel)
local SetAccessoryInstance = require(parent.Actions.SetAccessoryInstance)
local SetPriceInRobux = require(parent.Actions.SetPriceInRobux)
local OpenValidationErrorModal = require(parent.Actions.OpenValidationErrorModal)
local PurchasePrompt = require(CorePackages.Workspace.Packages.PurchasePrompt)
local PublishAssetAnalytics = PurchasePrompt.PublishAssetAnalytics

local engineFeature = game:GetEngineFeature("PromptImportAnimationClipFromVideoAsyncEnabled")

local function updateModelAttachmentsWithWrapDeformers(instance)
	instance.Parent = RobloxReplicatedStorage

	for _, part in instance:GetChildren() do
		if not part:IsA("MeshPart") then
			continue
		end

		local wrapDeformer = part:FindFirstChildWhichIsA("WrapDeformer")

		if not wrapDeformer then
			continue
		end

		for _, attachment in part:GetChildren() do
			if attachment:IsA("Attachment") then
				attachment.CFrame = wrapDeformer:GetDeformedCFrameAsync(attachment.CFrame)
			end
		end
	end
end

local function setAnalyticsItemDetails(data)
	if data.instanceToPublish or data.serializedInstance then
		PublishAssetAnalytics.setItemDetails(PublishAssetAnalytics.ItemType.Asset, data.assetType.Name)
	elseif data.outfitToPublish then
		PublishAssetAnalytics.setItemDetails(PublishAssetAnalytics.ItemType.Outfit, Enum.OutfitType.Avatar.Name)
	elseif data.makeupLookToPublish then
		PublishAssetAnalytics.setItemDetails(PublishAssetAnalytics.ItemType.Outfit, Enum.OutfitType.Makeup.Name)
	elseif data.accessoryToPublish then
		PublishAssetAnalytics.setItemDetails(PublishAssetAnalytics.ItemType.Asset, data.accessoryType.Name)
	end
end

local function ConnectAssetServiceEvents(object)
	local connections = {}

	table.insert(connections, ExperienceAuthService.OpenAuthPrompt:Connect(function(p, list, data)
		local isVideoToAnimationFlow = engineFeature and data.isVideoToAnimationFlow

		if #list == 1 and list[1] == Enum.ExperienceAuthScope.CreatorAssetsCreate and not isVideoToAnimationFlow then
			setAnalyticsItemDetails(data)

			if data.instanceToPublish then
				if FFlagUseSignalsForPublishAssetPrompt then
					object.openPublishAssetPrompt(data.instanceToPublish, data.assetType, p, list)
				else
					object:dispatch(OpenPublishAssetPrompt(data.instanceToPublish, data.assetType, p, list))
				end
			elseif data.serializedInstance then
				local deserializeInstance = AssetService:DeserializeInstance(data.serializedInstance)

				if FFlagUseSignalsForPublishAssetPrompt then
					object.openPublishAssetPrompt(deserializeInstance, data.assetType, p, list)
				else
					object:dispatch(OpenPublishAssetPrompt(deserializeInstance, data.assetType, p, list))
				end
			elseif data.outfitToPublish then
				if FFlagUseSignalsForPublishAssetPrompt then
					object.openPublishAvatarPrompt(p, list)
				else
					object:dispatch(OpenPublishAvatarPrompt(p, list))
				end
			elseif data.makeupLookToPublish then
				local makeupEntries = data.makeupEntries

				if FFlagUseSignalsForPublishAssetPrompt then
					object.openPublishMakeupLookPrompt(p, list, makeupEntries)
				else
					object:dispatch(OpenPublishMakeupLookPrompt(p, list, makeupEntries))
				end
			elseif data.accessoryToPublish then
				local accessoryType = data.accessoryType

				if FFlagUseSignalsForPublishAssetPrompt then
					object.openPublishAvatarAssetPrompt(accessoryType, p, list)
				else
					object:dispatch(OpenPublishAvatarAssetPrompt(accessoryType, p, list))
				end
			end
		end
	end))

	table.insert(connections, AssetService.OpenPublishResultModal:Connect(function(p)
		if FFlagUseSignalsForPublishAssetPrompt then
			object.openResultModal(p)
		else
			object:dispatch(OpenResultModal(p))
		end
	end))

	local function checkNewEventsExist()
		return AvatarCreationService.UgcValidationSuccess and AvatarCreationService.UgcValidationFailure
	end

	if pcall(checkNewEventsExist) then
		table.insert(connections, AvatarCreationService.UgcValidationSuccess:Connect(function(p, p2, p3)
			local v, v2

			if FFlagUseSignalsForPublishAssetPrompt then
				local promptType = object.getPromptType(false)
				v = promptType == "PublishAvatarAsset" or promptType == "PublishMakeupLook"
				v2 = object.getGuid(false) == p
			else
				local state = object:getState()

				v = state
					and (state.promptRequest.promptInfo.promptType == "PublishAvatarAsset" or state.promptRequest.promptInfo.promptType == "PublishMakeupLook")

				v2 = state and state.promptRequest.promptInfo.guid == p
			end

			if v then
				local deserializeAvatarModel = AvatarCreationService:DeserializeAvatarModel(p2)

				if FFlagUseSignalsForPublishAssetPrompt then
					SignalsExperimental.batch(function()
						object.setAccessoryInstance(deserializeAvatarModel)

						if p3 then
							object.setPriceInRobux(p3)
						end
					end)
					return
				end

				object:dispatch(SetAccessoryInstance(deserializeAvatarModel))

				if p3 then
					object:dispatch(SetPriceInRobux(p3))
				end
			elseif v2 then
				local deserializeAvatarModel = AvatarCreationService:DeserializeAvatarModel(p2)

				updateModelAttachmentsWithWrapDeformers(deserializeAvatarModel)

				if FFlagUseSignalsForPublishAssetPrompt then
					SignalsExperimental.batch(function()
						object.setHumanoidModel(deserializeAvatarModel)
						object.setPriceInRobux(p3)
					end)
				else
					object:dispatch(SetHumanoidModel(deserializeAvatarModel))
					object:dispatch(SetPriceInRobux(p3))
				end
			end
		end))
	end

	if pcall(checkNewEventsExist) then
		table.insert(connections, AvatarCreationService.UgcValidationFailure:Connect(function(p, p2)
			local v

			if FFlagUseSignalsForPublishAssetPrompt then
				v = object.getGuid(false) == p
			else
				local state = object:getState()
				v = state and state.promptRequest.promptInfo.guid == p
			end

			if v then
				if FFlagUseSignalsForPublishAssetPrompt then
					object.openValidationErrorModal(p2)
				else
					object:dispatch(OpenValidationErrorModal(p2))
				end
			end
		end))
	end

	return connections
end

return ConnectAssetServiceEvents
