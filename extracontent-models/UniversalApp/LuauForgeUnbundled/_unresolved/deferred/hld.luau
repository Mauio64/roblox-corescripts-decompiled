local AssetService = game:GetService("AssetService")
local InsertService = game:GetService("InsertService")
local Players = game:GetService("Players")

local module = require("@luauforge/deferred/hbv")
require("@luauforge/bundled/dWI")

local module2 = require("@luauforge/deferred/hle")

local v5 = { "idle", "walk", "run", "jump", "fall", "climb", "swim" }

local v6 = {
	loadAsset = function(p2)
		return InsertService:LoadAsset(p2)
	end
}

local v7 = v6
local v8 = nil
local v9 = module2(32)

local v10 = {}

function v10.setDependenciesForTesting(p2)
	v7 = p2 or v6
	v9 = module2(32)
end

function v10.toNumericId(p2)
	local numericId = tonumber(p2)

	if numericId == nil then
		error(`not a numeric id: {p2}`)
	end

	return numericId
end

local color = BrickColor.new("Medium stone grey").Color
v10.DEFAULT_BODY_COLOR = color

local function anchorRoot(instance)
	local humanoidRootPart = instance:FindFirstChild("HumanoidRootPart")

	if humanoidRootPart and humanoidRootPart:IsA("BasePart") then
		humanoidRootPart.Anchored = true
	end
end

function v10.createRig(p2)
	local humanoidModelFromDescriptionAsync = Players:CreateHumanoidModelFromDescriptionAsync(
		p2,
		Enum.HumanoidRigType.R15
	)
	local humanoidRootPart = humanoidModelFromDescriptionAsync:FindFirstChild("HumanoidRootPart")

	if humanoidRootPart and humanoidRootPart:IsA("BasePart") then
		humanoidRootPart.Anchored = true
	end

	return humanoidModelFromDescriptionAsync
end

function v10.createDefaultRig()
	if v8 == nil then
		local humanoidDescription = Instance.new("HumanoidDescription")
		humanoidDescription.HeadColor = color
		humanoidDescription.TorsoColor = color
		humanoidDescription.LeftArmColor = color
		humanoidDescription.RightArmColor = color
		humanoidDescription.LeftLegColor = color
		humanoidDescription.RightLegColor = color
		v8 = v10.createRig(humanoidDescription)
	end

	return v8:Clone()
end

function v10.loadAccessoryModel(p2)
	local accessoryModel = v7.loadAsset(v10.toNumericId(p2))
	local accessory = accessoryModel:FindFirstChildOfClass("Accessory")
	assert(accessory, `asset {p2} has no Accessory`)

	for i, part in accessory:GetDescendants() do
		if part:IsA("BasePart") then
			part.Anchored = true
		end
	end

	local inverse = accessory.AttachmentPoint:Inverse()
	accessoryModel:PivotTo(inverse - inverse.Position)
	return accessoryModel
end

function v10.getBundleContents(p2)
	local ids = {}
	local id = nil

	for k, item in AssetService:GetBundleDetailsAsync(v10.toNumericId(p2)).Items do
		if item.Type == "UserOutfit" and id == nil then
			id = tostring(item.Id)
		elseif item.Type == "Asset" then
			table.insert(ids, (tostring(item.Id)))
		end
	end

	return { outfitId = id, assetIds = ids }
end

function v10.getOutfitDescription(p2)
	return Players:GetHumanoidDescriptionFromOutfitIdAsync(v10.toNumericId(p2))
end

function v10.getLookDescription(p2)
	local hydratedLookToLookDetails = module.hydratedLookToLookDetails(p2)
	hydratedLookToLookDetails.lookType = p2.lookType
	return module.createHumanoidDescriptionFromLook(hydratedLookToLookDetails), p2.lookType
end

function v10.loadAnimations(list)
	local joined = table.concat(list, ",")
	local v11 = v9.get(joined)

	if v11 then
		return v11
	end

	local v12 = {}
	local v13 = {}

	for k, item in list do
		local v14 = tonumber(item)

		if v14 == nil then
			continue
		end

		local asset = v7.loadAsset(v14)
		local r15Anim = asset:FindFirstChild("R15Anim")

		if r15Anim then
			for i, child in r15Anim:GetChildren() do
				local animation = child:FindFirstChildOfClass("Animation")

				if animation then
					v12[child.Name] = { animation = animation, assetId = item }
				end
			end
		else
			for i, animation in asset:GetChildren() do
				if animation:IsA("Animation") then
					table.insert(v13, { animation = animation, assetId = item })
				end
			end
		end
	end

	local result = {}

	for k, v14 in v5 do
		local v15 = v12[v14]

		if v15 then
			table.insert(result, {
				animation = v15.animation,
				assetId = v15.assetId,
				isLooped = true
			})
		end
	end

	for k, v14 in v13 do
		table.insert(result, {
			animation = v14.animation,
			assetId = v14.assetId,
			isLooped = false
		})
	end

	v9.set(joined, result)
	return result
end

return v10
