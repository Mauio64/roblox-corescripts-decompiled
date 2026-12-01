local InExperienceSideSheetStore = script:FindFirstAncestor("InExperienceSideSheetStore")
local parent = InExperienceSideSheetStore.Parent

require(parent.Signals)

local GetSideSheetStore = require(InExperienceSideSheetStore.Stores.GetSideSheetStore)
local WindowShownBesideSideSheet = {}

function WindowShownBesideSideSheet.getWindowShownBesideSideSheet(p)
	return GetSideSheetStore(false).getWindowShownBesideSideSheet(p)
end

function WindowShownBesideSideSheet.setWindowShownBesideSideSheet(p: string?)
	GetSideSheetStore(false).setWindowShownBesideSideSheet(p)
end

return WindowShownBesideSideSheet
