local CorePackages = game:GetService("CorePackages")

local performFetch = require("@game/CorePackages/Workspace/Packages/Http").PerformFetch

local module = require("@luauforge/bundled/dJT")
local Promise = require(CorePackages.Packages.Promise)
local module2 = require("@luauforge/bundled/eiD")
local module3 = require("@luauforge/bundled/fQU")
local module4 = require("@luauforge/bundled/dPe")
local module5 = require("@luauforge/bundled/dJI")
local module6 = require("@luauforge/bundled/fRy")

local module7 = require("@luauforge/bundled/fRz")
local AvatarExperienceAnalytics = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics")

local reportAvatarEventCounterNoAnalyticsArgument = AvatarExperienceAnalytics.reportAvatarEventCounterNoAnalyticsArgument
local reportAvatarEditorServiceCounter = AvatarExperienceAnalytics.reportAvatarEditorServiceCounter
local AVATAR_EDITOR_SERVICE_EVENTS = AvatarExperienceAnalytics.Constants.AVATAR_EDITOR_SERVICE_EVENTS
local AVATAR_EDITOR_SERVICE_COUNTER_STATUS = AvatarExperienceAnalytics.Constants.AVATAR_EDITOR_SERVICE_COUNTER_STATUS
local fFlagAXAvatarEditorServiceTelemetryV2 = AvatarExperienceAnalytics.Flags.FFlagAXAvatarEditorServiceTelemetryV2

local fFlagAXDeprecateAvatarEditorServiceTelemetryV1 = AvatarExperienceAnalytics.Flags.FFlagAXDeprecateAvatarEditorServiceTelemetryV1
local module9 = require("@luauforge/bundled/ehk")
require("@luauforge/bundled/abe")
require("@luauforge/bundled/eaM")

local fFlagAXBackgroundsOutfitPersistence = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXBackgroundsOutfitPersistence
local fFlagAXOutfitPageRevamp = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXOutfitPageRevamp

local fFlagAXLookTryOnConvertR6ToR15 = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXLookTryOnConvertR6ToR15

local fFlagAXSpawnEffectSaveRoundTrip = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXSpawnEffectSaveRoundTrip

local fFlagAXSpawnEffectReplacedByOutfit = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXSpawnEffectReplacedByOutfit
local AvatarExperienceCommon = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")

local getHumanoidDescriptionFromStateForOutfitType = AvatarExperienceCommon.Utils.getHumanoidDescriptionFromStateForOutfitType
local outfitTypes = AvatarExperienceCommon.Enums.OutfitTypes

local v5 = {
	toastMessage = "Feature.Avatar.Message.InvalidName",
	isLocalized = false,
	toastType = module5.InformationMessage
}

local v6 = {
	toastMessage = "Feature.Avatar.Message.ReachedMaxOutfits",
	isLocalized = false,
	toastType = module5.InformationMessage
}

local v7 = {
	toastMessage = "Feature.Avatar.Message.UnknownErrorCreatingOutfit",
	isLocalized = false,
	toastType = module5.InformationMessage
}

