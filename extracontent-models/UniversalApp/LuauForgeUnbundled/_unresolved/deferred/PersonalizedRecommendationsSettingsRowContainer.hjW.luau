local module = require("@luauforge/deferred/hju")

require("@luauforge/deferred/hjs")
local module2 = require("@luauforge/deferred/hjX")

local module3 = require("@luauforge/deferred/hjY")

local function PersonalizedRecommendationsSettingsRowContainer(p2)
	local v5 = module3(p2.surface)

	return module.createElement(module2, {
		text = v5.text,
		onActivated = v5.onActivated,
		LayoutOrder = p2.LayoutOrder
	})
end

return PersonalizedRecommendationsSettingsRowContainer
