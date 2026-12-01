local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SduiCoreSystem")
local sduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType

local function getBuildInspirationPageScopeHandler(data, p2, p3)
	local configKey = data.configKey
	local v5 = if configKey then SduiCoreSystem.getSduiClientPageScope(configKey).get(p2) else nil

	if typeof(v5) == "function" then
		return v5
	end

	data.dependencies.logger.reportError(
		sduiErrorType.FailedToExecuteAction,
		{
			name = p3,
			message = `No {p2} handler for page {configKey}`
		},
		data.appPage
	)
	return nil
end

return getBuildInspirationPageScopeHandler
