local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)

local module = require("@luauforge/bundled/eee")
local module2 = require("@luauforge/bundled/eem")
local module3 = require("@luauforge/bundled/eeo")
local module4 = require("@luauforge/bundled/eer")

return Rodux.combineReducers({
	ProfilePictureParams = module,
	PeekabooLayoutDetails = module2,
	CameraSliders = module3,
	FinalPageViewMode = module4
})
