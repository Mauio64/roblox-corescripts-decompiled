local parent = script:FindFirstAncestor("InExperienceSideSheetStore").Parent

require(parent.Signals)
local GetDrawerVisibleStore = require(parent.Drawer.GetDrawerVisibleStore)

return function(p)
	return GetDrawerVisibleStore(p).getDrawerVisible(p)
end
