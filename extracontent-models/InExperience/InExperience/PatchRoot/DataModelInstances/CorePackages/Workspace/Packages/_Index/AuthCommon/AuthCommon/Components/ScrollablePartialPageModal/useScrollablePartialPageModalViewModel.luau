local parent = script:FindFirstAncestor("AuthCommon").Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local UserInputService = game:GetService("UserInputService")

require(script.Parent.ScrollablePartialPageModalView)
local getMaxMiddleHeight = require(script.Parent.getMaxMiddleHeight)
local getMaxMiddleHeight2 = getMaxMiddleHeight.getMaxMiddleHeight

local function useScrollablePartialPageModalViewModel(data)
	local state, setState = React.useState(nil)
	local onContentSizeChanged = React.useCallback(function(p)
		setState(p.AbsoluteSize.Y)
	end, {})

	local state2, setState2 = React.useState(nil)
	local onHostSizeChanged = React.useCallback(function(p)
		local v

		if p.AbsoluteSize.Y > 0 then
			v = p.AbsoluteSize.Y
		end

		setState2(v)
	end, {})

	local v = Foundation.Hooks.useTokens()
	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)

	local v2 = { screenSize = data.screenSize, buttonStackProps = data.buttonStackProps }
	local maxMiddleHeight = getMaxMiddleHeight2(v2, state2)

	local position = data.position
	local v3

	if position == nil or data.anchorPoint == nil then
		v3 = false
	else
		v3 = data.anchorPoint.Y == 1
	end

	if position and v3 then
		state2 = position.Y.Scale * (state2 or data.screenSize.Y) + position.Y.Offset
	end

	local visibleHeight

	if state == nil then
		visibleHeight = nil
	else
		visibleHeight = math.min(state, getMaxMiddleHeight2(v2, state2))
	end

	local isCapped

	if visibleHeight == nil or state == nil then
		isCapped = false
	else
		isCapped = visibleHeight < state
	end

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

		if not (v3 and isCapped and visibleHeight and state) then
			return
		end

		if not (current and current2 and focusedTextBox and focusedTextBox:IsDescendantOf(current2)) then
			return
		end

		local v4 = focusedTextBox

		while v4.Parent and v4.Parent ~= current2 and v4.Parent.Parent ~= current2 and v4.Parent:IsA("GuiObject") do
			v4 = v4.Parent
		end

		local v5 = focusedTextBox.AbsolutePosition.Y - current2.AbsolutePosition.Y
		local v6 = v5 + focusedTextBox.AbsoluteSize.Y
		local v7 = v4.AbsolutePosition.Y - current2.AbsolutePosition.Y
		local v8 = v7 + v4.AbsoluteSize.Y
		local v9 = current.CanvasPosition.Y

		if v9 + visibleHeight < v8 then
			v9 = math.min(v8 - visibleHeight, v5)
		elseif v7 < v9 then
			v9 = math.max(v7, v6 - visibleHeight)
		end

		current.CanvasPosition = Vector2.new(0, (math.clamp(v9, 0, state - visibleHeight)))
	end, { v3, isCapped, visibleHeight, state })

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
		visibleHeight = visibleHeight,
		contentHeight = state,
		isCapped = isCapped,
		scrollBarThickness = v.Size.Size_150,
		scrollBarColor = v.Color.Shift.Shift_400.Color3,
		scrollBarTransparency = v.Color.Shift.Shift_400.Transparency,
		scrollingFrameRef = ref,
		contentRef = ref2,
		onHostSizeChanged = onHostSizeChanged,
		onContentSizeChanged = onContentSizeChanged
	}
end

return useScrollablePartialPageModalViewModel
