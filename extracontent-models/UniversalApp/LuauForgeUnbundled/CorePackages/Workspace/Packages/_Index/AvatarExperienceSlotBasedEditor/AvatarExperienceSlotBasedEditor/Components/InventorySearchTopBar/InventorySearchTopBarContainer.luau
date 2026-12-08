local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSlotBasedEditor/React")

local InventorySearchTopBarView = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSlotBasedEditor/AvatarExperienceSlotBasedEditor/Components/InventorySearchTopBar/InventorySearchTopBarView")
local useInventorySearchTopBarViewModel = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSlotBasedEditor/AvatarExperienceSlotBasedEditor/Components/InventorySearchTopBar/useInventorySearchTopBarViewModel")

local function InventorySearchTopBarContainer()
	local v5 = useInventorySearchTopBarViewModel()
	return React.createElement(InventorySearchTopBarView, v5)
end

return InventorySearchTopBarContainer
