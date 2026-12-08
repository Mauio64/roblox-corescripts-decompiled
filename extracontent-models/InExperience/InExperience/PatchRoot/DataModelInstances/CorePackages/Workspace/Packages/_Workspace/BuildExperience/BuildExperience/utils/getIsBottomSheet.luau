local parent = script:FindFirstAncestor("BuildExperience").Parent

local Display = require(parent.Display)
require(parent.Signals)

local function getIsBottomSheet(p)
	local displayStore = Display.GetDisplayStore(p)
	local viewportSize = displayStore.getViewportSize(p)
	local isBottomSheet

	if displayStore.getDisplaySize(p) == Enum.DisplaySize.Small then
		isBottomSheet = viewportSize.X <= viewportSize.Y
	else
		isBottomSheet = false
	end

	return isBottomSheet
end

return getIsBottomSheet
