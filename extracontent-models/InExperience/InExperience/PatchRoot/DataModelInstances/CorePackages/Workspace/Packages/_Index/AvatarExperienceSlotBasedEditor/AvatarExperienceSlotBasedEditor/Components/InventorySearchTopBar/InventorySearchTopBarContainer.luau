local parent = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent
local React = require(parent.React)

local InventorySearchTopBarView = require(script.Parent.InventorySearchTopBarView)
local useInventorySearchTopBarViewModel = require(script.Parent.useInventorySearchTopBarViewModel)

local function InventorySearchTopBarContainer()
	local v = useInventorySearchTopBarViewModel()
	return React.createElement(InventorySearchTopBarView, v)
end

return InventorySearchTopBarContainer
