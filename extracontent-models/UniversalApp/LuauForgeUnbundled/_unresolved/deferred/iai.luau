local CorePackages = game:GetService("CorePackages")

local t = require(CorePackages.Packages.t)

local module = require("@luauforge/bundled/dPm")
local module2 = require("@luauforge/bundled/fOB")
local module3 = require("@luauforge/bundled/eAc")

return function(onClose)
	assert(t.callback(onClose) or t.none(onClose))
	return module3({
		name = module.GenericWebPage,
		detail = module2.static.friends(),
		extraProps = {
			titleKey = "CommonUI.Features.Label.Friends",
			onClose = onClose,
			searchParams = { searchType = "Players" }
		}
	})
end
