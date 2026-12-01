local parent = script:FindFirstAncestor("SponsoredTiles").Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace

local function SponsoredFootnoteLabel(props)
	local v = useTokens()
	local captionSmall = v.Typography.CaptionSmall
	local size_400 = v.Size.Size_400
	local fontFace = normalizeFontFace(captionSmall.Font)

	return React.createElement("TextLabel", {
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.new(1, 0, 0, size_400),
		BackgroundTransparency = 1,
		LayoutOrder = props.layoutOrder,
		Text = props.text,
		TextSize = captionSmall.FontSize,
		LineHeight = size_400 / captionSmall.FontSize,
		FontFace = Font.new(fontFace.Family, Enum.FontWeight.Regular, fontFace.Style),
		TextColor3 = props.textColor or v.DarkMode.Content.Muted.Color3,
		TextXAlignment = props.textXAlignment or Enum.TextXAlignment.Left,
		TextWrapped = true,
		TextTruncate = Enum.TextTruncate.SplitWord
	}, {
		UISizeConstraint = React.createElement("UISizeConstraint", {
			MaxSize = Vector2.new(props.maxWidth or 1e999, size_400 * 2)
		})
	})
end

return SponsoredFootnoteLabel
