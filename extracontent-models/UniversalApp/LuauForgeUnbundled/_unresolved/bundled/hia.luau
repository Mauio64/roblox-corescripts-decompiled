local CorePackages = game:GetService("CorePackages")
local Signals = require(CorePackages.Packages.Signals)
local module = require("@luauforge/bundled/hib")

return { getFetchMarketplaceStore = Signals.createComputed(module) }
