local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/React")
local UIBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/UIBlox")

local SCROLL_GAP = require("@game/CorePackages/Workspace/Packages/_Index/AuthCommon/AuthCommon/Components/ScrollablePartialPageModal/getMaxMiddleHeight").SCROLL_GAP

local partialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal

local function ScrollablePartialPageModalView(props)
	local v5 = { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1 }

	v5[React.Tag] = "data-testid=ScrollablePartialPageModalView"
	v5[React.Change.AbsoluteSize] = props.onHostSizeChanged

	local createElement = React.createElement
	local createElement2 = React.createElement
	local modalProps = props.modalProps

	local createElement3 = React.createElement
	local v11 = {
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
	local v12 = if props.visibleHeight == nil then Enum.AutomaticSize.Y else Enum.AutomaticSize.None
	v11.AutomaticSize = v12
	v11.CanvasSize = UDim2.new(0, 0, 0, props.contentHeight or 0)
	v11.ScrollingDirection = Enum.ScrollingDirection.Y
	v11.ScrollBarThickness = props.scrollBarThickness
	v11.ScrollBarImageColor3 = props.scrollBarColor
	v11.ScrollBarImageTransparency = props.scrollBarTransparency

	v11.ref = props.scrollingFrameRef
	local v9 = {
		ScrollingMiddle = createElement3("ScrollingFrame", v11, {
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

	local v14 = if props.isCapped then React.createElement("Frame", {
		LayoutOrder = 2,
		Size = UDim2.new(1, 0, 0, SCROLL_GAP),
		BackgroundTransparency = 1
	}) else nil
	v9.ScrollGap = v14
	return createElement("Frame", v5, {
		Modal = createElement2(partialPageModal, modalProps, v9)
	})
end

return ScrollablePartialPageModalView
