local CorePackages = game:GetService("CorePackages")
local navigateDown = require("@game/CorePackages/Workspace/Packages/_Workspace/RobloxAppToastsRodux/NavigationRodux").Thunks.NavigateDown
local RobloxAppEnums = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums")
local t = require(CorePackages.Packages.t)

local fFlagEnableGroupSidebarSdui = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableGroupSidebarSdui

local appPage = RobloxAppEnums.AppPage

return function(onClose, enterFrom)
	assert(t.callback(onClose) or t.none(onClose), "")
	local v6 = { name = appPage.Groups, extraProps = 0 }

	if not fFlagEnableGroupSidebarSdui then
		enterFrom = nil
	end

	v6.extraProps = { onClose = onClose, enterFrom = enterFrom }
	return navigateDown(v6)
end
