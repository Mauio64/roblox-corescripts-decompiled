local Display = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Display")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Signals")

local function getIsBottomSheet(p2)
	local displayStore = Display.GetDisplayStore(p2)
	local viewportSize = displayStore.getViewportSize(p2)
	local isBottomSheet

	if displayStore.getDisplaySize(p2) == Enum.DisplaySize.Small then
		isBottomSheet = viewportSize.X <= viewportSize.Y
	else
		isBottomSheet = false
	end

	return isBottomSheet
end

return getIsBottomSheet
