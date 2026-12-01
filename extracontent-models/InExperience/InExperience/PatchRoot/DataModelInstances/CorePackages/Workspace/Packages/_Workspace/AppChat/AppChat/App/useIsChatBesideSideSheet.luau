local parent = script:FindFirstAncestor("AppChat").Parent

local SignalsReact = require(parent.SignalsReact)
local useSignalState = SignalsReact.useSignalState
local SharedFlags = require(parent.SharedFlags)
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu

local function useIsChatBesideSideSheet(): boolean
	if not FFlagKeepSideSheetOpenBesideMenu then
		return false
	end

	local Constants = require(parent.InExperienceSideSheetStore.Constants)
	local connectDropdown = Constants.IntegrationIds.ConnectDropdown

	local windowShownBesideSideSheet = require(parent.InExperienceSideSheetStore.windowShownBesideSideSheet)
	return useSignalState(windowShownBesideSideSheet.getWindowShownBesideSideSheet) == connectDropdown
end

return useIsChatBesideSideSheet
