local Chrome = script:FindFirstAncestor("Chrome")

local CorePackages = game:GetService("CorePackages")

local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)
local IntegrationIds = InExperienceSideSheet.Constants.IntegrationIds
local GameInvite = require(CorePackages.Workspace.Packages.GameInvite)
local GameInviteModalManager = GameInvite.GameInviteModalManager
local InExperienceAppChatModal = require(CorePackages.Workspace.Packages.AppChat.InExperienceAppChatModal)

local Service = require(Chrome.Service)

return function()
	InExperienceSideSheet.registerInGameMenuPeoplePageActions.registerCloseWindowShownBesideSideSheet(function()
		local windowShownBesideSideSheet = InExperienceSideSheet.getWindowShownBesideSideSheet(false)

		if windowShownBesideSideSheet == nil then
			return
		end

		InExperienceSideSheet.setWindowShownBesideSideSheet(nil)

		if windowShownBesideSideSheet == IntegrationIds.InviteFriends then
			GameInviteModalManager:closeModal()
		elseif windowShownBesideSideSheet == IntegrationIds.ConnectDropdown then
			if InExperienceAppChatModal:getVisible() then
				InExperienceAppChatModal.default:setVisible(false)
			end
		elseif
			Service:integrations()[windowShownBesideSideSheet] ~= nil
			and Service:isWindowOpen(windowShownBesideSideSheet)
		then
			Service:toggleWindow(windowShownBesideSideSheet)
		end
	end)
end
