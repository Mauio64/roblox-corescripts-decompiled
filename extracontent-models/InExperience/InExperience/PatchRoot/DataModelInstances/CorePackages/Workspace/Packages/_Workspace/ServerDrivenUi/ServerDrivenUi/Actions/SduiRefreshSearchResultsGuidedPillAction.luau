local parent = script:FindFirstAncestor("ServerDrivenUi").Parent

local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local SearchResults = require(parent.SearchResults)
local SduiCoreSystem = require(parent.SduiCoreSystem)
local SduiSharedUtilities = require(parent.SduiSharedUtilities)

local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local searchGuidedPillRequest = SearchResults.searchGuidedPillRequest

local SearchPage = AppPage.SearchPage

local function reportInvalidActionParams(p, message: string, propName: string?) -- 4 equivalent calls inferred from this helper
	p.dependencies.logger.reportError(
		SduiErrorType.InvalidActionParams,
		{
			name = SduiActionType.RefreshSearchResultsGuidedPill,
			message = message,
			propName = propName
		},
		p.appPage
	)
end

local function SduiRefreshSearchResultsGuidedPillAction(p, _, p2)
	local actionParams = p and p.actionParams or nil

	if actionParams == nil then
		reportInvalidActionParams(p2, "Missing actionParams") -- inferred equivalent call
		return nil
	end

	local configKey = p2.configKey

	if typeof(configKey) == "string" and configKey ~= "" then
		local selectedOption = actionParams.selectedOption

		if typeof(selectedOption) == "string" and selectedOption ~= "" then
			local loadTimer = SduiLoadTimer.createLoadTimer(SearchPage)
			loadTimer.start("refresh")

			local suggestions = actionParams.suggestions

			if typeof(suggestions) ~= "table" then
				suggestions = nil
			end

			local tapPill = searchGuidedPillRequest.tapPill({
				configKey = configKey,
				selectedOption = selectedOption,
				loadTimer = loadTimer,
				suggestions = suggestions,
				onUnknownOption = function()
					reportInvalidActionParams(p2, `Unknown selectedOption: {selectedOption}`, "selectedOption") -- inferred equivalent call
				end
			})

			if not tapPill then
				return nil
			end

			tapPill:finally(function()
				loadTimer.logRefreshComplete()
			end)
			return tapPill
		end

		reportInvalidActionParams(p2, `Invalid or missing selectedOption: {selectedOption}`, "selectedOption") -- inferred equivalent call
		return nil
	end

	reportInvalidActionParams(p2, `Invalid or missing configKey: {configKey}`, "configKey") -- inferred equivalent call
	return nil
end

return SduiRefreshSearchResultsGuidedPillAction
