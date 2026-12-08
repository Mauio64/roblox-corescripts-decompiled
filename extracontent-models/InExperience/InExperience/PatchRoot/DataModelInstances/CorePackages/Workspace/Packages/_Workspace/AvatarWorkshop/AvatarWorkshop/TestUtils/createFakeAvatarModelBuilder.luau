local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")

require(AvatarWorkshop.Components.AvatarPreview.AvatarModelBuilder)

local function createFakeAvatarModelBuilder()
	local fakeAvatarModelBuilder = nil

	local function syncWrapLayer(parent, object)
		local fakeLayeredClothing = parent:FindFirstChild("FakeLayeredClothing")

		if fakeLayeredClothing then
			fakeLayeredClothing:Destroy()
		end

		if #object:GetAccessories(false) > 0 and fakeAvatarModelBuilder.wrapsLayeredAccessories then
			local fakeLayeredClothing2 = Instance.new("MeshPart")
			fakeLayeredClothing2.Name = "FakeLayeredClothing"
			local wrapLayer = Instance.new("WrapLayer")
			wrapLayer.Parent = fakeLayeredClothing2
			fakeLayeredClothing2.Parent = parent
		end
	end

	fakeAvatarModelBuilder = {
		createdModels = {},
		createdDescriptions = {},
		appliedDescriptions = {},
		wrapsLayeredAccessories = true,
		applyDefaultClothing = function(p)
			return p
		end,
		createModel = function(p, p2)
			local model = Instance.new("Model")
			model.Name = p2.Name

			local humanoidRootPart = Instance.new("Part")
			humanoidRootPart.Name = "HumanoidRootPart"
			humanoidRootPart.Size = Vector3.new(2, 2, 1)
			humanoidRootPart.Parent = model

			local humanoid = Instance.new("Humanoid")
			humanoid.Parent = model
			syncWrapLayer(model, p)

			table.insert(fakeAvatarModelBuilder.createdModels, model)
			table.insert(fakeAvatarModelBuilder.createdDescriptions, p)
			return model
		end,
		applyDescription = function(p, p2)
			table.insert(fakeAvatarModelBuilder.appliedDescriptions, p2)
			local parent = p.Parent

			if parent and parent:IsA("Model") then
				syncWrapLayer(parent, p2)
			end
		end
	}

	return fakeAvatarModelBuilder
end

return createFakeAvatarModelBuilder
