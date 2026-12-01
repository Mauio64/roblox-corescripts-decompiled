local module = require("@luauforge/deferred/hju")
local module2 = require("@luauforge/deferred/hjH")

require("@luauforge/deferred/hjs")

local module3 = require("@luauforge/deferred/hjI")

local text = module2.Text
local view = module2.View

local function PersonalizedRecommendationsHeader(props)
	return module.createElement(
		view,
		{
			LayoutOrder = props.LayoutOrder,
			tag = "row align-y-center gap-small size-full-0 auto-y",
			testId = "PersonalizedRecommendationsHeader"
		},
		{
			Title = module.createElement(text, {
				LayoutOrder = 1,
				Text = props.title,
				tag = "fill auto-xy text-heading-small text-align-x-left text-truncate-end content-emphasis"
			}),
			Menu = module.createElement(module3, {
				surface = props.surface,
				LayoutOrder = 2
			})
		}
	)
end

return PersonalizedRecommendationsHeader
