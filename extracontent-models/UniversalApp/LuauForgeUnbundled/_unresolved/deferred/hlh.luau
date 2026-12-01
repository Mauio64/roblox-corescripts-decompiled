local buildHumanoidDescription = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon").Utils.buildHumanoidDescription
require("@luauforge/bundled/dWI")

local module = require("@luauforge/deferred/hld")
local module2 = require("@luauforge/deferred/hle")
require("@luauforge/deferred/hkQ")
local module3 = require("@luauforge/deferred/hlg")

local DEFAULT_BODY_COLOR = module.DEFAULT_BODY_COLOR

local v5 = {
	createDefaultRig = module.createDefaultRig,
	createRig = module.createRig,
	loadAnimations = module.loadAnimations,
	loadAccessoryModel = module.loadAccessoryModel,
	getBundleContents = module.getBundleContents,
	getOutfitDescription = module.getOutfitDescription,
	getLookDescription = module.getLookDescription,
	getAppliedDescription = function(instance)
		local humanoid = instance:FindFirstChildOfClass("Humanoid")

		if humanoid then
			return (humanoid:GetAppliedDescription())
		end

		return nil
	end
}

local v6 = {}

local function applyBodyColors(p2, p3, p4)
	local v7 = if p3 then p4.getAppliedDescription(p3) else nil

	if v7 then
		p2.HeadColor = v7.HeadColor
		p2.TorsoColor = v7.TorsoColor
		p2.LeftArmColor = v7.LeftArmColor
		p2.RightArmColor = v7.RightArmColor
		p2.LeftLegColor = v7.LeftLegColor
		p2.RightLegColor = v7.RightLegColor
	else
		p2.HeadColor = DEFAULT_BODY_COLOR
		p2.TorsoColor = DEFAULT_BODY_COLOR
		p2.LeftArmColor = DEFAULT_BODY_COLOR
		p2.RightArmColor = DEFAULT_BODY_COLOR
		p2.LeftLegColor = DEFAULT_BODY_COLOR
		p2.RightLegColor = DEFAULT_BODY_COLOR
	end
end

function v6.keepHeadOnly(instance)
	local head = instance:FindFirstChild("Head")

	for i, child in instance:GetChildren() do
		if child == head or child:IsA("Humanoid") then
			continue
		end

		if child:IsA("Accessory") then
			local handle = child:FindFirstChild("Handle")

			local jointInstance = if handle then handle:FindFirstChildWhichIsA("JointInstance") else nil

			if jointInstance and head and (jointInstance.Part0 == head or jointInstance.Part1 == head) then
				continue
			end
		end

		if child:IsA("BasePart") or child:IsA("Accessory") then
			child:Destroy()
		end
	end

	if head and head:IsA("BasePart") then
		head.Anchored = true
	end
end

function v6.arrangeSideBySide(list)
	table.sort(list, function(a, b)
		local v7 = a:FindFirstChild("LeftFootAttachment", true) ~= nil
		local v8 = b:FindFirstChild("LeftFootAttachment", true) ~= nil
		return v7 and not v8
	end)

	local v7 = {}
	local total = 0

	for k, item in list do
		local boundingBox, v8 = item:GetBoundingBox()
		v7[k] = v8.X
		total += v8.X
	end

	local v8 = total + math.max(#list - 1, 0) * 0.1

	local model = Instance.new("Model")
	local v9 = -v8 / 2

	for k, item in list do
		local boundingBox = item:GetBoundingBox()
		local v10 = v9 + v7[k] / 2
		item:PivotTo(CFrame.new(v10 - boundingBox.Position.X, 0, 0) * item:GetPivot())
		item.Parent = model
		v9 += v7[k] + 0.1
	end

	return model
end

local function describeAsset(assetId, assetTypeId)
	return buildHumanoidDescription({
		currentAssets = {
			[assetTypeId] = { [assetId] = {} }
		}
	})
end

local function reportDescriptionFetched(p2)
	if p2.onDescriptionFetched then
		p2.onDescriptionFetched()
	end
end

function v6.build(data, p2, p3)
	local v7 = p3 or v5
	local kind = data.kind

	if data.kind == "Emote" or data.kind == "AnimationPack" then
		return {
			model = v7.createDefaultRig(),
			motion = data.kind == "AnimationPack" and "Requested" or "Sequence",
			animations = v7.loadAnimations(data.assetIds)
		}
	end

	if data.kind == "Accessory" then
		return {
			model = v7.loadAccessoryModel(data.assetId),
			motion = "Rotate"
		}
	end

	if data.kind == "Accessories" then
		local assetIds = data.assetIds or v7.getBundleContents(data.bundleId).assetIds

		if #assetIds == 0 then
			error(`bundle {data.bundleId} has no assets`)
		end

		local v8 = {}

		for k, assetId in assetIds do
			table.insert(v8, v7.loadAccessoryModel(assetId))
		end

		return { model = v6.arrangeSideBySide(v8), motion = "Rotate" }
	elseif data.kind == "Wearable" or data.kind == "BodyPart" then
		local v8 = describeAsset(data.assetId, data.assetTypeId)
		local currentCharacter = if data.kind ~= "Wearable" then p2.currentCharacter else nil
		local v9 = if currentCharacter then v7.getAppliedDescription(currentCharacter) else nil

		if v9 then
			v8.HeadColor = v9.HeadColor
			v8.TorsoColor = v9.TorsoColor
			v8.LeftArmColor = v9.LeftArmColor
			v8.RightArmColor = v9.RightArmColor
			v8.LeftLegColor = v9.LeftLegColor
			v8.RightLegColor = v9.RightLegColor
		else
			v8.HeadColor = DEFAULT_BODY_COLOR
			v8.TorsoColor = DEFAULT_BODY_COLOR
			v8.LeftArmColor = DEFAULT_BODY_COLOR
			v8.RightArmColor = DEFAULT_BODY_COLOR
			v8.LeftLegColor = DEFAULT_BODY_COLOR
			v8.RightLegColor = DEFAULT_BODY_COLOR
		end

		return { model = v7.createRig(v8), motion = "Rotate" }
	elseif data.kind == "Bundle" then
		local outfitId = data.outfitId or v7.getBundleContents(data.bundleId).outfitId

		if outfitId == nil then
			error(`bundle {data.bundleId} has no outfit`)
		end

		local outfitDescription = v7.getOutfitDescription(outfitId)

		if p2.onDescriptionFetched then
			p2.onDescriptionFetched()
		end

		local rig = v7.createRig(outfitDescription)

		if data.headOnly then
			v6.keepHeadOnly(rig)
		end

		return { model = rig, motion = "Rotate" }
	else
		if data.kind ~= "Look" then
			error(`no autoplay content for preview kind {kind}`)
			return
		end

		local lookDescription = v7.getLookDescription(data.lookData)

		if p2.onDescriptionFetched then
			p2.onDescriptionFetched()
		end

		return { model = v7.createRig(lookDescription), motion = "Rotate" }
	end
end

function v6.createCachedBuild(p2, callback)
	local v7 = module2(p2, function(instance)
		instance:Destroy()
	end)
	return function(p3, p4)
		local v8 = p3.kind ~= "BodyPart"
		local v9 = module3(p3)
		local v10 = if v8 then v7.get(v9) else nil

		if v10 then
			return { model = v10:Clone(), motion = "Rotate" }
		end

		local v11 = callback(p3, p4)

		if v8 and v11.motion == "Rotate" then
			v7.set(v9, v11.model:Clone())
		end

		return v11
	end
end

return v6
