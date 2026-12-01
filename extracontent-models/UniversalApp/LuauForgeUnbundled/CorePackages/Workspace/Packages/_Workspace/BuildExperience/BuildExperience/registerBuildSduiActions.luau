local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/SduiCoreSystem")
local sduiActionType = SduiCoreSystem.SduiActionType
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry

local function registerBuildSduiActions()
	local v5 = {
		[sduiActionType.OpenBuildChatWithPrompt] = {
			lazyHandler = function()
				return require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/SduiOpenBuildChatWithPromptAction")
			end
		},
		[sduiActionType.OpenBuildInspirationSeeMore] = {
			lazyHandler = function()
				return require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Inspiration/SduiOpenBuildInspirationSeeMoreAction")
			end
		}
	}

	getSduiActionHandlerRegistry().registerActionHandlerConfigs(v5)
end

return registerBuildSduiActions
