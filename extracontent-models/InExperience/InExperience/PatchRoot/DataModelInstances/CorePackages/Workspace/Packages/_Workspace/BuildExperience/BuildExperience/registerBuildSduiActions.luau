local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local SduiCoreSystem = require(parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry

local function registerBuildSduiActions()
	local v = {
		[SduiActionType.OpenBuildChatWithPrompt] = {
			lazyHandler = function()
				return require(BuildExperience.Inspiration.SduiOpenBuildChatWithPromptAction)
			end
		},
		[SduiActionType.OpenBuildInspirationSeeMore] = {
			lazyHandler = function()
				return require(BuildExperience.Inspiration.SduiOpenBuildInspirationSeeMoreAction)
			end
		}
	}

	getSduiActionHandlerRegistry().registerActionHandlerConfigs(v)
end

return registerBuildSduiActions
