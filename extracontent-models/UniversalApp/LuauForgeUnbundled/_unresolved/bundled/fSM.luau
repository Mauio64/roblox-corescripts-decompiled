require("@game/CorePackages/Workspace/Packages/Navigation")
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").AppPage
local fFlagEnableSplitPane = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableSplitPane

local splitPaneSlot = if fFlagEnableSplitPane then require("@luauforge/bundled/dQD").Enums.SplitPaneSlot else nil

return function()
	return {
		{
			[appPage.UserLibrary] = {
				getScreen = function()
					return require("@luauforge/bundled/fSN").UserLibraryScreen()
				end,
				navigationOptions = fFlagEnableSplitPane and {
					splitPaneEligibility = splitPaneSlot.Content
				} or nil
			}
		}
	}
end
