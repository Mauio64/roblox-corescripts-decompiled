local parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent

local React = require(parent.React)

require(script.Parent.useRecycledFeedRowViewModel)

local function RecycledFeedRowView(props)
	return React.createElement("Frame", {
		Name = props.name,
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = props.layoutOrder,
		ref = props.frameRef
	}, { Row = props.content })
end

return RecycledFeedRowView
