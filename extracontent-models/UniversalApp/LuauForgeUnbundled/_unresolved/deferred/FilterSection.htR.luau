local CorePackages = game:GetService("CorePackages")

local Dash = require(CorePackages.Packages.Dash)
local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Foundation = require(CorePackages.Packages.Foundation)
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local useStyle = UIBlox.Core.Style.useStyle

local module = require("@luauforge/deferred/hkb")

local fFlagAXPersonalizedRecommendationsMenu = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXPersonalizedRecommendationsMenu

local udim = UDim.new(0, 12)

local function FilterSection(props)
	local v5 = useStyle()
	local theme = v5.Theme
	local font = v5.Font

	local createElement = React.createElement
	local v7 = {
		Size = props.Size,
		AutomaticSize = 0,
		LayoutOrder = 0,
		BackgroundTransparency = 1,
		BorderSizePixel = 0
	}
	local v8 = if module() then props.AutomaticSize else nil
	v7.AutomaticSize = v8
	local v9 = if fFlagAXPersonalizedRecommendationsMenu then props.LayoutOrder else nil
	v7.LayoutOrder = v9

	local v10 = {
		Layout = React.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Vertical,
			Padding = udim
		}),
		Padding = React.createElement("UIPadding", {
			PaddingTop = udim,
			PaddingBottom = udim,
			PaddingLeft = udim,
			PaddingRight = udim
		}),
		Title = 0,
		Content = 0
	}

	local v11 = if not (fFlagAXPersonalizedRecommendationsMenu and not props.title) then React.createElement("TextLabel", {
		LayoutOrder = 1,
		BackgroundTransparency = 1,
		AutomaticSize = Enum.AutomaticSize.XY,
		FontFace = normalizeFontFace(v5.Tokens.Typography.HeadingSmall.Font),
		TextSize = font.Header1.RelativeSize * font.BaseSize,
		Text = props.title,
		TextColor3 = theme.TextEmphasis.Color,
		TextTransparency = theme.TextEmphasis.Transparency
	}) else nil
	v10.Title = v11

	local createElement2 = React.createElement

	local v13 = {
		LayoutOrder = 2,
		Size = props.contentSize,
		AutomaticSize = 0,
		BackgroundTransparency = 0,
		BackgroundColor3 = 0,
		BorderSizePixel = 0
	}
	local v14 = if module() then props.AutomaticSize else nil
	v13.AutomaticSize = v14
	v13.BackgroundTransparency = theme.PlaceHolder.Transparency
	v13.BackgroundColor3 = theme.PlaceHolder.Color
	v10.Content = createElement2("Frame", v13, Dash.join({
		Layout = React.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Vertical
		}),
		UICorner = React.createElement("UICorner", { CornerRadius = UDim.new(0, 8) })
	}, props.children))
	return createElement("Frame", v7, v10)
end

return FilterSection
