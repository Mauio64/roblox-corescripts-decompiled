local parent = script:FindFirstAncestor("SearchResults").Parent

local SharedFlags = require(parent.SharedFlags)
local FFlagSduiUseInputData = SharedFlags.FFlagSduiUseInputData

local React = require(parent.React)
local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local SduiCoreSystem = require(parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystem.SduiErrors
local SduiLogger = SduiCoreSystem.SduiLogger

local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local useInputData = SduiSharedUtilities.useInputData
local useUiStatus = SduiSharedUtilities.useUiStatus
local UiStatus = SduiSharedUtilities.UiStatus

local function useIsSearchResultsPageEmpty(p: string)
	local v = useUiStatus(p)
	local v2

	if FFlagSduiUseInputData then
		v2 = useInputData(p, "search_results_feed")
	else
		v2 = nil
	end

	local v3, v4 = React.useMemo(function(): (boolean, boolean)
		if v ~= UiStatus.Resolved or typeof(v2) ~= "table" then
			return false, false
		end

		local entry_order = v2.entry_order
		local entry_map = v2.entry_map
		local v3

		if typeof(entry_map) == "table" then
			v3 = next(entry_map) ~= nil
		else
			v3 = false
		end

		if entry_order == nil then
			return not v3, false
		end

		local v4

		if typeof(entry_order) == "table" then
			v4 = next(entry_order) ~= nil
		else
			v4 = false
		end

		return not (v4 and v3), v4 ~= v3
	end, { v, v2 })

	React.useEffect(function()
		if v4 then
			SduiLogger.reportError(
				SduiErrors.SduiErrorType.InvalidFeedInResponse,
				{
					message = "SDUI search results feed empty with mismatched entry_order/entry_map",
					name = "useIsSearchResultsPageEmpty"
				},
				AppPage.SearchPage
			)
		end
	end, { v4 })

	return v3
end

return useIsSearchResultsPageEmpty
