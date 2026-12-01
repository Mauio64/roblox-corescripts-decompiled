local fFlagSduiUseInputData = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/SharedFlags").FFlagSduiUseInputData

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/React")
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/RobloxAppEnums").AppPage
local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/SduiCoreSystem")
local sduiErrors = SduiCoreSystem.SduiErrors
local sduiLogger = SduiCoreSystem.SduiLogger

local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/SduiSharedUtilities")
local useInputData = SduiSharedUtilities.useInputData
local useUiStatus = SduiSharedUtilities.useUiStatus
local uiStatus = SduiSharedUtilities.UiStatus

local function useIsSearchResultsPageEmpty(p2)
	local v5 = useUiStatus(p2)
	local v6 = if fFlagSduiUseInputData then useInputData(p2, "search_results_feed") else nil

	local v7, v8 = React.useMemo(function(): (boolean, boolean)
		if v5 ~= uiStatus.Resolved or typeof(v6) ~= "table" then
			return false, false
		end

		local entry_order = v6.entry_order
		local entry_map = v6.entry_map
		local v9 = typeof(entry_map) == "table" and next(entry_map) ~= nil

		if entry_order == nil then
			return not v9, false
		end

		local v10 = typeof(entry_order) == "table" and next(entry_order) ~= nil

		return not (v10 and v9), v10 ~= v9
	end, { v5, v6 })

	React.useEffect(function()
		if v8 then
			sduiLogger.reportError(
				sduiErrors.SduiErrorType.InvalidFeedInResponse,
				{
					message = "SDUI search results feed empty with mismatched entry_order/entry_map",
					name = "useIsSearchResultsPageEmpty"
				},
				appPage.SearchPage
			)
		end
	end, { v8 })

	return v7
end

return useIsSearchResultsPageEmpty
