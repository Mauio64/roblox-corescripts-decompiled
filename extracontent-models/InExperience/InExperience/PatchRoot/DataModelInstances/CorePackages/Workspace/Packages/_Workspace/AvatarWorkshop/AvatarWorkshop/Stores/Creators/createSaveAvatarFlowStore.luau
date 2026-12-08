local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local Signals = require(parent.Signals)
local createSignal = Signals.createSignal

require(AvatarWorkshop.Stores.AvatarStateTypes)
local SaveAvatarFlowStepEnum = require(AvatarWorkshop.Enums.SaveAvatarFlowStepEnum)
local SaveOutfitFailureEnum = require(AvatarWorkshop.Enums.SaveOutfitFailureEnum)
require(AvatarWorkshop.Stores.Creators.createWornOutfitStore)
require(AvatarWorkshop.Stores.Creators.createOutfitSaverStore)

local function createSaveAvatarFlowStore(p)
	local signal, v = createSignal(nil)

	local signal2, v2 = createSignal(nil)

	local signal3, v3 = createSignal(nil)

	local signal4, v4 = createSignal(nil)
	local signal5, v5 = createSignal(false)

	local signal6, v6 = createSignal(nil)

	local v7 = nil
	local v8 = ""
	local v9 = true
	local v10 = nil
	local flag = false

	local count = 0

	local function close() -- 4 equivalent calls inferred from this helper
		count += 1
		v7 = nil
		v8 = ""
		v9 = true
		v10 = nil
		flag = false
		v(nil)
		v2(nil)
		v3(nil)
		v4(nil)
		v5(false)
	end

	local function canRetry(failure) -- 1 equivalent call inferred from this helper
		if failure == SaveOutfitFailureEnum.InvalidName then
			return v9
		end

		return failure == SaveOutfitFailureEnum.SaveInProgress
	end

	local function showDuplicateNoticeIfWorn(): boolean -- 2 equivalent calls inferred from this helper
		if flag then
			return false
		end

		local wornOutfit = p.wornOutfitStore.getWornOutfit(false)

		if wornOutfit == nil then
			return false
		end

		v2(wornOutfit.itemName or "")
		v(SaveAvatarFlowStepEnum.DuplicateNotice)
		return true
	end

	local function save()
		local v11 = v7

		if v11 == nil then
			return
		end

		local v12 = count
		v4(nil)
		v5(false)
		v(SaveAvatarFlowStepEnum.Saving)

		p.outfitSaverStore.saveAvatarAsOutfit(v11, v8):andThen(function(p2)
			if count ~= v12 then
				return
			end

			if p2.success then
				local v13 = v10
				local name = v8
				close() -- inferred equivalent call
				v6({ name = name })

				if v13 then
					v13()
				end
			else
				local failure = p2.failure or SaveOutfitFailureEnum.Other
				v4(failure)
				v5(canRetry(failure)) -- inferred equivalent call
				v(SaveAvatarFlowStepEnum.SaveFailed)
			end
		end):catch(function(p2)
			if count ~= v12 then
				return
			end

			warn("createSaveAvatarFlowStore: saving the avatar failed:", p2)
			v4(SaveOutfitFailureEnum.Other)
			v5(false)
			v(SaveAvatarFlowStepEnum.SaveFailed)
		end)
	end

	return {
		getStep = signal,
		getDuplicateOutfitName = signal2,
		getDefaultName = signal3,
		getSaveFailure = signal4,
		getCanRetry = signal5,
		getAddedAvatar = signal6,
		dismissAddedAvatar = function()
			v6(nil)
		end,
		start = function(p2)
			local v11 = signal(false)

			if v11 ~= nil and v11 ~= SaveAvatarFlowStepEnum.SaveFailed then
				return
			end

			close() -- inferred equivalent call
			v6(nil)
			local v12

			if p2 then
				v12 = p2.onSaved
			end

			v10 = v12

			if not showDuplicateNoticeIfWorn() then -- inferred equivalent call
				v(SaveAvatarFlowStepEnum.AddAvatar)
			end
		end,
		confirmDuplicate = function()
			if signal(false) == SaveAvatarFlowStepEnum.DuplicateNotice then
				flag = true
				v(SaveAvatarFlowStepEnum.AddAvatar)
			end
		end,
		confirmAvatar = function(p2, flag2: boolean)
			if signal(false) ~= SaveAvatarFlowStepEnum.AddAvatar or showDuplicateNoticeIfWorn() then -- inferred equivalent call
				return
			end

			v7 = p2
			v9 = flag2

			if v9 then
				v(SaveAvatarFlowStepEnum.NameAvatar)
				return
			end

			v8 = ""
			save()
		end,
		confirmName = function(p2: string)
			if signal(false) ~= SaveAvatarFlowStepEnum.NameAvatar then
				return
			end

			v8 = p2
			save()
		end,
		retry = function()
			if signal(false) ~= SaveAvatarFlowStepEnum.SaveFailed or not signal5(false) then
				return
			end

			if signal4(false) ~= SaveOutfitFailureEnum.InvalidName then
				save()

				return
			end

			v4(nil)
			v5(false)
			v3(v8)
			v(SaveAvatarFlowStepEnum.NameAvatar)
		end,
		cancel = function()
			if signal(false) ~= nil then
				close() -- inferred equivalent call
			end
		end,
		dismissFailure = function()
			if signal(false) == SaveAvatarFlowStepEnum.SaveFailed then
				close() -- inferred equivalent call
			end
		end
	}
end

return createSaveAvatarFlowStore
