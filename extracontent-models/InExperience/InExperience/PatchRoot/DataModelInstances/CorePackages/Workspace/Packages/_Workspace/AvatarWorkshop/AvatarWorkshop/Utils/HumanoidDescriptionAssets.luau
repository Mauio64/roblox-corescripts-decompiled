local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

require(parent.DataHydration.AvatarInventory)
local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)

local assetTypeToAccessoryType = AvatarAssetTypeMappings.assetTypeToAccessoryType
local layeredClothingOrder = AvatarAssetTypeMappings.layeredClothingOrder
local assetTypeToMakeupType = AvatarAssetTypeMappings.assetTypeToMakeupType
local layeredMakeupOrder = AvatarAssetTypeMappings.layeredMakeupOrder
local spawnEffectAssetType = AvatarAssetTypeMappings.spawnEffectAssetType

local v = {
	Enum.AvatarAssetType.Shirt,
	Enum.AvatarAssetType.Pants,
	Enum.AvatarAssetType.TShirt,
	Enum.AvatarAssetType.Face,
	Enum.AvatarAssetType.Head,
	Enum.AvatarAssetType.Torso,
	Enum.AvatarAssetType.LeftArm,
	Enum.AvatarAssetType.RightArm,
	Enum.AvatarAssetType.LeftLeg,
	Enum.AvatarAssetType.RightLeg,
	Enum.AvatarAssetType.IdleAnimation,
	Enum.AvatarAssetType.WalkAnimation,
	Enum.AvatarAssetType.RunAnimation,
	Enum.AvatarAssetType.JumpAnimation,
	Enum.AvatarAssetType.FallAnimation,
	Enum.AvatarAssetType.ClimbAnimation,
	Enum.AvatarAssetType.SwimAnimation,
	Enum.AvatarAssetType.MoodAnimation
}

local function getPropertyAsset(instance, p)
	if p == Enum.AvatarAssetType.Shirt then
		return instance.Shirt
	end

	if p == Enum.AvatarAssetType.Pants then
		return instance.Pants
	end

	if p == Enum.AvatarAssetType.TShirt then
		return instance.GraphicTShirt
	end

	if p == Enum.AvatarAssetType.Face then
		return instance.Face
	end

	if p == Enum.AvatarAssetType.Head or p == Enum.AvatarAssetType.DynamicHead then
		return instance.Head
	end

	if p == Enum.AvatarAssetType.Torso then
		return instance.Torso
	end

	if p == Enum.AvatarAssetType.LeftArm then
		return instance.LeftArm
	end

	if p == Enum.AvatarAssetType.RightArm then
		return instance.RightArm
	end

	if p == Enum.AvatarAssetType.LeftLeg then
		return instance.LeftLeg
	end

	if p == Enum.AvatarAssetType.RightLeg then
		return instance.RightLeg
	end

	if p == Enum.AvatarAssetType.IdleAnimation then
		return instance.IdleAnimation
	end

	if p == Enum.AvatarAssetType.WalkAnimation then
		return instance.WalkAnimation
	end

	if p == Enum.AvatarAssetType.RunAnimation then
		return instance.RunAnimation
	end

	if p == Enum.AvatarAssetType.JumpAnimation then
		return instance.JumpAnimation
	end

	if p == Enum.AvatarAssetType.FallAnimation then
		return instance.FallAnimation
	end

	if p == Enum.AvatarAssetType.ClimbAnimation then
		return instance.ClimbAnimation
	end

	if p == Enum.AvatarAssetType.SwimAnimation then
		return instance.SwimAnimation
	end

	if p == Enum.AvatarAssetType.MoodAnimation then
		return instance.MoodAnimation
	end

	return nil
end

