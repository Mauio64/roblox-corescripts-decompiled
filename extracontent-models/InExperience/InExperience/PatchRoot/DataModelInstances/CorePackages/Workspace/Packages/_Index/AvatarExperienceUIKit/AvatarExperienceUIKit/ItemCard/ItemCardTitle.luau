local parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(parent.React)
local Foundation = require(parent.Foundation)
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local useTextSizeOffset = Foundation.Hooks.useTextSizeOffset

local AvatarExperienceFlags = require(parent.AvatarExperienceFlags)
local FFlagAXAddTextXAlignmentProp = AvatarExperienceFlags.FFlagAXAddTextXAlignmentProp
local AvatarExperienceFlags2 = require(parent.AvatarExperienceFlags)
local FFlagAXItemCardComponentsMemo = AvatarExperienceFlags2.FFlagAXItemCardComponentsMemo
local AvatarExperienceFlags3 = require(parent.AvatarExperienceFlags)
local FFlagAXItemCardTitleMaxLines = AvatarExperienceFlags3.FFlagAXItemCardTitleMaxLines

local function ItemCardTitle(props)
	local v = useTokens()

	local maxLines2 = nil
	local fontStyle, maxLines

	if FFlagAXItemCardTitleMaxLines then
		local v2 = useTextSizeOffset()

		if props.titleTextSize then
			fontStyle = props.titleTextSize
		else
			fontStyle = v.Typography.TitleMedium
		end

		maxLines = props.maxLines

		if maxLines then
			local v3 = ((fontStyle.FontSize or 0) + v2) * (fontStyle.LineHeight or 1)
			maxLines2 = React.createElement("UISizeConstraint", {
				MaxSize = Vector2.new(1e999, (math.ceil(v3 * maxLines)))
			})
		end
	end

	local createElement = React.createElement
	local v2 = {
		textStyle = v.Color.Content.Emphasis,
		fontStyle = 0,
		LayoutOrder = 0,
		Text = 0,
		TextXAlignment = 0,
		Size = 0,
		AutomaticSize = 0,
		TextWrapped = 0,
		TextTruncate = 0
	}

	if not (FFlagAXItemCardTitleMaxLines and props.maxLines) then
		if props.titleTextSize then
			fontStyle = props.titleTextSize
		else
			fontStyle = v.Typography.TitleMedium
		end
	end

	v2.fontStyle = fontStyle

	v2.LayoutOrder = props.LayoutOrder
	v2.Text = props.title
	local textXAlignment

	if FFlagAXAddTextXAlignmentProp and props.TextXAlignment then
		textXAlignment = props.TextXAlignment
	else
		textXAlignment = Enum.TextXAlignment.Left
	end

	v2.TextXAlignment = textXAlignment

	v2.Size = UDim2.fromScale(1, 0)
	v2.AutomaticSize = Enum.AutomaticSize.Y
	v2.TextWrapped = maxLines and true or nil
	v2.TextTruncate = Enum.TextTruncate.SplitWord
	return createElement(Text, v2, FFlagAXItemCardTitleMaxLines and { MaxLines = maxLines2 } or nil)
end

if FFlagAXItemCardComponentsMemo then
	return (React.memo(ItemCardTitle))
end

return ItemCardTitle
