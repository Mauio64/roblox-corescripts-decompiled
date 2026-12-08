local createFakeSignal = require(script.Parent.createFakeSignal)

local v = {
	MeshPart = { "BasePart" },
	Part = { "BasePart" },
	LocalScript = { "BaseScript" }
}

local FakeInstance = {}
FakeInstance.__index = FakeInstance

function FakeInstance.new(className, p)
	return (setmetatable({
		ClassName = className,
		Name = p or className,
		Parent = nil,
		_children = {},
		ChildAdded = createFakeSignal(),
		ChildRemoved = createFakeSignal(),
		DescendantAdded = createFakeSignal(),
		DescendantRemoving = createFakeSignal(),
		Changed = createFakeSignal()
	}, FakeInstance))
end

function FakeInstance:IsA(p): boolean
	if self.ClassName == p or p == "Instance" then
		return true
	end

	local v2 = v[self.ClassName]
	return v2 ~= nil and table.find(v2, p) ~= nil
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

function FakeInstance:FindFirstChild(p)
	for _, v2 in self._children do
		if v2.Name == p then
			return v2
		end
	end

	return nil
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

local function subtree(folder) -- 2 equivalent calls inferred from this helper
	local descendants = { folder }

	for _, descendant in folder:GetDescendants() do
		table.insert(descendants, descendant)
	end

	return descendants
end

local function forEachAncestor(parent, fn) -- 2 equivalent calls inferred from this helper
	while parent do
		fn(parent)
		parent = parent.Parent
	end
end

function FakeInstance:setParent(parent)
	local parent2 = self.Parent

	if parent2 == parent then
		return
	end

	local function fn(instance)
		for _, v2 in UNNAMED_3298534883604 do
			instance.DescendantRemoving:Fire(v2)
		end
	end

	if parent2 then
		subtree(self) -- inferred equivalent call
		forEachAncestor(parent2, fn) -- inferred equivalent call
		table.remove(parent2._children, table.find(parent2._children, self))
		self.Parent = nil
		parent2.ChildRemoved:Fire(self)
	end

	self.Parent = parent

	local function fn2(instance)
		for _, v2 in UNNAMED_3298534883662 do
			instance.DescendantAdded:Fire(v2)
		end
	end

	if parent then
		table.insert(parent._children, self)
		parent.ChildAdded:Fire(self)
		subtree(self) -- inferred equivalent call
		forEachAncestor(parent, fn2) -- inferred equivalent call
	end
end

function FakeInstance:setProperty(p, p2)
	self[p] = p2
	self.Changed:Fire(p)
end

function FakeInstance:Destroy()
	self.Destroyed = true
	self:setParent(nil)
end

return FakeInstance
