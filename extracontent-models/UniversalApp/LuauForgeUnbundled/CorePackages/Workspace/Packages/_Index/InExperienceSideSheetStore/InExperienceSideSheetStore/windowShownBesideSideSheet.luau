require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceSideSheetStore/Signals")

local GetSideSheetStore = require("@game/CorePackages/Workspace/Packages/_Index/InExperienceSideSheetStore/InExperienceSideSheetStore/Stores/GetSideSheetStore")

return {
	getWindowShownBesideSideSheet = function(p2)
		return GetSideSheetStore(false).getWindowShownBesideSideSheet(p2)
	end,
	setWindowShownBesideSideSheet = function(p2)
		GetSideSheetStore(false).setWindowShownBesideSideSheet(p2)
	end
}
