local module = require("@luauforge/bundled/hrI")
local module2 = require("@luauforge/bundled/hrY")
local view = require("@luauforge/bundled/hrV").View

local function PersonalizedRecommendationsMenuView(props)
	return module.createElement(
		view,
		{
			LayoutOrder = props.LayoutOrder,
			tag = "auto-xy",
			testId = "PersonalizedRecommendationsMenu",
			ref = props.anchorRef
		},
		{
			OverflowMenu = module.createElement(module2.OverflowMenu, {
				menuKey = props.menuKey,
				menuItems = props.menuItems,
				setFocusRef = props.setFocusRef,
				onMenuOpenChanged = props.onMenuOpenChanged,
				hasOverflowButton = true,
				shouldShowAnchor = true,
				buttonTag = "auto-xy"
			})
		}
	)
end

return module.memo(PersonalizedRecommendationsMenuView)
