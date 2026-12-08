local parent = script:FindFirstAncestor("ServerTriggeredModals").Parent

local SduiCoreSystem = require(parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry

local function registerPromptsTriggerActions()
	local v = {
		[SduiActionType.FetchPrompts] = {
			lazyHandler = function()
				local SduiFetchPromptsAction = require(script.Parent.SduiFetchPromptsAction)
				return SduiFetchPromptsAction.handler
			end,
			skipUnifiedLogging = true
		}
	}

	getSduiActionHandlerRegistry().registerActionHandlerConfigs(v)
end

return registerPromptsTriggerActions
