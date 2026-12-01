local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")

local Service = require(Chrome.Service)
local CommonIcon = require(Chrome.Integrations.CommonIcon)

local Chrome2 = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = Chrome2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome2.Enums.SideSheetPlacement

local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu

local InGameMenuIntegrationUtils = require(script.Parent.InGameMenuIntegrationUtils)

local pageOpenSignal = InGameMenuIntegrationUtils.createPageOpenSignal("GameSettingsPage")

local v = {
	initialAvailability = Service.AvailabilitySignal.Available,
	id = "settings",
	label = "CoreScripts.InGameMenu.PageTitle.GameSettings",
	sideSheetPlacement = SideSheetPlacement.AboveFold,
	sideSheetOpenBehavior = 0,
	activated = 0,
	isActivated = 0,
	components = 0
}
local sideSheetOpenBehavior

if FFlagKeepSideSheetOpenBesideMenu then
	sideSheetOpenBehavior = SideSheetOpenBehavior.MenuBesideSheet
end

v.sideSheetOpenBehavior = sideSheetOpenBehavior
function v.activated(_)
	InGameMenuIntegrationUtils.toggleIGMPage("GameSettingsPage", pageOpenSignal:get())
end
v.isActivated = pageOpenSignal
v.components = {
	Icon = function(_)
		return CommonIcon("icons/common/settings", "icons/common/settingsOn", pageOpenSignal)
	end
}
return Service:register(v)
