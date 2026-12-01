local InExperienceSideSheetStore = script:FindFirstAncestor("InExperienceSideSheetStore")
local parent = InExperienceSideSheetStore.Parent

local GetDrawerVisibleStore = require(parent.Drawer.GetDrawerVisibleStore)
local FFlagKeepSideSheetOpenBesideMenu = require(parent.SharedFlags.FFlagKeepSideSheetOpenBesideMenu)

local GetSideSheetStore = require(InExperienceSideSheetStore.Stores.GetSideSheetStore)
local SidesheetAnalytics = require(InExperienceSideSheetStore.Analytics.SidesheetAnalytics)

return function(p: string, p2: string): boolean
	if not FFlagKeepSideSheetOpenBesideMenu then
		return false
	end

	local sideSheetStore = GetSideSheetStore(false)

	if sideSheetStore.getWindowShownBesideSideSheet(false) ~= p then
		return false
	end

	sideSheetStore.setWindowShownBesideSideSheet(nil)

	local drawerVisibleStore = GetDrawerVisibleStore(false)

	if not drawerVisibleStore.getDrawerVisible(false) then
		return true
	end

	drawerVisibleStore.setDrawerVisible(false)
	SidesheetAnalytics.logSidesheetClosed(p2)
	return true
end
