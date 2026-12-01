local parent = script.Parent.Parent.Parent
local React = require(parent.React)
local AppCommonLib = require(parent.AppCommonLib)
local SharedFlags = require(parent.SharedFlags)

local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu

return function(component)
	if AppCommonLib.IsVRAppBuild() or AppCommonLib.isTenFootInterface() then
		return component
	end

	local displayOrder

	if FFlagKeepSideSheetOpenBesideMenu then
		local Constants = require(parent.InExperienceSideSheetStore.Constants)
		displayOrder = Constants.PurchasePromptDisplayOrder
	else
		displayOrder = 10
	end

	return React.createElement(
		"ScreenGui",
		{
			Enabled = true,
			ZIndexBehavior = Enum.ZIndexBehavior.Global,
			DisplayOrder = displayOrder,
			IgnoreGuiInset = true
		},
		{ Component = component }
	)
end
