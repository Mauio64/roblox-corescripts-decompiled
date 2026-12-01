local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local parent = InExperienceSideSheet.Parent

local Display = require(parent.Display)

local Constants = require(InExperienceSideSheet.Common.Constants)
local Flags = require(InExperienceSideSheet.Flags)
local FFlagKeepSideSheetOpenBesideMenu = Flags.FFlagKeepSideSheetOpenBesideMenu

return function(p: number, p2: number, p3: number)
	local v = Constants.MenuScreenMargin * 2

	if FFlagKeepSideSheetOpenBesideMenu then
		local deviceSafePadding = Display.GetDisplayStore(false).getDeviceSafePadding(false)
		v = math.max(0, Constants.MenuScreenMargin - deviceSafePadding.left) + math.max(
			0,
			Constants.MenuScreenMargin - deviceSafePadding.right
		)
	end

	return p - p2 - v - p3
end
