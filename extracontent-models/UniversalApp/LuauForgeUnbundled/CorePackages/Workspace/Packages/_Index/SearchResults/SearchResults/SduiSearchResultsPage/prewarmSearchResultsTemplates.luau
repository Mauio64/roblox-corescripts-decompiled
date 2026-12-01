local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/RobloxAppEnums").AppPage
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/SduiSharedUtilities")
local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/SearchResults/SduiCoreSystem")
local sduiErrors = SduiCoreSystem.SduiErrors
local sduiLogger = SduiCoreSystem.SduiLogger
local sduiParseHelpers = SduiCoreSystem.SduiParseHelpers

local sduiLoadTimer = SduiSharedUtilities.SduiLoadTimer

local function prewarmSearchResultsTemplates()
	local loadTimer = sduiLoadTimer.createLoadTimer(`{appPage.SearchPage}Prewarm`)
	loadTimer.start("preload")

	local sduiTemplates = SduiSharedUtilities.fetchSduiTemplates({
		surfaceKeys = { appPage.SearchPage },
		loadTimer = loadTimer
	})

	sduiTemplates:catch(function(p2)
		sduiLogger.reportError(
			sduiErrors.SduiErrorType.FailedToPrewarmTemplates,
			{
				message = sduiParseHelpers.stringifyValue(p2),
				name = appPage.SearchPage
			},
			appPage.SearchPage
		)
	end)

	return sduiTemplates
end

return prewarmSearchResultsTemplates
