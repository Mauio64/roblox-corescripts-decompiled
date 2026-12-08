local parent = script:FindFirstAncestor("AvatarExperienceSearch").Parent

local React = require(parent.React)
local UIBlox = require(parent.UIBlox)

local Style = require(parent.Style)
local useDesignTokens = Style.useDesignTokens
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization

local StyledTextLabel = UIBlox.App.Text.StyledTextLabel

local v = { emptyStateText = "Feature.Catalog.Search.LandingPage.Empty" }

local function mapTokens(p)
	return {
		backgroundColor = p.Color.Surface.Surface_0.Color3,
		backgroundTransparency = p.Color.Surface.Surface_0.Transparency,
		textColorGroup = p.Color.Content.Emphasis,
		textFontGroup = p.Typography.BodyLarge
	}
end

local function SearchEmptyState(p)
	local v2 = useLocalization(v)
	local v3 = useDesignTokens(mapTokens)

	local text = p.text or v2.emptyStateText

	return React.createElement(StyledTextLabel, {
		fontStyle = v3.textFontGroup,
		colorStyle = v3.textColorGroup,
		text = text,
		textTruncate = Enum.TextTruncate.AtEnd,
		textXAlignment = Enum.TextXAlignment.Center,
		textYAlignment = Enum.TextYAlignment.Center,
		automaticSize = Enum.AutomaticSize.XY,
		size = UDim2.fromScale(1, 1)
	})
end

return SearchEmptyState
