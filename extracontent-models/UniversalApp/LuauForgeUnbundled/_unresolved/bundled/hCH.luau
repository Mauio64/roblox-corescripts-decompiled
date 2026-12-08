local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)

local module = require("@luauforge/bundled/hCI")

local module2 = require("@luauforge/bundled/hCJ")

local function EditEmotesPageContainer()
	local v5 = module()
	return React.createElement(module2, v5)
end

return (require("@luauforge/bundled/him")(EditEmotesPageContainer))
