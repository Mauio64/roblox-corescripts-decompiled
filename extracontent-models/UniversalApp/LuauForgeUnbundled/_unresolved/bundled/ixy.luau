local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local module = require("@luauforge/bundled/ixz")
local useDrawerShouldMount = require("@luauforge/bundled/ivi").Hooks.useDrawerShouldMount

local function FlyoutSidePanelWrapper(p2)
	if useDrawerShouldMount() then
		return React.createElement(module, p2)
	end

	return nil
end

return React.memo(FlyoutSidePanelWrapper)
