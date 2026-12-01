local useSignalState = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SignalsReact").useSignalState
local fFlagKeepSideSheetOpenBesideMenu = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SharedFlags").FFlagKeepSideSheetOpenBesideMenu

local function useIsChatBesideSideSheet(): boolean
	if not fFlagKeepSideSheetOpenBesideMenu then
		return false
	end

	local connectDropdown = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/InExperienceSideSheetStore/Constants").IntegrationIds.ConnectDropdown

	return useSignalState(require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/InExperienceSideSheetStore/windowShownBesideSideSheet").getWindowShownBesideSideSheet) == connectDropdown
end

return useIsChatBesideSideSheet
