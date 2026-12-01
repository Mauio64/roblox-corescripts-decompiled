local module = require("@luauforge/deferred/hju")
local module2 = require("@luauforge/deferred/hjK")
local view = require("@luauforge/deferred/hjH").View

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
