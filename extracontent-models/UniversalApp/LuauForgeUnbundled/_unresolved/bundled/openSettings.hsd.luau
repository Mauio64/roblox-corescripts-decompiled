local module = require("@luauforge/bundled/hse")
local module2 = require("@luauforge/bundled/hsa")
require("@luauforge/bundled/hrJ")
require("@luauforge/bundled/hrG")
local module3 = require("@luauforge/bundled/hrQ")
local module4 = require("@luauforge/bundled/hsc")

local PERSONALIZED_RECOMMENDATIONS = module2.Enums.UnifiedLoggingElementNameEnums.PERSONALIZED_RECOMMENDATIONS

local v5 = {
	Menu = PERSONALIZED_RECOMMENDATIONS.MENU_SETTINGS_ITEM,
	FiltersRow = PERSONALIZED_RECOMMENDATIONS.FILTERS_SETTINGS_ROW
}

local function openSettings(p2, p3, p4)
	module4(p4, v5[p3])
	module.openAccountSettings(module.Page.PersonalizedRecommendations, {
		surfaceKey = module3[p2].accountSettingsSurfaceKey
	})
end

return openSettings
