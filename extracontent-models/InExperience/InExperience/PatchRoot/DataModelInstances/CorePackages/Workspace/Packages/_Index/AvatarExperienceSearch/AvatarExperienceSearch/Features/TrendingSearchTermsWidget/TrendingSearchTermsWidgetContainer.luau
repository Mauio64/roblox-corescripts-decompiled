local parent = script:FindFirstAncestor("AvatarExperienceSearch").Parent

local React = require(parent.React)

local TrendingSearchTermsWidget = require(script.Parent.TrendingSearchTermsWidget)
local useTrendingSearchTermsWidgetProps = require(script.Parent.useTrendingSearchTermsWidgetProps)

local function TrendingSearchTermsWidgetContainer(p)
	local v = useTrendingSearchTermsWidgetProps({ onSubmitSearch = p.onSubmitSearch })

	return React.createElement(TrendingSearchTermsWidget, {
		chips = v.chips,
		LayoutOrder = p.LayoutOrder
	})
end

return TrendingSearchTermsWidgetContainer
