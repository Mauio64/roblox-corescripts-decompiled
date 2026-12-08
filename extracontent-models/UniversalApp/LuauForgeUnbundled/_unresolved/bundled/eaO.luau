local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)

local module = require("@luauforge/bundled/eaP")
local module2 = require("@luauforge/bundled/egW")
local module3 = require("@luauforge/bundled/ehh")

local module4 = require("@luauforge/bundled/eaN")
local analyticsMetadata = module4.Reducers.AnalyticsMetadata
local module5 = require("@luauforge/bundled/eiz")
local module6 = require("@luauforge/bundled/ekm")
local module7 = require("@luauforge/bundled/eol")
local nativeClosePrompt = require("@game/CoreGui/RobloxGui/Modules/InGameMenu/reducer/nativeClosePrompt")
local module9 = require("@luauforge/bundled/eoD")
local module10 = require("@luauforge/bundled/eoJ")
local cameraButton = module4.Reducers.CameraButton

return Rodux.combineReducers({
	AnalyticsMetadata = analyticsMetadata,
	AvatarEditor = module5,
	Catalog = module6,
	ProfilePictureEditor = module7,
	Common = module3,
	AvatarScene = module,
	ExternalNavigationRequest = module2,
	AvatarAutocompleteSuggestions = nativeClosePrompt,
	AccessoryAdjustment = module9,
	LayeredClothingSort = module10,
	CameraButton = cameraButton
})
