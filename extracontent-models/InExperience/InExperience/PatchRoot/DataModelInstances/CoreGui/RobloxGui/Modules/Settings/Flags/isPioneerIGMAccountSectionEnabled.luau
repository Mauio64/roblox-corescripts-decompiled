local CorePackages = game:GetService("CorePackages")

local FFlagEnablePioneerIGMAccountSection = require(script.Parent.FFlagEnablePioneerIGMAccountSection)
local PioneerUtils = require(CorePackages.Workspace.Packages.PioneerUtils)
local isPioneerLaunch = PioneerUtils.isPioneerLaunch

return function(callback)
	return FFlagEnablePioneerIGMAccountSection and (callback or isPioneerLaunch)()
end
