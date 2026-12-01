local parent = script:FindFirstAncestor("SearchResults").Parent

local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local SduiCoreSystem = require(parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystem.SduiErrors
local SduiLogger = SduiCoreSystem.SduiLogger
local SduiParseHelpers = SduiCoreSystem.SduiParseHelpers

local SduiLoadTimer = SduiSharedUtilities.SduiLoadTimer

local function prewarmSearchResultsTemplates()
	local loadTimer = SduiLoadTimer.createLoadTimer(`{AppPage.SearchPage}Prewarm`)
	loadTimer.start("preload")

	local sduiTemplates = SduiSharedUtilities.fetchSduiTemplates({
		surfaceKeys = { AppPage.SearchPage },
		loadTimer = loadTimer
	})

	sduiTemplates:catch(function(p)
		SduiLogger.reportError(
			SduiErrors.SduiErrorType.FailedToPrewarmTemplates,
			{
				message = SduiParseHelpers.stringifyValue(p),
				name = AppPage.SearchPage
			},
			AppPage.SearchPage
		)
	end)

	return sduiTemplates
end

return prewarmSearchResultsTemplates
