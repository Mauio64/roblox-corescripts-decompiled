require("@game/CorePackages/Workspace/Packages/Navigation")
local createLazyComponent = require("@game/CorePackages/Workspace/Packages/RoactUtils").Components.createLazyComponent
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").AppPage
local default = require("@game/CorePackages/Workspace/Packages/_Workspace/CoreScriptsErrorBoundary/LoggingProtocol").default

return function()
	return {
		{
			[appPage.PlatformAccountRouter] = {
				screen = createLazyComponent(function()
					return require("@luauforge/bundled/cGF").PlatformAccountRouter
				end)
			}
		},
		{
			[appPage.SingleSignOnError] = {
				screen = createLazyComponent(function()
					return require("@luauforge/bundled/hVQ").SingleSignOnError
				end)
			}
		},
		{
			[appPage.Startup] = {
				screen = createLazyComponent(function()
					default:logEventOnce("lazily_require_startup_page")
					return require("@luauforge/bundled/hWd")
				end)
			}
		},
		{
			[appPage.Landing] = {
				screen = createLazyComponent(function()
					return require("@luauforge/bundled/gzP")
				end)
			}
		},
		{
			[appPage.SinglePageSignUp] = {
				screen = createLazyComponent(function()
					return require("@luauforge/bundled/hWe")
				end)
			}
		},
		{
			[appPage.MultiPageSignup] = {
				screen = createLazyComponent(function()
					return require("@luauforge/bundled/hXd")
				end)
			}
		},
		{
			[appPage.SingleSignOnContainer] = {
				screen = createLazyComponent(function()
					return require("@luauforge/bundled/hYP")
				end)
			}
		},
		{
			[appPage.Login] = {
				screen = createLazyComponent(function()
					return require("@luauforge/bundled/hYW")
				end)
			}
		},
		{
			[appPage.CrossDeviceLogin] = {
				screen = createLazyComponent(function()
					return require("@luauforge/bundled/hZD")
				end)
			}
		}
	}
end
