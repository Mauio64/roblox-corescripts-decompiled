local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")

local GetSideSheetConfigStore = require(InExperienceSideSheet.Stores.GetSideSheetConfigStore)
local getHasRoomForPeoplePage = require(InExperienceSideSheet.Utils.getHasRoomForPeoplePage)
local getSideSheetVisibility = require(InExperienceSideSheet.Utils.getSideSheetVisibility)
local registerInGameMenuPeoplePageActions = require(InExperienceSideSheet.Utils.registerInGameMenuPeoplePageActions)
local doesMenuPageCloseSideSheet = require(InExperienceSideSheet.Utils.doesMenuPageCloseSideSheet)

return function(object)
	registerInGameMenuPeoplePageActions.registerCloseMenuShownBesideSideSheet(function()
		if not object:GetVisibility() then
			return
		end

		local sideSheetConfigStore = GetSideSheetConfigStore(false)
		local sideSheetVisibility = getSideSheetVisibility(false)

		if sideSheetVisibility then
			if not getHasRoomForPeoplePage() then
				return
			end
		elseif not sideSheetConfigStore.getIsMenuShownBesideSideSheet(false) then
			return
		end

		local pages = object.Pages
		local currentPage

		if pages then
			currentPage = pages.CurrentPage
		end

		local name

		if currentPage then
			name = currentPage.Page.Name
		end

		sideSheetConfigStore.setIsMenuShownBesideSideSheet(false)

		if doesMenuPageCloseSideSheet(name) then
			return
		end

		sideSheetConfigStore.setDidSideSheetOpenWithPeoplePage(false)

		if sideSheetVisibility then
			object:ReplaceWithWindowBesideSideSheet()
		else
			object:CloseForSideSheet()
		end
	end)
end
