local CorePackages = game:GetService("CorePackages")
local Signals = require(CorePackages.Packages.Signals)
local module = require("@luauforge/bundled/htj")

return Signals.createComputed(function()
	return module()
end)