return function(p2, p3, p4, callback, p5, p6, p7)
	module.isTypeOrNil(p2, "string", "CreateOutfit thunk expects name to be a string or nil")
	module.isType(p3, "table", "CreateOutfit thunk expects avatarEditorAnalytics to be a table")
	module.isTypeOrNil(p4, "function", "CreateOutfit thunk expects checkIsMounted to be a function or nil")

	module.isTypeOrNil(
		callback,
		"function",
		"CreateOutfit thunk expects onComplete to be a callback or nil"
	)
	module.isTypeOrNil(
		p5,
		"Instance",
		"CreateOutfit thunk expects altHumanoidDescription to be an Instance or nil"
	)

	if fFlagAXOutfitPageRevamp then
		module.isTypeOrNil(p6, "string", "CreateOutfit thunk expects outfitType to be a string or nil")
	end

	if fFlagAXLookTryOnConvertR6ToR15 then
		module.isTypeOrNil(p7, "string", "CreateOutfit thunk expects altAvatarType to be a string or nil")
	end

	return function(p8, p9)
		local avatarEditorService = p9.avatarEditorService
		return performFetch.Single(module2.CreateOutfitKey, function(object)
			local state = object:getState()
			local v8
			v8 = fFlagAXLookTryOnConvertR6ToR15 and p7
				or state.AvatarExperience.AvatarEditor.Character.AvatarType
			local v9 = Enum.HumanoidRigType[v8]
			local v10 = 0

			local v11 = fFlagAXOutfitPageRevamp and p6 == outfitTypes.Makeup
			local v12

			if fFlagAXOutfitPageRevamp then
				v12 = if v11 then Enum.OutfitType.Makeup else Enum.OutfitType.Avatar
			else
				v12 = nil
			end

			local v13

			if p5 == nil then
				if fFlagAXOutfitPageRevamp and v11 then
					v13 = getHumanoidDescriptionFromStateForOutfitType(state.AvatarExperience, p6)
				else
					v13 = module6.getHumanoidDescriptionFromState(state.AvatarExperience)

					if fFlagAXSpawnEffectSaveRoundTrip then
						AvatarExperienceCommon.Utils.setAvatarEffectDescriptions(
							v13,
							state.AvatarExperience.AvatarEditor.Character.EquippedAssets
						)
					end
				end
			else
				v13 = p5

				if fFlagAXSpawnEffectReplacedByOutfit and not v11 then
					AvatarExperienceCommon.Utils.setAvatarEffectDescriptions(
						v13,
						state.AvatarExperience.AvatarEditor.Character.EquippedAssets
					)
				end
			end

			if module7() then
				v10 = module6.getGearAssetIdFromState(state.AvatarExperience)
			end

			local v14 = fFlagAXBackgroundsOutfitPersistence
				and {
					ProfileConfiguration = AvatarExperienceCommon.Backgrounds.buildOutfitProfileConfiguration(state.AvatarExperience)
				}
				or nil

			return Promise.new(function(callback2, callback3)
				if fFlagAXAvatarEditorServiceTelemetryV2 then
					reportAvatarEditorServiceCounter(
						AVATAR_EDITOR_SERVICE_EVENTS.NoPromptCreateOutfit,
						AVATAR_EDITOR_SERVICE_COUNTER_STATUS.Request
					)
				end

				local v15

				if fFlagAXOutfitPageRevamp then
					v15 = avatarEditorService:NoPromptCreateOutfit(v13, v9, p2, v10, v14, v12)
				elseif module7() then
					v15 = avatarEditorService:NoPromptCreateOutfit(v13, v9, p2, v10, v14)
				else
					v15 = avatarEditorService:NoPromptCreateOutfit(v13, v9, p2, 0, v14)
				end

				while not v15 do
					if fFlagAXAvatarEditorServiceTelemetryV2 then
						reportAvatarEditorServiceCounter(
							AVATAR_EDITOR_SERVICE_EVENTS.NoPromptCreateOutfit,
							AVATAR_EDITOR_SERVICE_COUNTER_STATUS.Error
						)
					end

					avatarEditorService.PromptCreateOutfitCompleted:Wait()

					if fFlagAXAvatarEditorServiceTelemetryV2 then
						reportAvatarEditorServiceCounter(
							AVATAR_EDITOR_SERVICE_EVENTS.NoPromptCreateOutfit,
							AVATAR_EDITOR_SERVICE_COUNTER_STATUS.Request
						)
					end

					if fFlagAXOutfitPageRevamp then
						v15 = avatarEditorService:NoPromptCreateOutfit(v13, v9, p2, v10, v14, v12)
					else
						v15 = avatarEditorService:NoPromptCreateOutfit(v13, v9, p2, 0, v14)
					end

					if not fFlagAXDeprecateAvatarEditorServiceTelemetryV1 then
						reportAvatarEventCounterNoAnalyticsArgument(module9.Counter.AvatarEditorServiceErrors.NoPromptCreateOutfit)
					end
				end

				local v16, v17 = avatarEditorService.PromptCreateOutfitCompleted:Wait()

				if v16 == Enum.AvatarPromptResult.Success then
					if fFlagAXAvatarEditorServiceTelemetryV2 then
						reportAvatarEditorServiceCounter(
							AVATAR_EDITOR_SERVICE_EVENTS.NoPromptCreateOutfit,
							AVATAR_EDITOR_SERVICE_COUNTER_STATUS.Success
						)
					end

					p3.outfitCreated(p2)

					object:dispatch(module4({
						toastMessage = module3.translateString("Feature.Avatar.Message.AvatarAdded", {
							avatarName = p2
						}),
						isLocalized = true,
						toastType = module5.SuccessConfirmation
					}))

					callback2()

					if callback ~= nil then
						callback(true)
					end
				else
					if v17 == Enum.CreateOutfitFailure.InvalidName then
						object:dispatch(module4(v5))
					elseif v17 == Enum.CreateOutfitFailure.OutfitLimitReached then
						object:dispatch(module4(v6))
					elseif v17 == Enum.CreateOutfitFailure.Other then
						object:dispatch(module4(v7))
					end

					if not fFlagAXDeprecateAvatarEditorServiceTelemetryV1 then
						reportAvatarEventCounterNoAnalyticsArgument(module9.Counter.AvatarEditorServiceErrors.CreateOutfit)
					end

					if fFlagAXAvatarEditorServiceTelemetryV2 then
						reportAvatarEditorServiceCounter(
							AVATAR_EDITOR_SERVICE_EVENTS.NoPromptCreateOutfit,
							AVATAR_EDITOR_SERVICE_COUNTER_STATUS.Error,
							v17 or v16
						)
					end

					callback3()

					if callback ~= nil then
						callback(false)
					end
				end
			end)
		end)(p8):catch(function(p10) end)
	end
end
