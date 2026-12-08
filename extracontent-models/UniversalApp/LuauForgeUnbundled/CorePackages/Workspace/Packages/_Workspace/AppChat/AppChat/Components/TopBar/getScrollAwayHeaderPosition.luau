local AppNavBar = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppNavBar")
require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")
local visibilityControl = AppNavBar.VisibilityControl

local fFlagAppIaScrollAway = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SharedFlags").FFlagAppIaScrollAway

local function getScrollAwayHeaderPosition(p2, p3)
	if fFlagAppIaScrollAway and not p3 and AppNavBar.getScrollAwayEnabled() then
		return visibilityControl.getHeaderBinding():map(function(p4)
			local v5 = (p4 - 1) * (p2 + 36)
			return UDim2.new(0, 0, 0, v5)
		end)
	end

	return nil
end

return getScrollAwayHeaderPosition
