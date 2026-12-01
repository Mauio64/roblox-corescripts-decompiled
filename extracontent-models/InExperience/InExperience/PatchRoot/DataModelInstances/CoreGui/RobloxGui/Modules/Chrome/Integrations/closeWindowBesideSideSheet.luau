local Chrome = script:FindFirstAncestor("Chrome")

local CorePackages = game:GetService("CorePackages")

local InExperienceSideSheet = require(CorePackages.Workspace.Packages.InExperienceSideSheet)

local Service = require(Chrome.Service)

local FFlagKeepSideSheetOpenBesideMenu = InExperienceSideSheet.Flags.FFlagKeepSideSheetOpenBesideMenu

return function(p: string)
	local v = FFlagKeepSideSheetOpenBesideMenu and InExperienceSideSheet.getWindowShownBesideSideSheet(false) == p

	if v then
		InExperienceSideSheet.setWindowShownBesideSideSheet(nil)
	end

	Service:toggleWindow(p)

	if v then
		InExperienceSideSheet.toggleSideSheet(false)
		InExperienceSideSheet.logSidesheetClosed(InExperienceSideSheet.Analytics.Source.WindowClosed)
	end
end
