local module = require("@luauforge/deferred/hju")
local module2 = require("@luauforge/deferred/hjH")

local icon = module2.Icon
local iconName = module2.Enums.IconName
local iconSize = module2.Enums.IconSize
local text = module2.Text
local view = module2.View
local useTokens = module2.Hooks.useTokens

local function PersonalizedRecommendationsSettingsRowView(props)
	local v5 = useTokens()

	return module.createElement(
		view,
		{
			LayoutOrder = props.LayoutOrder,
			onActivated = props.onActivated,
			tag = "row align-y-center gap-medium size-full-0 auto-y padding-large",
			testId = "PersonalizedRecommendationsSettingsRow"
		},
		{
			Icon = module.createElement(icon, {
				LayoutOrder = 1,
				name = iconName.Gear,
				size = iconSize.Medium,
				style = v5.Color.Content.Emphasis,
				testId = "PersonalizedRecommendationsSettingsRowIcon"
			}),
			Label = module.createElement(text, {
				LayoutOrder = 2,
				Text = props.text,
				tag = "fill auto-xy text-title-large text-align-x-left text-truncate-end content-emphasis"
			}),
			Chevron = module.createElement(icon, {
				LayoutOrder = 3,
				name = iconName.ChevronLargeRight,
				size = iconSize.Medium,
				style = v5.Color.Content.Emphasis,
				testId = "PersonalizedRecommendationsSettingsRowChevron"
			})
		}
	)
end

return module.memo(PersonalizedRecommendationsSettingsRowView)
