local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local Players = game:GetService("Players")

local AvatarInventory = require(parent.DataHydration.AvatarInventory)
local Signals = require(parent.Signals)
local createComputed = Signals.createComputed
local createSignal = Signals.createSignal

local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)
require(AvatarWorkshop.Stores.AvatarStateTypes)
local BodyPartColors = require(AvatarWorkshop.Utils.BodyPartColors)
local HumanoidDescriptionAssets = require(AvatarWorkshop.Utils.HumanoidDescriptionAssets)
local createAvatarStateFromOutfitDetail = require(AvatarWorkshop.Utils.createAvatarStateFromOutfitDetail)
local equipOutfit = require(AvatarWorkshop.Utils.equipOutfit)
require(AvatarWorkshop.Utils.getOutfitKind)
local isWearingOutfit = require(AvatarWorkshop.Utils.isWearingOutfit)
local saveAvatar = require(AvatarWorkshop.Utils.saveAvatar)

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

	local signal2, v2 = createSignal(nil)

	local function load(avatarStateFromOutfitDetail)
		v(table.freeze({
			humanoidDescription = avatarStateFromOutfitDetail.humanoidDescription:Clone(),
			rigType = avatarStateFromOutfitDetail.rigType,
			gearId = avatarStateFromOutfitDetail.gearId
		}))
	end

	local v3 = false
	local signal3, v4 = createSignal(false)

	local function loadCurrentAvatar()
		if v3 or signal(false) ~= nil then
			return
		end

		v3 = true
		v4(false)
		AvatarInventory.fetchCurrentAvatar():andThen(function(p)
			v3 = false

			if signal(false) ~= nil then
				return
			end

			local avatarStateFromOutfitDetail = createAvatarStateFromOutfitDetail(p)

			HumanoidDescriptionAssets.setEquippedEmotes(avatarStateFromOutfitDetail.humanoidDescription, p.emotes)
			load(avatarStateFromOutfitDetail)
			v2(signal(false))
		end, function(p)
			v3 = false
			v4(true)

			if typeof(p) == "table" then
				warn("AvatarWorkshop: couldn't load the current avatar:", p.responseCode, p.errorMessage)
			else
				warn("AvatarWorkshop: couldn't load the current avatar:", p)
			end
		end)
	end

	local getRigType = createComputed(function(p)
		local v5 = signal(p)
		return if v5 then v5.rigType else nil
	end)

	local function setRigType(rigType)
		local v5 = signal(false)

		if v5 == nil or v5.rigType == rigType then
			return
		end

		v(table.freeze({
			humanoidDescription = v5.humanoidDescription,
			rigType = rigType,
			gearId = v5.gearId
		}))
	end

	local getGearId = createComputed(function(p)
		local v5 = signal(p)
		return if v5 then v5.gearId else nil
	end)

	local function setGearId(gearId: number?)
		local v5 = signal(false)

		if v5 == nil or v5.gearId == gearId then
			return
		end

		v(table.freeze({
			humanoidDescription = v5.humanoidDescription,
			rigType = v5.rigType,
			gearId = gearId
		}))
	end

	local function setBodyPartColors(items, color: Color3)
		editDescription(function(p)
			local v5 = false

			for _, item in items do
				v5 = BodyPartColors.setColor(p, item, color) or v5
			end

			return v5
		end)
	end

	local getEquippedAssetIds = createComputed(function(p)
		local result = {}
		local v5 = signal(p)

		if not v5 then
			return result
		end

		for _, v6 in HumanoidDescriptionAssets.getEquippedAssetIds(v5.humanoidDescription) do
			result[v6] = true
		end

		if v5.gearId then
			result[v5.gearId] = true
		end

		for _, v6 in HumanoidDescriptionAssets.getEquippedEmotes(v5.humanoidDescription) do
			result[v6] = true
		end

		return result
	end)

	local function toggleAsset(p: number, p2, list)
		local v5 = getEquippedAssetIds(false)[p] == true

		if p2 == Enum.AvatarAssetType.Gear then
			if v5 then
				p = nil
			end

			setGearId(p)
		elseif v5 then
			editDescription(function(p3)
				return HumanoidDescriptionAssets.unequipAsset(p3, p, p2)
			end)
		else
			editDescription(function(p3)
				if list and table.find(list, p2) then
					local v6 = {}

					for _, item in list do
						if item ~= p2 then
							table.insert(v6, item)
						end
					end

					if #v6 > 0 then
						HumanoidDescriptionAssets.clearAssetTypes(p3, v6)
					end
				end

				return HumanoidDescriptionAssets.equipAsset(p3, p, p2)
			end)
		end
	end

	local getEquippedEmotes = createComputed(function(p)
		local v5 = signal(p)

		if v5 then
			return (HumanoidDescriptionAssets.getEquippedEmotes(v5.humanoidDescription))
		end

		return {}
	end)

	local function equipEmote(p: number, p2: number)
		editDescription(function(p3)
			return HumanoidDescriptionAssets.setEmoteSlot(p3, p2, p)
		end)
	end

	local function unequipEmote(p: number)
		editDescription(function(p2)
			return HumanoidDescriptionAssets.clearEmoteSlot(p2, p)
		end)
	end

	local function takeOffOutfit(p)
		editDescription(function(p2)
			local v5 = false

			for _, asset in p.assets do
				local v6 = assetTypeFromId[asset.assetType.id]

				if v6 and HumanoidDescriptionAssets.unequipAsset(p2, asset.id, v6) then
					v5 = true
				end
			end

			return v5
		end)

		for _, asset in p.assets do
			if not (asset.assetType.id == Enum.AvatarAssetType.Gear.Value and getGearId(false) == asset.id) then
				continue
			end

			setGearId(nil)
		end
	end

	local function toggleOutfit(p, p2)
		local v5 = signal(false)

		if v5 == nil then
			loadCurrentAvatar()
		elseif
			(p2 == "DynamicHead" or p2 == "Shoes" or p2 == "Animations")
			and isWearingOutfit(createAvatarStateFromOutfitDetail(p), p2, v5)
		then
			takeOffOutfit(p)
		else
			v(table.freeze(equipOutfit(v5, p, p2)))
		end
	end

	local getHasChanges = createComputed(function(p): boolean
		return signal(p) ~= signal2(p)
	end)

	local signal4, v5 = createSignal(false)

	local localPlayer = Players.LocalPlayer

	if localPlayer then
		localPlayer.CharacterAdded:Connect(function()
			v5(false)
		end)
	end

	local function getDroppedAssetIds(humanoidDescription, p)
		local set = {}

		for _, v6 in HumanoidDescriptionAssets.getEquippedAssetIds(p) do
			set[v6] = true
		end

		local result = {}
		local flag = false

		for _, v6 in HumanoidDescriptionAssets.getEquippedAssetIds(humanoidDescription) do
			if set[v6] then
				continue
			end

			result[v6] = true
			flag = true
		end

		return if flag then result else nil
	end

	local function save(): boolean
		local v6 = signal(false)

		if v6 == nil then
			return false
		end

		if v6 == signal2(false) then
			return true
		end

		local v7, v8 = saveAvatar(v6)

		if not v7 then
			return false
		end

		local v9

		if v8 then
			v9 = getDroppedAssetIds(v6.humanoidDescription, v8)
		else
			v9 = nil
		end

		local v10

		if v9 then
			local clone = v6.humanoidDescription:Clone()

			if HumanoidDescriptionAssets.unequipAssetIds(clone, v9) then
				v10 = table.freeze({
					humanoidDescription = clone,
					rigType = v6.rigType,
					gearId = v6.gearId
				})
			else
				v10 = v6
			end

			if signal(false) == v6 then
				v(v10)
			else
				editDescription(function(p)
					return HumanoidDescriptionAssets.unequipAssetIds(p, v9)
				end)
			end
		else
			v10 = v6
		end

		v2(v10)
		v5(true)
		return true
	end

	return {
		getAvatarState = signal,
		getHumanoidDescription = getHumanoidDescription,
		getRigType = getRigType,
		getGearId = getGearId,
		getLoadCurrentAvatarFailed = signal3,
		getEquippedAssetIds = getEquippedAssetIds,
		getEquippedEmotes = getEquippedEmotes,
		getHasChanges = getHasChanges,
		getHasPendingAvatar = signal4,
		load = load,
		toggleOutfit = toggleOutfit,
		loadCurrentAvatar = loadCurrentAvatar,
		setRigType = setRigType,
		setGearId = setGearId,
		setBodyPartColors = setBodyPartColors,
		toggleAsset = toggleAsset,
		equipEmote = equipEmote,
		unequipEmote = unequipEmote,
		save = save
	}
end

return createAvatarStateStore
