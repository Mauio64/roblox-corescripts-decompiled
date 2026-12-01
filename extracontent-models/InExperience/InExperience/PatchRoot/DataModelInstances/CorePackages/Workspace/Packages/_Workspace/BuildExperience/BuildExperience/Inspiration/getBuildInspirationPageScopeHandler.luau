local parent = script:FindFirstAncestor("BuildExperience").Parent

local SduiCoreSystem = require(parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType

local function getBuildInspirationPageScopeHandler(data, p: string, name: string)
	local configKey = data.configKey
	local selected

	if configKey then
		selected = SduiCoreSystem.getSduiClientPageScope(configKey).get(p)
	end

	if typeof(selected) == "function" then
		return selected
	end

	data.dependencies.logger.reportError(
		SduiErrorType.FailedToExecuteAction,
		{
			name = name,
			message = `No {p} handler for page {configKey}`
		},
		data.appPage
	)
	return nil
end

return getBuildInspirationPageScopeHandler
