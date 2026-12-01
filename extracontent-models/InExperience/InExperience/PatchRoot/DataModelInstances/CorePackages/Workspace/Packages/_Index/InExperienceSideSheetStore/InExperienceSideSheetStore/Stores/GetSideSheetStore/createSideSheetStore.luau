local InExperienceSideSheetStore = script:FindFirstAncestor("InExperienceSideSheetStore")
local parent = InExperienceSideSheetStore.Parent

local Signals = require(parent.Signals)
local FFlagKeepSideSheetOpenBesideMenu = require(parent.SharedFlags.FFlagKeepSideSheetOpenBesideMenu)

require(InExperienceSideSheetStore.Types)

local function isSameClaimedWindowArea(p, p2): boolean
	if p == nil or p2 == nil then
		return p == p2
	end

	return p.integrationId == p2.integrationId and p.area.position == p2.area.position and p.area.size == p2.area.size
end

local function createSideSheetStore()
	local signal, v = Signals.createSignal(nil)

	local signal2, setClaimedWindowArea = Signals.createSignal(nil, isSameClaimedWindowArea)

	return {
		getWindowShownBesideSideSheet = signal,
		setWindowShownBesideSideSheet = function(p)
			if FFlagKeepSideSheetOpenBesideMenu then
				v(p)
			end
		end,
		getClaimedWindowArea = signal2,
		setClaimedWindowArea = setClaimedWindowArea
	}
end

return createSideSheetStore
