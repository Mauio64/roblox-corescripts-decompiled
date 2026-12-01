local parent = script:FindFirstAncestor("BuildExperience").Parent

local SduiCoreSystem = require(parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getStringParam = SduiCoreSystem.SduiActionParams.getStringParam

local BuildInspirationPageScopeFields = require(script.Parent.BuildInspirationPageScopeFields)
local getBuildInspirationPageScopeHandler = require(script.Parent.getBuildInspirationPageScopeHandler)

local function SduiOpenBuildChatWithPromptAction(p, _, p2, _)
	local actionParams = p and p.actionParams
	local v

	if actionParams then
		v = getStringParam(actionParams, "prompt")
	end

	if v == nil or string.match(v, "^%s*$") then
		p2.dependencies.logger.reportError(
			SduiErrorType.InvalidActionParams,
			{
				name = SduiActionType.OpenBuildChatWithPrompt,
				message = "Missing or blank prompt",
				propName = "prompt"
			},
			p2.appPage
		)
		return
	end

	local buildInspirationPageScopeHandler = getBuildInspirationPageScopeHandler(
		p2,
		BuildInspirationPageScopeFields.OpenChatWithPrompt,
		SduiActionType.OpenBuildChatWithPrompt
	)

	if buildInspirationPageScopeHandler then
		buildInspirationPageScopeHandler(v)
	end
end

return SduiOpenBuildChatWithPromptAction
