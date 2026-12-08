local parent = script:FindFirstAncestor("AppChat").Parent

local AppNavBar = require(parent.AppNavBar)
require(parent.React)
local VisibilityControl = AppNavBar.VisibilityControl

local SharedFlags = require(parent.SharedFlags)
local FFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway

local function getScrollAwayHeaderPosition(p: number, flag: boolean?)
	if FFlagAppIaScrollAway and not flag and AppNavBar.getScrollAwayEnabled() then
		return VisibilityControl.getHeaderBinding():map(function(p2: number)
			local v = (p2 - 1) * (p + 36)
			return UDim2.new(0, 0, 0, v)
		end)
	end

	return nil
end

return getScrollAwayHeaderPosition
