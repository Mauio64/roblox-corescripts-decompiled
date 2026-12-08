local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)

local module = require("@luauforge/bundled/hef")
local module2 = require("@luauforge/bundled/hej")

local function DuplicateOutfitNameDialogContainer()
	local v5 = module2()
	return React.createElement(module, v5)
end

return DuplicateOutfitNameDialogContainer
