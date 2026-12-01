local InExperienceSideSheetStore = script:FindFirstAncestor("InExperienceSideSheetStore")
local parent = InExperienceSideSheetStore.Parent

require(parent.Signals)

local GetSideSheetStore = require(InExperienceSideSheetStore.Stores.GetSideSheetStore)
require(InExperienceSideSheetStore.Types)

return function(p: string, p2)
	local sideSheetStore = GetSideSheetStore(false)

	if sideSheetStore.getWindowShownBesideSideSheet(p2) ~= p then
		return nil
	end

	local claimedWindowArea = sideSheetStore.getClaimedWindowArea(p2)

	if claimedWindowArea == nil or claimedWindowArea.integrationId ~= p then
		return nil
	end

	return claimedWindowArea.area
end
