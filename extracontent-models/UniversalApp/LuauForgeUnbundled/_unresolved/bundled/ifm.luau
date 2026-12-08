require("@game/CorePackages/Workspace/Packages/Navigation")
local createLazyComponent = require("@game/CorePackages/Workspace/Packages/RoactUtils").Components.createLazyComponent
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").AppPage
local default = require("@game/CorePackages/Workspace/Packages/_Workspace/CoreScriptsErrorBoundary/LoggingProtocol").default

local FFlagLuaAppSsoLinkCandidate = require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/AccountUpgrade/Flags/FFlagLuaAppSsoLinkCandidate")

return function()
	local v6 = {
		[appPage.PlatformAccountRouter] = {
			screen = createLazyComponent(function()
				return require("@luauforge/bundled/cIy").PlatformAccountRouter
			end)
		}
	}

	local v7 = {
		[appPage.SingleSignOnError] = {
			screen = createLazyComponent(function()
				return require("@luauforge/bundled/ifn").SingleSignOnError
			end)
		}
	}

	local v8 = {
		[appPage.Startup] = {
			screen = createLazyComponent(function()
				default:logEventOnce("lazily_require_startup_page")
				return require("@luauforge/bundled/ifA")
			end)
		}
	}

	local v9 = {
		[appPage.Landing] = {
			screen = createLazyComponent(function()
				return require("@luauforge/bundled/gLo")
			end)
		}
	}

	local v10 = {
		[appPage.SinglePageSignUp] = {
			screen = createLazyComponent(function()
				return require("@luauforge/bundled/ifB")
			end)
		}
	}

	local v11 = {
		[appPage.MultiPageSignup] = {
			screen = createLazyComponent(function()
				return require("@luauforge/bundled/igA")
			end)
		}
	}

	local v12 = {
		[appPage.SingleSignOnContainer] = {
			screen = createLazyComponent(function()
				return require("@luauforge/bundled/iim")
			end)
		}
	}

	local v13 = {
		[appPage.Login] = {
			screen = createLazyComponent(function()
				return require("@luauforge/bundled/iit")
			end)
		}
	}

	local v14 = {
		[appPage.CrossDeviceLogin] = {
			screen = createLazyComponent(function()
				return require("@luauforge/bundled/ija")
			end)
		}
	}
	local v15

	if FFlagLuaAppSsoLinkCandidate then
		v15 = {}
		v15[appPage.SsoAccountLink] = {
			screen = createLazyComponent(function()
				return require("@luauforge/bundled/ijn")
			end)
		}
	else
		v15 = {}
	end

	return {
		v6,
		v7,
		v8,
		v9,
		v10,
		v11,
		v12,
		v13,
		v14,
		v15
	}
end
