local GetDrawerVisibleStore = require("@game/CorePackages/Workspace/Packages/_Index/InExperienceSideSheetStore/Drawer/GetDrawerVisibleStore")
local FFlagKeepSideSheetOpenBesideMenu = require("@game/CorePackages/Workspace/Packages/_Index/InExperienceSideSheetStore/SharedFlags/FFlagKeepSideSheetOpenBesideMenu")

local GetSideSheetStore = require("@game/CorePackages/Workspace/Packages/_Index/InExperienceSideSheetStore/InExperienceSideSheetStore/Stores/GetSideSheetStore")
local SidesheetAnalytics = require("@game/CorePackages/Workspace/Packages/_Index/InExperienceSideSheetStore/InExperienceSideSheetStore/Analytics/SidesheetAnalytics")

return function(p2, p3): boolean
	if not FFlagKeepSideSheetOpenBesideMenu then
		return false
	end

	local v5 = GetSideSheetStore(false)

	if v5.getWindowShownBesideSideSheet(false) ~= p2 then
		return false
	end

	v5.setWindowShownBesideSideSheet(nil)

	local v6 = GetDrawerVisibleStore(false)

	if not v6.getDrawerVisible(false) then
		return true
	end

	v6.setDrawerVisible(false)
	SidesheetAnalytics.logSidesheetClosed(p3)
	return true
end
