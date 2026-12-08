local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

require(parent.HttpClient)
local Promise = require(parent.Promise)
local Signals = require(parent.Signals)
local createSignal = Signals.createSignal

local SaveOutfitFailureEnum = require(AvatarWorkshop.Enums.SaveOutfitFailureEnum)
require(AvatarWorkshop.Stores.AvatarStateTypes)
local createOutfitRequestFromAvatarState = require(AvatarWorkshop.Utils.createOutfitRequestFromAvatarState)
local postCreateOutfit = require(AvatarWorkshop.WebApi.postCreateOutfit)

local function failed(failure)
	return table.freeze({ success = false, failure = failure })
end

local function toFailure(data) -- 1 equivalent call inferred from this helper
	local statusCode

	if data.response then
		statusCode = data.response.statusCode
	end

	if statusCode == 403 and data.responseCode == 1 then
		return SaveOutfitFailureEnum.OutfitLimitReached
	end

	if statusCode == 400 and data.responseCode == 4 then
		return SaveOutfitFailureEnum.InvalidName
	end

	if statusCode == 401 then
		return SaveOutfitFailureEnum.PermissionDenied
	end

	return SaveOutfitFailureEnum.Other
end

local function createOutfitSaverStore(options)
	local v = options or {}

	local signal, v2 = createSignal(false)
	local v3 = nil
	local v4 = nil
	local v5 = nil

	local function isInFlightRequest(data, p: string): boolean -- 1 equivalent call inferred from this helper
		local v6 = v4

		return v6 ~= nil
			and p == v5
			and data.humanoidDescription == v6.humanoidDescription
			and data.rigType == v6.rigType
			and data.gearId == v6.gearId
	end

	local function createOutfit(data, p: string)
		local scale = nil
		return Promise.try(function()
			local outfitRequestFromAvatarState = createOutfitRequestFromAvatarState(data, p)
			scale = outfitRequestFromAvatarState.outfitDefinition.updateOutfitModel.scale
			return postCreateOutfit(outfitRequestFromAvatarState, v.network)
		end):andThen(function(outfitId: number?)
			return table.freeze({ success = true, outfitId = outfitId })
		end):catch(function(data2)
			if typeof(data2) ~= "table" then
				warn("AvatarWorkshop: couldn't save the avatar as an outfit:", data2)
				return failed(SaveOutfitFailureEnum.Other)
			end

			local failure = toFailure(data2) -- inferred equivalent call

			if failure == SaveOutfitFailureEnum.Other then
				local v6

				if data2.response then
					v6 = data2.response.statusCode
				end

				if v6 == 400 and data2.responseCode == 13 and scale then
					local errorMessage = data2.errorMessage or tostring(data2)

					local HttpService = game:GetService("HttpService")
					warn(
						"AvatarWorkshop: couldn't save the avatar as an outfit:",
						errorMessage,
						"scale sent:",
						HttpService:JSONEncode(scale)
					)
				else
					warn(
						"AvatarWorkshop: couldn't save the avatar as an outfit:",
						data2.errorMessage or tostring(data2)
					)
				end
			end

			return failed(failure)
		end)
	end

	local function handleFor(object)
		return object:andThen(function(p)
			return p
		end)
	end

	local function saveAvatarAsOutfit(data, p: string)
		if v3 then
			if isInFlightRequest(data, p) then -- inferred equivalent call
				return handleFor(v3)
			end

			return Promise.resolve(failed(SaveOutfitFailureEnum.SaveInProgress))
		else
			v2(true)
			local flag = false

			local function finish() -- 1 equivalent call inferred from this helper
				if flag then
					return
				end

				flag = true
				v3 = nil
				v4 = nil
				v5 = nil
				v2(false)
			end

			local v6 = createOutfit(data, p):andThen(function(p2)
				finish() -- inferred equivalent call

				if p2.success and v.onOutfitCreated then
					xpcall(v.onOutfitCreated, function(p3)
						warn("AvatarWorkshop: saved the avatar as an outfit, but onOutfitCreated failed:", p3)
					end, p2.outfitId)
				end

				return p2
			end)

			if not flag then
				v3 = v6

				v4 = {
					humanoidDescription = data.humanoidDescription,
					rigType = data.rigType,
					gearId = data.gearId
				}

				v5 = p
			end

			v6:finally(finish)
			return handleFor(v6)
		end
	end

	return { getIsSaving = signal, saveAvatarAsOutfit = saveAvatarAsOutfit }
end

return createOutfitSaverStore
