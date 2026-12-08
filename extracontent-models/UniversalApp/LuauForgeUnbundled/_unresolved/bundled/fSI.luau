local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").AppPage
require("@game/CorePackages/Workspace/Packages/Navigation")

local module = require("@luauforge/bundled/dQB")
local fFlagEnableGroupHeader = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableGroupHeader

return function()
	local v6 = {
		[appPage.Groups] = {
			getScreen = function()
				return require("@luauforge/deferred/fSJ")
			end,
			navigationOptions = { disableBackButton = false }
		}
	}
	local v7

	if fFlagEnableGroupHeader then
		v7 = {}
		v7[appPage.GroupHeaderAboutDetailsSheet] = {
			getScreen = function()
				return require("@luauforge/deferred/eHV")
			end,
			navigationOptions = module[appPage.GroupHeaderAboutDetailsSheet]
		}
	end

	return { v6, v7 }
end
