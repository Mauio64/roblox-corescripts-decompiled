local parent = script:FindFirstAncestor("Moments").Parent
local React = require(parent.React)

local function SwipeableToastView(props)
	return React.createElement("ScrollingFrame", {
		[React.Tag] = "data-testid=SwipeableToastView",
		ref = props.scrollerRef,
		Position = props.scrollerPosition,
		Size = props.scrollerSize,
		CanvasSize = props.canvasSize,
		ScrollingEnabled = props.scrollingEnabled,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ElasticBehavior = Enum.ElasticBehavior.Never,
		ScrollBarThickness = 0,
		ClipsDescendants = false,
		Selectable = false,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = props.ZIndex,
		[React.Change.CanvasPosition] = props.onCanvasPositionChanged
	}, {
		Card = React.createElement("Frame", {
			[React.Tag] = "data-testid=SwipeableToastCard",
			Position = props.cardPosition,
			Size = UDim2.fromOffset(props.cardWidth, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			Visible = props.cardVisible,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			[React.Change.AbsoluteSize] = props.onCardSizeChanged
		}, { Content = props.card })
	})
end

return SwipeableToastView