local function setPropertyAsset(instance, p, p2: number): boolean
	if p == Enum.AvatarAssetType.Shirt then
		instance.Shirt = p2
	elseif p == Enum.AvatarAssetType.Pants then
		instance.Pants = p2
	elseif p == Enum.AvatarAssetType.TShirt then
		instance.GraphicTShirt = p2
	elseif p == Enum.AvatarAssetType.Face then
		instance.Face = p2
	elseif p == Enum.AvatarAssetType.Head or p == Enum.AvatarAssetType.DynamicHead then
		instance.Head = p2
	elseif p == Enum.AvatarAssetType.Torso then
		instance.Torso = p2
	elseif p == Enum.AvatarAssetType.LeftArm then
		instance.LeftArm = p2
	elseif p == Enum.AvatarAssetType.RightArm then
		instance.RightArm = p2
	elseif p == Enum.AvatarAssetType.LeftLeg then
		instance.LeftLeg = p2
	elseif p == Enum.AvatarAssetType.RightLeg then
		instance.RightLeg = p2
	elseif p == Enum.AvatarAssetType.IdleAnimation then
		instance.IdleAnimation = p2
	elseif p == Enum.AvatarAssetType.WalkAnimation then
		instance.WalkAnimation = p2
	elseif p == Enum.AvatarAssetType.RunAnimation then
		instance.RunAnimation = p2
	elseif p == Enum.AvatarAssetType.JumpAnimation then
		instance.JumpAnimation = p2
	elseif p == Enum.AvatarAssetType.FallAnimation then
		instance.FallAnimation = p2
	elseif p == Enum.AvatarAssetType.ClimbAnimation then
		instance.ClimbAnimation = p2
	elseif p == Enum.AvatarAssetType.SwimAnimation then
		instance.SwimAnimation = p2
	elseif p == Enum.AvatarAssetType.MoodAnimation then
		instance.MoodAnimation = p2
	else
		return false
	end

	return true
end

local function createAccessoryInfo(assetId: number, p, p2: number?) -- 1 equivalent call inferred from this helper
	local accessoryType = assetTypeToAccessoryType[p]

	if accessoryType == nil then
		return nil
	end

	local order = p2 or layeredClothingOrder[p]
	return {
		AssetId = assetId,
		AccessoryType = accessoryType,
		IsLayered = order ~= nil,
		Order = order
	}
end

local function addChildAsset(parent2, p, assetId: number, p2: number?): boolean
	local makeupType = assetTypeToMakeupType[p]

	if makeupType then
		local makeupDescription = Instance.new("MakeupDescription")
		makeupDescription.MakeupType = makeupType
		makeupDescription.AssetId = assetId
		makeupDescription.Order = p2 or layeredMakeupOrder[p]
		makeupDescription.Parent = parent2
	else
		if spawnEffectAssetType == nil or p ~= spawnEffectAssetType then
			return false
		end

		local avatarEffectDescription = Instance.new("AvatarEffectDescription")
		avatarEffectDescription.AssetId = assetId
		avatarEffectDescription.EffectType = Enum.AvatarEffectType.Spawn
		avatarEffectDescription.Parent = parent2
	end

	return true
end

local function isChildAssetType(p): boolean -- 3 equivalent calls inferred from this helper
	if assetTypeToMakeupType[p] == nil then
		if spawnEffectAssetType == nil then
			return false
		end

		return p == spawnEffectAssetType
	end

	return true
end

local function getChildAssetIdOfType(child, p)
	if child:IsA("MakeupDescription") then
		if child.MakeupType == assetTypeToMakeupType[p] then
			return child.AssetId
		end

		return nil
	else
		if not child:IsA("AvatarEffectDescription") then
			return nil
		end

		local v2

		if p == spawnEffectAssetType then
			v2 = child.EffectType == Enum.AvatarEffectType.Spawn
		else
			v2 = false
		end

		return if v2 then child.AssetId else nil
	end
end

local function setEquippedEmotes(object, items)
	local v2 = {}
	local v3 = {}

	for _, item in items do
		local assetId = tostring(item.assetId)
		v2[assetId] = { item.assetId }
		table.insert(v3, { Name = assetId, Slot = item.position })
	end

	object:SetEmotes(v2)
	object:SetEquippedEmotes(v3)
end

local function getEquippedEmotes(object)
	local emotes = object:GetEmotes()
	local equippedEmotes = {}

	for _, v2 in object:GetEquippedEmotes() do
		local emote = emotes[v2.Name]

		if emote and emote[1] then
			equippedEmotes[v2.Slot] = emote[1]
		end
	end

	return equippedEmotes
