local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local AvatarInventory = require(parent.DataHydration.AvatarInventory)
local Signals = require(parent.Signals)
local createComputed = Signals.createComputed
local createSignal = Signals.createSignal

local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
require(AvatarWorkshop.Stores.AvatarStateTypes)
local HumanoidDescriptionAssets = require(AvatarWorkshop.Utils.HumanoidDescriptionAssets)
local createAvatarStateFromOutfitDetail = require(AvatarWorkshop.Utils.createAvatarStateFromOutfitDetail)
local equipOutfit = require(AvatarWorkshop.Utils.equipOutfit)
require(AvatarWorkshop.Utils.getOutfitKind)
local isWearingOutfit = require(AvatarWorkshop.Utils.isWearingOutfit)

local assetTypeFromId = AvatarAssetTypeMappings.assetTypeFromId

local function createAvatarStateStore()
	local signal, v = createSignal(nil)

	local getHumanoidDescription = createComputed(function(p)
		local v2 = signal(p)
		return if v2 then v2.humanoidDescription else nil
	end)

	local function editDescription(fn)
		local v2 = signal(false)

		if v2 == nil then
			return
		end

		local clone = v2.humanoidDescription:Clone()

		if not fn(clone) then
			return
		end

		v(table.freeze({ humanoidDescription = clone, rigType = v2.rigType, gearId = v2.gearId }))
	end

	local function load(avatarStateFromOutfitDetail)
		v(table.freeze({
			humanoidDescription = avatarStateFromOutfitDetail.humanoidDescription:Clone(),
			rigType = avatarStateFromOutfitDetail.rigType,
			gearId = avatarStateFromOutfitDetail.gearId
		}))
	end

	local v2 = false

	local function loadCurrentAvatar()
		if v2 or signal(false) ~= nil then
			return
		end

		v2 = true
		AvatarInventory.fetchCurrentAvatar():andThen(function(p)
			v2 = false

			if signal(false) ~= nil then
				return
			end

			local avatarStateFromOutfitDetail = createAvatarStateFromOutfitDetail(p)

			HumanoidDescriptionAssets.setEquippedEmotes(avatarStateFromOutfitDetail.humanoidDescription, p.emotes)
			load(avatarStateFromOutfitDetail)
		end, function(p)
			v2 = false

			if typeof(p) == "table" then
				warn("AvatarWorkshop: couldn't load the current avatar:", p.responseCode, p.errorMessage)
			else
				warn("AvatarWorkshop: couldn't load the current avatar:", p)
			end
		end)
	end

	local getRigType = createComputed(function(p)
		local v3 = signal(p)
		return if v3 then v3.rigType else nil
	end)

	local getGearId = createComputed(function(p)
		local v3 = signal(p)
		return if v3 then v3.gearId else nil
	end)

	local function setGearId(gearId: number?)
		local v3 = signal(false)

		if v3 == nil or v3.gearId == gearId then
			return
		end

		v(table.freeze({
			humanoidDescription = v3.humanoidDescription,
			rigType = v3.rigType,
			gearId = gearId
		}))
	end

	local getEquippedAssetIds = createComputed(function(p)
		local result = {}
		local v3 = signal(p)

		if not v3 then
			return result
		end

		for _, v4 in HumanoidDescriptionAssets.getEquippedAssetIds(v3.humanoidDescription) do
			result[v4] = true
		end

		if v3.gearId then
			result[v3.gearId] = true
		end

		return result
	end)

	local function takeOffOutfit(p)
		editDescription(function(p2)
			local v3 = false

			for _, asset in p.assets do
				local v4 = assetTypeFromId[asset.assetType.id]

				if v4 and HumanoidDescriptionAssets.unequipAsset(p2, asset.id, v4) then
					v3 = true
				end
			end

			return v3
		end)

		for _, asset in p.assets do
			if not (asset.assetType.id == Enum.AvatarAssetType.Gear.Value and getGearId(false) == asset.id) then
				continue
			end

			setGearId(nil)
		end
	end

	return {
		getAvatarState = signal,
		getHumanoidDescription = getHumanoidDescription,
		getRigType = getRigType,
		getGearId = getGearId,
		getEquippedAssetIds = getEquippedAssetIds,
		load = load,
		toggleOutfit = function(p, p2)
			local v3 = signal(false)

			if v3 == nil then
				loadCurrentAvatar()
			elseif
				(p2 == "DynamicHead" or p2 == "Shoes" or p2 == "Animations")
				and isWearingOutfit(createAvatarStateFromOutfitDetail(p), p2, v3)
			then
				takeOffOutfit(p)
			else
				v(table.freeze(equipOutfit(v3, p, p2)))
			end
		end,
		loadCurrentAvatar = loadCurrentAvatar,
		setRigType = function(rigType)
			local v3 = signal(false)

			if v3 == nil or v3.rigType == rigType then
				return
			end

			v(table.freeze({
				humanoidDescription = v3.humanoidDescription,
				rigType = rigType,
				gearId = v3.gearId
			}))
		end,
		setGearId = setGearId,
		toggleAsset = function(p: number, p2)
			local v3 = getEquippedAssetIds(false)[p] == true

			if p2 == Enum.AvatarAssetType.Gear then
				if v3 then
					p = nil
				end

				setGearId(p)
			elseif v3 then
				editDescription(function(p3)
					return HumanoidDescriptionAssets.unequipAsset(p3, p, p2)
				end)
			else
				editDescription(function(p3)
					return HumanoidDescriptionAssets.equipAsset(p3, p, p2)
				end)
			end
		end
	}
end

return createAvatarStateStore
