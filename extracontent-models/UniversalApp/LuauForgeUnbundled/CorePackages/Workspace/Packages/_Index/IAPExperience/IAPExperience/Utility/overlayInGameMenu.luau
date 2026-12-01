local React = require("@game/CorePackages/Workspace/Packages/_Workspace/IAPExperience/React")
local AppCommonLib = require("@game/CorePackages/Workspace/Packages/_Workspace/IAPExperience/AppCommonLib")
local fFlagKeepSideSheetOpenBesideMenu = require("@game/CorePackages/Workspace/Packages/_Workspace/IAPExperience/SharedFlags").FFlagKeepSideSheetOpenBesideMenu

return function(p2)
	if AppCommonLib.IsVRAppBuild() or AppCommonLib.isTenFootInterface() then
		return p2
	end

	local v5 = not fFlagKeepSideSheetOpenBesideMenu and 10
		or require("@game/CorePackages/Workspace/Packages/_Index/IAPExperience/InExperienceSideSheetStore/Constants").PurchasePromptDisplayOrder

	return React.createElement(
		"ScreenGui",
		{
			Enabled = true,
			ZIndexBehavior = Enum.ZIndexBehavior.Global,
			DisplayOrder = v5,
			IgnoreGuiInset = true
		},
		{ Component = p2 }
	)
end
