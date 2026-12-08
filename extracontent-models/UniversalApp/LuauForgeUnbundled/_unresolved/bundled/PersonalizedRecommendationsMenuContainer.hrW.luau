local module = require("@luauforge/bundled/hrI")

require("@luauforge/bundled/hrG")
local module2 = require("@luauforge/bundled/hrX")
local module3 = require("@luauforge/bundled/hrZ")

local function PersonalizedRecommendationsMenuContainer(p2)
	local v5 = module3(p2.surface)

	return module.createElement(module2, {
		menuKey = v5.menuKey,
		menuItems = v5.menuItems,
		setFocusRef = v5.setFocusRef,
		anchorRef = v5.anchorRef,
		onMenuOpenChanged = v5.onMenuOpenChanged,
		LayoutOrder = p2.LayoutOrder
	})
end

return PersonalizedRecommendationsMenuContainer
