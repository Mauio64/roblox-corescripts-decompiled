local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SponsoredTiles/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/SponsoredTiles/Foundation")
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace

local function SponsoredFootnoteLabel(props)
	local v5 = useTokens()
	local captionSmall = v5.Typography.CaptionSmall
	local size_400 = v5.Size.Size_400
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
		TextColor3 = props.textColor or v5.DarkMode.Content.Muted.Color3,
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
