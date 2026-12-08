local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local Cryo = require(CorePackages.Packages.Cryo)

local accountUnlockDeepLinkPage = require("@luauforge/deferred/hnY").AccountUnlockDeepLinkPage

local module = require("@luauforge/bundled/dZS")
local module2 = require("@luauforge/bundled/fRC")
local module3 = require("@luauforge/bundled/gzv")

return function(options)
	return React.createElement(
		accountUnlockDeepLinkPage,
		Cryo.Dictionary.join(options or {}, {
			ResetNavigationHistory = module,
			ApiFetchAccessStatus = module3,
			closeCentralOverlayThunk = module2
		})
	)
end
