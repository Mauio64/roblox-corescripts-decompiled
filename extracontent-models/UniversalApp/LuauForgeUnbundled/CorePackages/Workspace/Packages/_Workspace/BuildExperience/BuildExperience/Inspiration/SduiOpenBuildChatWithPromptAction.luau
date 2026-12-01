local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SduiCoreSystem")
local sduiActionType = SduiCoreSystem.SduiActionType
local sduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getStringParam = SduiCoreSystem.SduiActionParams.getStringParam

local BuildInspirationPageScopeFields = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/BuildInspirationPageScopeFields")
local getBuildInspirationPageScopeHandler = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/getBuildInspirationPageScopeHandler")

local function SduiOpenBuildChatWithPromptAction(p2, p3, p4, p5)
	local actionParams = p2 and p2.actionParams
	local v5 = if actionParams then getStringParam(actionParams, "prompt") else nil

	if v5 == nil or string.match(v5, "^%s*$") then
		p4.dependencies.logger.reportError(
			sduiErrorType.InvalidActionParams,
			{
				name = sduiActionType.OpenBuildChatWithPrompt,
				message = "Missing or blank prompt",
				propName = "prompt"
			},
			p4.appPage
		)
		return
	end

	local v6 = getBuildInspirationPageScopeHandler(p4, BuildInspirationPageScopeFields.OpenChatWithPrompt, sduiActionType.OpenBuildChatWithPrompt)

	if v6 then
		v6(v5)
	end
end

return SduiOpenBuildChatWithPromptAction
