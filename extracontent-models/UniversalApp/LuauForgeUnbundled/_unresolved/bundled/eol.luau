local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)

local module = require("@luauforge/bundled/eom")
local module2 = require("@luauforge/bundled/eou")
local module3 = require("@luauforge/bundled/eow")
local module4 = require("@luauforge/bundled/eoz")

return Rodux.combineReducers({
	ProfilePictureParams = module,
	PeekabooLayoutDetails = module2,
	CameraSliders = module3,
	FinalPageViewMode = module4
})
