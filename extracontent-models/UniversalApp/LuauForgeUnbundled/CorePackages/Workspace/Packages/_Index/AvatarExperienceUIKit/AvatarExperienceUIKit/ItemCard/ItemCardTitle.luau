local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceUIKit/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceUIKit/Foundation")
local text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local useTextSizeOffset = Foundation.Hooks.useTextSizeOffset

local fFlagAXAddTextXAlignmentProp = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceUIKit/AvatarExperienceFlags").FFlagAXAddTextXAlignmentProp
local fFlagAXItemCardComponentsMemo = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceUIKit/AvatarExperienceFlags").FFlagAXItemCardComponentsMemo
local fFlagAXItemCardTitleMaxLines = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceUIKit/AvatarExperienceFlags").FFlagAXItemCardTitleMaxLines

local function ItemCardTitle(props)
	local v5 = useTokens()

	local v6 = nil
	local v7, maxLines

	if fFlagAXItemCardTitleMaxLines then
		local v8 = useTextSizeOffset()
		v7 = if props.titleTextSize then props.titleTextSize else v5.Typography.TitleMedium

		maxLines = props.maxLines

		if maxLines then
			local v9 = ((v7.FontSize or 0) + v8) * (v7.LineHeight or 1)
			v6 = React.createElement("UISizeConstraint", {
				MaxSize = Vector2.new(1e999, (math.ceil(v9 * maxLines)))
			})
		end
	end

	local createElement = React.createElement
	local v10 = {
		textStyle = v5.Color.Content.Emphasis,
		fontStyle = 0,
		LayoutOrder = 0,
		Text = 0,
		TextXAlignment = 0,
		Size = 0,
		AutomaticSize = 0,
		TextWrapped = 0,
		TextTruncate = 0
	}

	if not (fFlagAXItemCardTitleMaxLines and props.maxLines) then
		v7 = if props.titleTextSize then props.titleTextSize else v5.Typography.TitleMedium
	end

	v10.fontStyle = v7

	v10.LayoutOrder = props.LayoutOrder
	v10.Text = props.title
	local v11 = if fFlagAXAddTextXAlignmentProp and props.TextXAlignment then props.TextXAlignment else Enum.TextXAlignment.Left
	v10.TextXAlignment = v11

	v10.Size = UDim2.fromScale(1, 0)
	v10.AutomaticSize = Enum.AutomaticSize.Y
	v10.TextWrapped = maxLines and true or nil
	v10.TextTruncate = Enum.TextTruncate.SplitWord
	return createElement(text, v10, fFlagAXItemCardTitleMaxLines and { MaxLines = v6 } or nil)
end

if fFlagAXItemCardComponentsMemo then
	return (React.memo(ItemCardTitle))
end

return ItemCardTitle
