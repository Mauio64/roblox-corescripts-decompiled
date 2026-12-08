require("@game/CorePackages/Workspace/Packages/Navigation")
local createLazyComponent = require("@game/CorePackages/Workspace/Packages/RoactUtils").Components.createLazyComponent
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").AppPage
local fFlagUnifyConsoleSettingsPage = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagUnifyConsoleSettingsPage

return function()
	return {
		{
			[appPage.More] = {
				screen = createLazyComponent(function()
					return require("@luauforge/deferred/ilE")
				end)
			}
		},
		{
			[appPage.Settings] = {
				screen = createLazyComponent(function()
					return require("@luauforge/deferred/iml")
				end)
			}
		},
		{
			[appPage.AccountSettings] = fFlagUnifyConsoleSettingsPage and {
				screen = createLazyComponent(function()
					return require("@luauforge/bundled/inK")
				end)
			} or nil
		},
		{
			[appPage.PlatformSettings] = fFlagUnifyConsoleSettingsPage and {
				screen = createLazyComponent(function()
					return require("@luauforge/bundled/inL")
				end)
			} or nil
		},
		{
			[appPage.AdjustScreen] = {
				screen = createLazyComponent(function()
					return require("@game/CoreGui/RobloxGui/Modules/Shell/Components/Overscan10ft/Overscan")
				end)
			}
		},
		{
			[appPage.About] = {
				screen = createLazyComponent(function()
					return require("@luauforge/deferred/inU")
				end)
			}
		}
	}
end
