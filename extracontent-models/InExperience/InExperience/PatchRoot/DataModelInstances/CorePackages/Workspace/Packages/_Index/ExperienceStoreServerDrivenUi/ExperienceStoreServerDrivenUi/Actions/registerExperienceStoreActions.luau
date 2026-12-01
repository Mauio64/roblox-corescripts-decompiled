local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local parent = ExperienceStoreServerDrivenUi.Parent

local SharedFlags = require(parent.SharedFlags)
local FFlagEnableOpenGameItemDetailsAction = SharedFlags.FFlagEnableOpenGameItemDetailsAction
local SharedFlags2 = require(parent.SharedFlags)
local FFlagSduiRemoveGamePassFromInventory = SharedFlags2.FFlagSduiRemoveGamePassFromInventory
local SharedFlags3 = require(parent.SharedFlags)
local FFlagSduiToggleGamePassVote = SharedFlags3.FFlagSduiToggleGamePassVote

local SduiCoreSystem = require(parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local getSduiActionHandlerRegistry = SduiCoreSystem.getSduiActionHandlerRegistry

local function registerExperienceStoreActions()
	local v = {
		[SduiActionType.RefreshDeveloperProducts] = {
			lazyHandler = function()
				return require(ExperienceStoreServerDrivenUi.Actions.SduiRefreshDeveloperProductsAction)
			end
		},
		[SduiActionType.OpenGameItemDetails] = FFlagEnableOpenGameItemDetailsAction and {
			lazyHandler = function()
				return require(ExperienceStoreServerDrivenUi.Actions.SduiOpenGameItemDetailsAction)
			end
		} or nil,
		[SduiActionType.RemoveGamePassFromInventory] = FFlagSduiRemoveGamePassFromInventory and {
			lazyHandler = function()
				return require(ExperienceStoreServerDrivenUi.Actions.SduiRemoveGamePassFromInventoryAction)
			end
		} or nil,
		[SduiActionType.ToggleGamePassVote] = FFlagSduiToggleGamePassVote and {
			lazyHandler = function()
				return require(ExperienceStoreServerDrivenUi.Actions.SduiToggleGamePassVoteAction)
			end
		} or nil
	}

	getSduiActionHandlerRegistry().registerActionHandlerConfigs(v)
end

return registerExperienceStoreActions
