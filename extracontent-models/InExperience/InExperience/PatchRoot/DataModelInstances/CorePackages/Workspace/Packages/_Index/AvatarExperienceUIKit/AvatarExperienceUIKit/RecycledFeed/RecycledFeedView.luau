local parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent

local React = require(parent.React)
local ViewRecycler = require(parent.ViewRecycler)

local RecycledFeedRowContext = require(script.Parent.RecycledFeedRowContext)
require(script.Parent.useRecycledFeedViewModel)

local function RecycledFeedView(props)
	local createElement = React.createElement
	local v = {
		Size = props.Size or UDim2.fromScale(1, 1),
		LayoutOrder = props.LayoutOrder,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = props.clipsDescendants
	}
	local uiPadding

	if props.horizontalPadding > 0 then
		uiPadding = React.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, props.horizontalPadding),
			PaddingRight = UDim.new(0, props.horizontalPadding)
		})
	end

	local createElement2 = React.createElement
	local provider = RecycledFeedRowContext.Provider
	local v2 = { value = props.rowContext }
	local list

	if props.layout then
		list = React.createElement(ViewRecycler.VirtualList, {
			data = props.data,
			layout = props.layout,
			axis = ViewRecycler.Axis.Y,
			itemType = props.itemType,
			overscan = props.overscan,
			listRef = props.listRef,
			scrollingFrameRef = props.scrollingFrameRef,
			scrollingFrameProps = props.scrollingFrameProps,
			onScrollOffsetChanged = props.onScrollOffsetChanged,
			onVisibleRangeChanged = props.onVisibleRangeChanged,
			onEndReached = props.onEndReached,
			endReachedThreshold = props.endReachedThreshold,
			tag = props.tag
		})
	end

	return createElement("Frame", v, {
		UIPadding = uiPadding,
		RowContext = createElement2(provider, v2, { List = list })
	})
end

return RecycledFeedView
