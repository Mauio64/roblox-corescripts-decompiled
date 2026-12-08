local module = require("@luauforge/bundled/guq")
local module2 = require("@luauforge/bundled/gvJ")
local module3 = require("@luauforge/bundled/gvz")
local v5 = if require("@game/CorePackages/Workspace/Packages/_Workspace/AccountUpgrade/AccountUpgrade/Flags/FFlagLuaAppSsoLinkCandidate") then require("@luauforge/bundled/gIE") else nil

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)

local getFFlagAuthFlowProviderEnabled = require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagAuthFlowProviderEnabled

local loginV2Container = require("@luauforge/bundled/gIF").LoginV2Container

return function(p2)
	local v6 = {
		LaunchApp = module,
		ResetAppState = module2,
		Logout = module3,
		OpenSsoAccountLink = v5
	}

	local isVisible = if p2 then p2.isVisible else nil

	if not getFFlagAuthFlowProviderEnabled() then
		return React.createElement(loginV2Container, {
			monoDeps = v6,
			isVisible = isVisible
		})
	end

	local module4 = require("@luauforge/bundled/gIG")
	return React.createElement(module4.AuthFlowProvider, {
		page = module4.AuthFlowPage.LoginV2,
		environment = v6,
		isVisible = isVisible
	})
end
