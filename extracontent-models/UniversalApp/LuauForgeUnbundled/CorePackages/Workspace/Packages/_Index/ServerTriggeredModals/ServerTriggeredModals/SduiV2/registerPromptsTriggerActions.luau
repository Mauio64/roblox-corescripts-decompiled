local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerTriggeredModals/SduiCoreSystem")
local sduiActionType = SduiCoreSystem.SduiActionType
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry

local function registerPromptsTriggerActions()
	local v5 = {
		[sduiActionType.FetchPrompts] = {
			lazyHandler = function()
				return require("@game/CorePackages/Workspace/Packages/_Index/ServerTriggeredModals/ServerTriggeredModals/SduiV2/SduiFetchPromptsAction").handler
			end,
			skipUnifiedLogging = true
		}
	}

	getSduiActionHandlerRegistry().registerActionHandlerConfigs(v5)
end

return registerPromptsTriggerActions
