local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/RobloxAppEnums").AppPage
local SearchResults = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SearchResults")
local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SduiCoreSystem")
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SduiSharedUtilities")

local sduiActionType = SduiCoreSystem.SduiActionType
local sduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local sduiLoadTimer = SduiSharedUtilities.SduiLoadTimer
local searchGuidedPillRequest = SearchResults.searchGuidedPillRequest

local searchPage = appPage.SearchPage

local function reportInvalidActionParams(p2, p3, p4)
	p2.dependencies.logger.reportError(
		sduiErrorType.InvalidActionParams,
		{
			name = sduiActionType.RefreshSearchResultsGuidedPill,
			message = p3,
			propName = p4
		},
		p2.appPage
	)
end

local function SduiRefreshSearchResultsGuidedPillAction(p2, p3, data)
	local actionParams = p2 and p2.actionParams or nil

	if actionParams == nil then
		data.dependencies.logger.reportError(
			sduiErrorType.InvalidActionParams,
			{
				name = sduiActionType.RefreshSearchResultsGuidedPill,
				message = "Missing actionParams",
				propName = nil
			},
			data.appPage
		)

		return nil
	end

	local configKey = data.configKey

	if typeof(configKey) == "string" and configKey ~= "" then
		local selectedOption = actionParams.selectedOption

		if typeof(selectedOption) == "string" and selectedOption ~= "" then
			local loadTimer = sduiLoadTimer.createLoadTimer(searchPage)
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
					local v5 = data
					local formatted = `Unknown selectedOption: {selectedOption}`
					v5.dependencies.logger.reportError(
						sduiErrorType.InvalidActionParams,
						{
							name = sduiActionType.RefreshSearchResultsGuidedPill,
							message = formatted,
							propName = "selectedOption"
						},
						v5.appPage
					)
				end
			})

			if not tapPill then
				return nil
			end

			tapPill:finally(function()
				loadTimer.logRefreshComplete()
			end)
			return tapPill
		else
			local formatted = `Invalid or missing selectedOption: {selectedOption}`
			data.dependencies.logger.reportError(
				sduiErrorType.InvalidActionParams,
				{
					name = sduiActionType.RefreshSearchResultsGuidedPill,
					message = formatted,
					propName = "selectedOption"
				},
				data.appPage
			)

			return nil
		end
	else
		local formatted = `Invalid or missing configKey: {configKey}`
		data.dependencies.logger.reportError(
			sduiErrorType.InvalidActionParams,
			{
				name = sduiActionType.RefreshSearchResultsGuidedPill,
				message = formatted,
				propName = "configKey"
			},
			data.appPage
		)

		return nil
	end
end

return SduiRefreshSearchResultsGuidedPillAction
