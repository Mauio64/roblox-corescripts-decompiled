local fFlagEnableOpenGameItemDetailsAction = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/SharedFlags").FFlagEnableOpenGameItemDetailsAction
local fFlagSduiRemoveGamePassFromInventory = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/SharedFlags").FFlagSduiRemoveGamePassFromInventory
local fFlagSduiToggleGamePassVote = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/SharedFlags").FFlagSduiToggleGamePassVote

local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/ExperienceStoreServerDrivenUi/SduiCoreSystem")
local sduiActionType = SduiCoreSystem.SduiActionType
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry

local function registerExperienceStoreActions()
	local v5 = {
		[sduiActionType.RefreshDeveloperProducts] = {
			lazyHandler = function()
				return require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Actions/SduiRefreshDeveloperProductsAction")
			end
		},
		[sduiActionType.OpenGameItemDetails] = fFlagEnableOpenGameItemDetailsAction and {
			lazyHandler = function()
				return require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Actions/SduiOpenGameItemDetailsAction")
			end
		} or nil,
		[sduiActionType.RemoveGamePassFromInventory] = fFlagSduiRemoveGamePassFromInventory and {
			lazyHandler = function()
				return require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Actions/SduiRemoveGamePassFromInventoryAction")
			end
		} or nil,
		[sduiActionType.ToggleGamePassVote] = fFlagSduiToggleGamePassVote and {
			lazyHandler = function()
				return require("@game/CorePackages/Workspace/Packages/_Index/ExperienceStoreServerDrivenUi/ExperienceStoreServerDrivenUi/Actions/SduiToggleGamePassVoteAction")
			end
		} or nil
	}

	getSduiActionHandlerRegistry().registerActionHandlerConfigs(v5)
end

return registerExperienceStoreActions
