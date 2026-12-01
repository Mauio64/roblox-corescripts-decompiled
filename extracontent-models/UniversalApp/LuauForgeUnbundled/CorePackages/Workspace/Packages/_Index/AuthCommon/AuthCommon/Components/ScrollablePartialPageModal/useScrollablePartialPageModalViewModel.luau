local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AuthCommon/Foundation")
local UserInputService = game:GetService("UserInputService")

require("@game/CorePackages/Workspace/Packages/_Index/AuthCommon/AuthCommon/Components/ScrollablePartialPageModal/ScrollablePartialPageModalView")
local getMaxMiddleHeight = require("@game/CorePackages/Workspace/Packages/_Index/AuthCommon/AuthCommon/Components/ScrollablePartialPageModal/getMaxMiddleHeight").getMaxMiddleHeight

local function useScrollablePartialPageModalViewModel(data)
	local state, setState = React.useState(nil)
	local v5 = React.useCallback(function(p2)
		setState(p2.AbsoluteSize.Y)
	end, {})

	local state2, setState2 = React.useState(nil)
	local v6 = React.useCallback(function(p2)
		local v8 = if p2.AbsoluteSize.Y > 0 then p2.AbsoluteSize.Y else nil
		setState2(v8)
	end, {})

	local v7 = Foundation.Hooks.useTokens()
	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)

	local v8 = {
		screenSize = data.screenSize,
		buttonStackProps = data.buttonStackProps
	}
	local maxMiddleHeight = getMaxMiddleHeight(v8, state2)

	local position = data.position
	local v9 = not (position == nil or data.anchorPoint == nil) and data.anchorPoint.Y == 1

	if position and v9 then
		state2 = position.Y.Scale * (state2 or data.screenSize.Y) + position.Y.Offset
	end

	local v10 = if state ~= nil then math.min(state, getMaxMiddleHeight(v8, state2)) else nil
	local v11 = not (v10 == nil or state == nil) and v10 < state

	local onMaxMiddleHeightChanged = data.onMaxMiddleHeightChanged
	React.useEffect(function()
		if onMaxMiddleHeightChanged then
			onMaxMiddleHeightChanged(maxMiddleHeight)
		end
	end, { maxMiddleHeight, onMaxMiddleHeightChanged })

	React.useEffect(function()
		local current = ref.current
		local current2 = ref2.current
		local focusedTextBox = UserInputService:GetFocusedTextBox()

		if not (v9 and v11 and v10 and state) then
			return
		end

		if not (current and current2 and focusedTextBox and focusedTextBox:IsDescendantOf(current2)) then
			return
		end

		local v12 = focusedTextBox

		while
			v12.Parent
			and v12.Parent ~= current2
			and v12.Parent.Parent ~= current2
			and v12.Parent:IsA("GuiObject")
		do
			v12 = v12.Parent
		end

		local v13 = focusedTextBox.AbsolutePosition.Y - current2.AbsolutePosition.Y
		local v14 = v13 + focusedTextBox.AbsoluteSize.Y
		local v15 = v12.AbsolutePosition.Y - current2.AbsolutePosition.Y
		local v16 = v15 + v12.AbsoluteSize.Y
		local v17 = current.CanvasPosition.Y

		if v17 + v10 < v16 then
			v17 = math.min(v16 - v10, v13)
		elseif v15 < v17 then
			v17 = math.max(v15, v14 - v10)
		end

		current.CanvasPosition = Vector2.new(0, (math.clamp(v17, 0, state - v10)))
	end, { v9, v11, v10, state })

	local scrollResetKey = data.scrollResetKey or data.title
	React.useEffect(function()
		local current = ref.current

		if current then
			current.CanvasPosition = Vector2.zero
		end
	end, { scrollResetKey })

	local clone = table.clone(data)
	clone.children = nil
	clone.onMaxMiddleHeightChanged = nil
	clone.scrollResetKey = nil

	return {
		modalProps = clone,
		children = data.children,
		visibleHeight = v10,
		contentHeight = state,
		isCapped = v11,
		scrollBarThickness = v7.Size.Size_150,
		scrollBarColor = v7.Color.Shift.Shift_400.Color3,
		scrollBarTransparency = v7.Color.Shift.Shift_400.Transparency,
		scrollingFrameRef = ref,
		contentRef = ref2,
		onHostSizeChanged = v6,
		onContentSizeChanged = v5
	}
end

return useScrollablePartialPageModalViewModel
