require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceSideSheetStore/Signals")

local GetSideSheetStore = require("@game/CorePackages/Workspace/Packages/_Index/InExperienceSideSheetStore/InExperienceSideSheetStore/Stores/GetSideSheetStore")
require("@game/CorePackages/Workspace/Packages/_Index/InExperienceSideSheetStore/InExperienceSideSheetStore/Types")

return function(p2, p3)
	local v5 = GetSideSheetStore(false)

	if v5.getWindowShownBesideSideSheet(p3) ~= p2 then
		return nil
	end

	local claimedWindowArea = v5.getClaimedWindowArea(p3)

	if claimedWindowArea == nil or claimedWindowArea.integrationId ~= p2 then
		return nil
	end

	return claimedWindowArea.area
end