end

local function setEquippedEmotesBySlot(p, equippedEmotes)
	local v2 = {}

	for k in equippedEmotes do
		table.insert(v2, k)
	end

	table.sort(v2)
	local v3 = {}

	for _, position in v2 do
		table.insert(v3, { assetId = equippedEmotes[position], position = position })
	end

	setEquippedEmotes(p, v3)
end

local function getAccessories(instance) -- 5 equivalent calls inferred from this helper
	return instance:GetAccessories(true)
end

local function keepOneMakeupPerOtherType(instance, p)
	for k, order in layeredMakeupOrder do
		if k == p then
			continue
		end

		local v2 = assetTypeToMakeupType[k]
		local v3 = nil

		for _, makeupDescription in instance:GetChildren() do
			if not (makeupDescription:IsA("MakeupDescription") and makeupDescription.MakeupType == v2) then
				continue
			end

			if v3 == nil then
				v3 = makeupDescription
			elseif
				makeupDescription.Order > v3.Order
				or makeupDescription.Order == v3.Order and makeupDescription.AssetId < v3.AssetId
			then
				v3:Destroy()
				v3 = makeupDescription
			else
				makeupDescription:Destroy()
			end
		end

		if v3 then
			v3.Order = order
		end
	end
end

local HumanoidDescriptionAssets = {}
HumanoidDescriptionAssets.addChildAsset = addChildAsset

function HumanoidDescriptionAssets.clearAssetTypes(instance, items)
	local set = {}

	for _, item in items do
		local v2 = assetTypeToAccessoryType[item]

		if v2 then
			set[v2] = true
		elseif isChildAssetType(item) then -- inferred equivalent call
			for _, child in instance:GetChildren() do
				if getChildAssetIdOfType(child, item) then
					child:Destroy()
				end
			end
		else
			setPropertyAsset(instance, item, 0)
		end
	end

	local v2 = {}

	for _, v3 in getAccessories(instance) do -- inferred equivalent call
		if not set[v3.AccessoryType] then
			table.insert(v2, v3)
		end
	end

	instance:SetAccessories(v2, true)
end

function HumanoidDescriptionAssets.clearEmoteSlot(p, p2: number): boolean
	local equippedEmotes = getEquippedEmotes(p)

	if equippedEmotes[p2] == nil then
		return false
	end

	equippedEmotes[p2] = nil
	setEquippedEmotesBySlot(p, equippedEmotes)
	return true
end

HumanoidDescriptionAssets.createAccessoryInfo = createAccessoryInfo

function HumanoidDescriptionAssets.equipAsset(instance, p: number, p2)
	if isChildAssetType(p2) then -- inferred equivalent call
		local children = {}

		for _, child in instance:GetChildren() do
			local childAssetIdOfType = getChildAssetIdOfType(child, p2)

			if childAssetIdOfType == p then
				return false
			end

			if childAssetIdOfType then
				table.insert(children, child)
			end
		end

		for _, v2 in children do
			v2:Destroy()
		end

		if assetTypeToMakeupType[p2] then
			keepOneMakeupPerOtherType(instance, p2)
		end

		return addChildAsset(instance, p2, p)
	else
		local accessoryInfo = createAccessoryInfo(p, p2) -- inferred equivalent call

		if accessoryInfo == nil then
			return getPropertyAsset(instance, p2) ~= p and setPropertyAsset(instance, p2, p)
		else
			local accessories = getAccessories(instance) -- inferred equivalent call
			local v2 = accessoryInfo.AccessoryType == Enum.AccessoryType.Hat
			local count = 0

			for _, accessory in accessories do
				if accessory.AssetId == p then
					return false
				end

				if accessory.AccessoryType == Enum.AccessoryType.Hat then
					count += 1
				end
			end

			local v3 = not v2 and 0 or math.max(count - 3 + 1, 0)
			local v4 = {}

			for _, accessory in accessories do
				if accessory.AccessoryType == accessoryInfo.AccessoryType then
					if not v2 then
						continue
					end

					if v3 > 0 then
						v3 -= 1
						continue
					end
				end

				table.insert(v4, accessory)
			end

			table.insert(v4, accessoryInfo)
			instance:SetAccessories(v4, true)
			return true
		end
	end
