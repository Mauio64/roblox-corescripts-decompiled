local module = require("@luauforge/bundled/hrI")

require("@luauforge/bundled/hrG")
local module2 = require("@luauforge/bundled/hsl")

local module3 = require("@luauforge/bundled/hsm")

local function PersonalizedRecommendationsSettingsRowContainer(p2)
	local v5 = module3(p2.surface)

	return module.createElement(module2, {
		text = v5.text,
		onActivated = v5.onActivated,
		LayoutOrder = p2.LayoutOrder
	})
end

return PersonalizedRecommendationsSettingsRowContainer
