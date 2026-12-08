local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/React")

local TrendingSearchTermsWidget = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Features/TrendingSearchTermsWidget/TrendingSearchTermsWidget")
local useTrendingSearchTermsWidgetProps = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Features/TrendingSearchTermsWidget/useTrendingSearchTermsWidgetProps")

local function TrendingSearchTermsWidgetContainer(p2)
	local v5 = useTrendingSearchTermsWidgetProps({ onSubmitSearch = p2.onSubmitSearch })

	return React.createElement(TrendingSearchTermsWidget, {
		chips = v5.chips,
		LayoutOrder = p2.LayoutOrder
	})
end

return TrendingSearchTermsWidgetContainer