end

HumanoidDescriptionAssets.getAccessories = getAccessories

function HumanoidDescriptionAssets.getEquippedAssetIds(instance)
	local equippedAssetIds = {}

	for _, v2 in getAccessories(instance) do -- inferred equivalent call
		table.insert(equippedAssetIds, v2.AssetId)
	end

	for _, v2 in v do
		local propertyAsset = getPropertyAsset(instance, v2)

		if propertyAsset and propertyAsset ~= 0 then
			table.insert(equippedAssetIds, propertyAsset)
		end
	end

	for _, child in instance:GetChildren() do
		if child:IsA("MakeupDescription") then
			table.insert(equippedAssetIds, child.AssetId)
		elseif child:IsA("AvatarEffectDescription") then
			table.insert(equippedAssetIds, child.AssetId)
		end
	end

	return equippedAssetIds
end

HumanoidDescriptionAssets.getEquippedEmotes = getEquippedEmotes

function HumanoidDescriptionAssets.getHeadPartDescription(instance)
	for _, bodyPartDescription in instance:GetChildren() do
		if bodyPartDescription:IsA("BodyPartDescription") and bodyPartDescription.BodyPart == Enum.BodyPart.Head then
			return bodyPartDescription
		end
	end

	return nil
end

HumanoidDescriptionAssets.getPropertyAsset = getPropertyAsset

function HumanoidDescriptionAssets.getSpawnEffect(instance)
	for _, avatarEffectDescription in instance:GetChildren() do
		if
			avatarEffectDescription:IsA("AvatarEffectDescription")
			and avatarEffectDescription.EffectType == Enum.AvatarEffectType.Spawn
		then
			return avatarEffectDescription
		end
	end

	return nil
end

function HumanoidDescriptionAssets.setEmoteSlot(p, p2: number, p3: number): boolean
	local equippedEmotes = getEquippedEmotes(p)

	if equippedEmotes[p2] == p3 then
		return false
	end

	equippedEmotes[p2] = p3
	setEquippedEmotesBySlot(p, equippedEmotes)
	return true
end

HumanoidDescriptionAssets.setEquippedEmotes = setEquippedEmotes
HumanoidDescriptionAssets.setPropertyAsset = setPropertyAsset

function HumanoidDescriptionAssets.unequipAsset(instance, p: number, p2)
	if isChildAssetType(p2) then -- inferred equivalent call
		for _, child in instance:GetChildren() do
			if getChildAssetIdOfType(child, p2) == p then
				child:Destroy()
				return true
			end
		end

		return false
	elseif assetTypeToAccessoryType[p2] == nil then
		return getPropertyAsset(instance, p2) == p and setPropertyAsset(instance, p2, 0)
	else
		local accessories = getAccessories(instance) -- inferred equivalent call
		local accessories2 = {}

		for _, accessory in accessories do
			if accessory.AssetId ~= p then
				table.insert(accessories2, accessory)
			end
		end

		if #accessories2 == #accessories then
			return false
		end

		instance:SetAccessories(accessories2, true)
		return true
	end
end

function HumanoidDescriptionAssets.unequipAssetIds(instance, p)
	local accessories = getAccessories(instance) -- inferred equivalent call
	local accessories2 = {}
	local v2 = false

	for _, accessory in accessories do
		if not p[accessory.AssetId] then
			table.insert(accessories2, accessory)
		end
	end

	if #accessories2 ~= #accessories then
		instance:SetAccessories(accessories2, true)
		v2 = true
	end

	for _, v3 in v do
		local propertyAsset = getPropertyAsset(instance, v3)
		v2 = propertyAsset and propertyAsset ~= 0 and p[propertyAsset] and setPropertyAsset(instance, v3, 0) or v2
	end

	for _, child in instance:GetChildren() do
		if not ((child:IsA("MakeupDescription") or child:IsA("AvatarEffectDescription")) and p[child.AssetId]) then
			continue
		end

		child:Destroy()
		v2 = true
	end

	return v2
end

return HumanoidDescriptionAssets
