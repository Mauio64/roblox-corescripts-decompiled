local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/Foundation")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/Localization").Hooks.useLocalization

local chipGroup = Foundation.ChipGroup
local chipGroupVariant = Foundation.Enums.ChipGroupVariant
local chipSize = Foundation.Enums.ChipSize
local text = Foundation.Text
local view = Foundation.View
local fFlagAXSearchTrendingChipLogging = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/AvatarExperienceFlags").FFlagAXSearchTrendingChipLogging

require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Features/TrendingSearchTermsWidget/useTrendingSearchTermsWidgetProps")

local v5 = { title = "Feature.Catalog.Label.Trending" }

local function TrendingSearchTermsWidget(p2)
	local v6 = useLocalization(v5)

	if p2.chips and #p2.chips ~= 0 then
		return React.createElement(view, {
			LayoutOrder = p2.LayoutOrder,
			tag = {
				["size-full-0 auto-y padding-y-small col gap-medium"] = true,
				clip = fFlagAXSearchTrendingChipLogging
			},
			testId = "TrendingSearchTermsWidget"
		}, {
			Title = React.createElement(text, {
				Text = v6.title,
				LayoutOrder = 1,
				tag = "size-full-0 auto-y text-heading-small text-align-x-left text-truncate-end content-emphasis",
				testId = "TrendingSearchTermsWidget--title"
			}),
			ChipGroup = React.createElement(chipGroup, {
				chips = p2.chips,
				size = chipSize.Medium,
				variant = chipGroupVariant.Row,
				LayoutOrder = 2,
				testId = "TrendingSearchTermsWidget--chips"
			})
		})
	end

	return nil
end

return TrendingSearchTermsWidget
