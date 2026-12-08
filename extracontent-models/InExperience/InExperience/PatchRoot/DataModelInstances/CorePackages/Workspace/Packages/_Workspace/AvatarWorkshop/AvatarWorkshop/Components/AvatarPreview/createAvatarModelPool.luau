local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local AvatarViewport = require(parent.AvatarViewport)

local AvatarModelBuilder = require(script.Parent.AvatarModelBuilder)
require(AvatarWorkshop.Stores.AvatarStateTypes)
local AvatarPreviewUtils = require(script.Parent.AvatarPreviewUtils)
local runAndWaitForClusterComposition = require(script.Parent.runAndWaitForClusterComposition)

local function finishModelSetup(model) -- 2 equivalent calls inferred from this helper
	local humanoid = AvatarViewport.ModelSources.finishModelSetup(model).humanoid

	if humanoid then
		humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
	end
end

local function createAvatarModelPool(p)
	local v = p or AvatarModelBuilder
	local models = {}
	local v2 = {}
	local flag = false

	local function acquireModel(p2, p3)
		local v3 = models[p3]

		if v3 then
			return v3, true
		end

		local model = v.createModel(p2, p3)

		if flag then
			model:Destroy()
			return nil, false
		end

		local v4 = models[p3]

		if v4 then
			model:Destroy()
			return v4, true
		end

		finishModelSetup(model) -- inferred equivalent call
		models[p3] = model
		return model, false
	end

	return {
		build = function(data, parent2, callback)
			local humanoidDescription = v.applyDefaultClothing(data.humanoidDescription)

			if flag then
				return nil
			end

			local rigType = data.rigType
			local v3 = models[rigType]
			local v4

			if v3 then
				v4 = true
			else
				local model = v.createModel(humanoidDescription, rigType)

				if flag then
					model:Destroy()
					v3 = nil
					v4 = false
				else
					v3 = models[rigType]

					if v3 then
						model:Destroy()
						v4 = true
					else
						finishModelSetup(model) -- inferred equivalent call
						models[rigType] = model
						v3 = model
						v4 = false
					end
				end
			end

			if not v3 then
				return nil
			end

			local v5 = {}

			for k, v6 in models do
				if not (k ~= rigType and v6.Parent ~= nil) then
					continue
				end

				v6.Parent = nil
				table.insert(v5, v6)
			end

			local v6 = v3.Parent == parent2

			local humanoid = v3:FindFirstChildOfClass("Humanoid")
			local function present() -- 1 equivalent call inferred from this helper
				v3.Parent = parent2

				if v4 and humanoid then
					v.applyDescription(humanoid, humanoidDescription)
				end
			end

			local v7 = {
				humanoidDescription = humanoidDescription,
				rigType = rigType,
				gearId = data.gearId
			}

			local success, result = pcall(function()
				if humanoid and AvatarPreviewUtils.needsClusterComposition(v7, v2[rigType]) then
					if callback then
						callback()
					end

					runAndWaitForClusterComposition(
						humanoid.ClusterCompositionFinished,
						present,
						nil,
						function(): boolean
							return v3:FindFirstChildWhichIsA("WrapLayer", true) ~= nil
						end
					)
				else
					present() -- inferred equivalent call
				end
			end)

			if not success then
				if not (v6 or flag) then
					v3.Parent = nil

					for _, v8 in v5 do
						v8.Parent = parent2
					end
				end

				error(result, 0)
			end

			v2[rigType] = humanoidDescription
			return if not flag then v3 else nil
		end,
		destroy = function()
			flag = true

			for _, v3 in models do
				v3:Destroy()
			end

			table.clear(models)
			table.clear(v2)
		end
	}
end

return createAvatarModelPool
