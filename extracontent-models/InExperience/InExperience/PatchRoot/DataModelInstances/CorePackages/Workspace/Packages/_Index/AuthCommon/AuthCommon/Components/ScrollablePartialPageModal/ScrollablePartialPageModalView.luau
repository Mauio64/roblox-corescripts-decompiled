local parent = script:FindFirstAncestor("AuthCommon").Parent

local React = require(parent.React)
local UIBlox = require(parent.UIBlox)

local getMaxMiddleHeight = require(script.Parent.getMaxMiddleHeight)
local SCROLL_GAP = getMaxMiddleHeight.SCROLL_GAP

local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal

local function ScrollablePartialPageModalView(props)
	local v = { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1 }

	v[React.Tag] = "data-testid=ScrollablePartialPageModalView"
	v[React.Change.AbsoluteSize] = props.onHostSizeChanged

	local createElement = React.createElement
	local createElement2 = React.createElement
	local modalProps = props.modalProps

	local createElement3 = React.createElement
	local v2 = {
		LayoutOrder = 1,
		Size = UDim2.new(1, 0, 0, props.visibleHeight or 0),
		AutomaticSize = 0,
		CanvasSize = 0,
		ScrollingDirection = 0,
		ScrollBarThickness = 0,
		ScrollBarImageColor3 = 0,
		ScrollBarImageTransparency = 0,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Selectable = false,
		ref = 0
	}
	local automaticSize

	if props.visibleHeight == nil then
		automaticSize = Enum.AutomaticSize.Y
	else
		automaticSize = Enum.AutomaticSize.None
	end

	v2.AutomaticSize = automaticSize
	v2.CanvasSize = UDim2.new(0, 0, 0, props.contentHeight or 0)
	v2.ScrollingDirection = Enum.ScrollingDirection.Y
	v2.ScrollBarThickness = props.scrollBarThickness
	v2.ScrollBarImageColor3 = props.scrollBarColor
	v2.ScrollBarImageTransparency = props.scrollBarTransparency

	v2.ref = props.scrollingFrameRef
	local v3 = {
		ScrollingMiddle = createElement3("ScrollingFrame", v2, {
			Content = React.createElement("Frame", {
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				ref = props.contentRef,
				[React.Change.AbsoluteSize] = props.onContentSizeChanged
			}, props.children)
		}),
		ScrollGap = 0
	}
	local scrollGap

	if props.isCapped then
		scrollGap = React.createElement("Frame", {
			LayoutOrder = 2,
			Size = UDim2.new(1, 0, 0, SCROLL_GAP),
			BackgroundTransparency = 1
		})
	end

	v3.ScrollGap = scrollGap
	return createElement("Frame", v, {
		Modal = createElement2(PartialPageModal, modalProps, v3)
	})
end

return ScrollablePartialPageModalView
