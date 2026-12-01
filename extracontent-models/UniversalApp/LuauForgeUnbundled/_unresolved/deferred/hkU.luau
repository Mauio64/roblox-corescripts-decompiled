local CorePackages = game:GetService("CorePackages")
local Signals = require(CorePackages.Packages.Signals)
local module = require("@luauforge/deferred/hkV")

return Signals.createComputed(function()
	return module()
end)
