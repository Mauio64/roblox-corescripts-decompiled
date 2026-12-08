local createFakeSignal = require(script.Parent.createFakeSignal)

local v = {
	MeshPart = { "MeshPart", "BasePart", "Instance" },
	Part = { "Part", "BasePart", "Instance" }
}

local FakeInstance = {}
FakeInstance.__index = FakeInstance

function FakeInstance.new(className, p)
	return (setmetatable({
		ClassName = className,
		Name = p or className,
		Parent = nil,
		_children = {},
		_isDataModelRoot = false,
		DescendantAdded = createFakeSignal(),
		DescendantRemoving = createFakeSignal(),
		AncestryChanged = createFakeSignal(),
		Destroyed = false
	}, FakeInstance))
end

function FakeInstance.newDataModelRoot()
	local Workspace = FakeInstance.new("Workspace")
	Workspace._isDataModelRoot = true
	return Workspace
end

function FakeInstance:IsA(p): boolean
	if self.ClassName == p then
		return true
	end

	local v2 = v[self.ClassName]

	if v2 then
		return table.find(v2, p) ~= nil
	end

	return p == "Instance"
end

function FakeInstance.IsDescendantOf(p, p2): boolean
	local parent = p.Parent

	while parent do
		if parent == p2 then
			return true
		end

		if p2 == game and parent._isDataModelRoot then
			return true
		end

		parent = parent.Parent
	end

	return false
end

function FakeInstance:GetChildren()
	return table.clone(self._children)
end

function FakeInstance:GetDescendants()
	local descendants = {}

	for _, folder in self._children do
		table.insert(descendants, folder)

		for _, descendant in folder:GetDescendants() do
			table.insert(descendants, descendant)
		end
	end

	return descendants
end

function FakeInstance:FindFirstChildOfClass(p)
	for _, v2 in self._children do
		if v2.ClassName == p then
			return v2
		end
	end

	return nil
end

function FakeInstance:FindFirstChildWhichIsA(className, p)
	local v2

	if p then
		v2 = self:GetDescendants()
	else
		v2 = self._children
	end

	for _, v3 in v2 do
		if v3:IsA(className) then
			return v3
		end
	end

	return nil
end

local function forEachAncestor(parent, fn) -- 2 equivalent calls inferred from this helper
	while parent do
		fn(parent)
		parent = parent.Parent
	end
end

local function fireAncestryChanged(folder, parent)
	folder.AncestryChanged:Fire(folder, parent)

	for _, descendant in folder:GetDescendants() do
		descendant.AncestryChanged:Fire(folder, parent)
	end
end

function FakeInstance:setParent(parent)
	local parent2 = self.Parent

	if parent2 == parent then
		return
	end

	local v2 = descendants

	local function fn(instance)
		for _, v3 in v2 do
			instance.DescendantRemoving:Fire(v3)
		end
	end

	if parent2 then
		local descendants = { self }

		for _, descendant in self:GetDescendants() do
			table.insert(descendants, descendant)
		end

		forEachAncestor(parent2, fn) -- inferred equivalent call
		local index = table.find(parent2._children, self)

		if index then
			table.remove(parent2._children, index)
		end
	end

	self.Parent = parent
	local v3 = descendants

	local function fn2(instance)
		for _, v4 in v3 do
			instance.DescendantAdded:Fire(v4)
		end
	end

	if parent then
		table.insert(parent._children, self)
		local descendants = { self }

		for _, descendant in self:GetDescendants() do
			table.insert(descendants, descendant)
		end

		forEachAncestor(parent, fn2) -- inferred equivalent call
	end

	fireAncestryChanged(self, parent)
end

function FakeInstance:Destroy()
	self.Destroyed = true
	self:setParent(nil)
end

return FakeInstance
