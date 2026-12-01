local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local parent = InExperienceSideSheet.Parent

local Display = require(parent.Display)
local Signals = require(parent.Signals)
local GetSideSheetStore = require(parent.InExperienceSideSheetStore.GetSideSheetStore)

local getSideSheetDrawerWidth = require(InExperienceSideSheet.Utils.getSideSheetDrawerWidth)
local getSideSheetVisibility = require(InExperienceSideSheet.Utils.getSideSheetVisibility)
local sideSheetBesideMenuPolicy = require(InExperienceSideSheet.Utils.sideSheetBesideMenuPolicy)

return function()
	local sideSheetStore = GetSideSheetStore(false)
	local effect = Signals.createEffect(function(p)
		local windowShownBesideSideSheet = sideSheetStore.getWindowShownBesideSideSheet(p)

		if windowShownBesideSideSheet == nil then
			sideSheetStore.setClaimedWindowArea(nil)
			return
		end

		getSideSheetVisibility(p)
		getSideSheetDrawerWidth(p)
		local displayStore = Display.GetDisplayStore(p)
		displayStore.getViewportSize(p)
		displayStore.getDeviceSafePadding(p)

		local besideSideSheetWindowArea = sideSheetBesideMenuPolicy.getBesideSideSheetWindowArea()
		sideSheetStore.setClaimedWindowArea(besideSideSheetWindowArea and {
			integrationId = windowShownBesideSideSheet,
			area = besideSideSheetWindowArea
		} or nil)
	end)

	return function()
		effect()
		sideSheetStore.setClaimedWindowArea(nil)
	end
end
