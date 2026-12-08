local parent = script:FindFirstAncestor("AvatarExperienceSearch").Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization

local ChipGroup = Foundation.ChipGroup
local ChipGroupVariant = Foundation.Enums.ChipGroupVariant
local ChipSize = Foundation.Enums.ChipSize
local Text = Foundation.Text
local View = Foundation.View
local AvatarExperienceFlags = require(parent.AvatarExperienceFlags)
local FFlagAXSearchTrendingChipLogging = AvatarExperienceFlags.FFlagAXSearchTrendingChipLogging

require(script.Parent.useTrendingSearchTermsWidgetProps)

local v = { title = "Feature.Catalog.Label.Trending" }

local function TrendingSearchTermsWidget(p)
	local v2 = useLocalization(v)

	if p.chips and #p.chips ~= 0 then
		return React.createElement(View, {
			LayoutOrder = p.LayoutOrder,
			tag = {
				["size-full-0 auto-y padding-y-small col gap-medium"] = true,
				clip = FFlagAXSearchTrendingChipLogging
			},
			testId = "TrendingSearchTermsWidget"
		}, {
			Title = React.createElement(Text, {
				Text = v2.title,
				LayoutOrder = 1,
				tag = "size-full-0 auto-y text-heading-small text-align-x-left text-truncate-end content-emphasis",
				testId = "TrendingSearchTermsWidget--title"
			}),
			ChipGroup = React.createElement(ChipGroup, {
				chips = p.chips,
				size = ChipSize.Medium,
				variant = ChipGroupVariant.Row,
				LayoutOrder = 2,
				testId = "TrendingSearchTermsWidget--chips"
			})
		})
	end

	return nil
end

return TrendingSearchTermsWidget
