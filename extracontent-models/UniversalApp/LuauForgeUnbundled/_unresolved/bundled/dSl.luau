local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)

local module = require("@luauforge/bundled/dSm")
local module2 = require("@luauforge/bundled/dWP")
local module3 = require("@luauforge/bundled/dXa")

local module4 = require("@luauforge/bundled/dSk")
local analyticsMetadata = module4.Reducers.AnalyticsMetadata
local module5 = require("@luauforge/bundled/dYs")
local module6 = require("@luauforge/bundled/eaf")
local module7 = require("@luauforge/bundled/eed")
local module8 = require("@luauforge/bundled/eet")
local module9 = require("@luauforge/bundled/eev")
local module10 = require("@luauforge/bundled/eeB")
local cameraButton = module4.Reducers.CameraButton

return Rodux.combineReducers({
	AnalyticsMetadata = analyticsMetadata,
	AvatarEditor = module5,
	Catalog = module6,
	ProfilePictureEditor = module7,
	Common = module3,
	AvatarScene = module,
	ExternalNavigationRequest = module2,
	AvatarAutocompleteSuggestions = module8,
	AccessoryAdjustment = module9,
	LayeredClothingSort = module10,
	CameraButton = cameraButton
})
