local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")

local function isDirectionalInput(): boolean
	local module2 = require("@game/CorePackages/Workspace/Packages/Responsive")
	return module2.GetInputModeStore(false).getPreferredInputType(false) == module2.Input.Directional
end

local v5 = SharedFlags.FFlagEnableCommunitiesHttpDeepLink
	and SharedFlags.FFlagEnableGroupOverviewPane
	and SharedFlags.FFlagEnableGroupSidebarSdui
	and SharedFlags.FFlagEnableLuaCommunityList
	and not require("@game/CorePackages/Workspace/Packages/AppCommonLib").isTenFootInterface()

if v5 then
	local module2 = require("@game/CorePackages/Workspace/Packages/Responsive")
	v5 = module2.GetInputModeStore(false).getPreferredInputType(false) ~= module2.Input.Directional
end

return v5
