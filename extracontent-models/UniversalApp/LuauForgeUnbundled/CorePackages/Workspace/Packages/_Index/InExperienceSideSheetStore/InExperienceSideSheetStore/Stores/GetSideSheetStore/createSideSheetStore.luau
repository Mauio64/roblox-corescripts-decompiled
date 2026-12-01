local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/InExperienceSideSheetStore/Signals")
local FFlagKeepSideSheetOpenBesideMenu = require("@game/CorePackages/Workspace/Packages/_Index/InExperienceSideSheetStore/SharedFlags/FFlagKeepSideSheetOpenBesideMenu")

require("@game/CorePackages/Workspace/Packages/_Index/InExperienceSideSheetStore/InExperienceSideSheetStore/Types")

local function isSameClaimedWindowArea(p2, p3): boolean
	if p2 == nil or p3 == nil then
		return p2 == p3
	end

	return p2.integrationId == p3.integrationId
		and p2.area.position == p3.area.position
		and p2.area.size == p3.area.size
end

local function createSideSheetStore()
	local signal, v5 = Signals.createSignal(nil)

	local signal2, v6 = Signals.createSignal(nil, isSameClaimedWindowArea)

	return {
		getWindowShownBesideSideSheet = signal,
		setWindowShownBesideSideSheet = function(p2)
			if FFlagKeepSideSheetOpenBesideMenu then
				v5(p2)
			end
		end,
		getClaimedWindowArea = signal2,
		setClaimedWindowArea = v6
	}
end

return createSideSheetStore
