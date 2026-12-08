local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local CollectionViews = require(parent.CollectionViews)
local Foundation = require(parent.Foundation)
local React = require(parent.React)

local usePreferredInput = require(Moments.Hooks.usePreferredInput)

local ScrollView = Foundation.ScrollView
local View = Foundation.View
local Enums = Foundation.Enums
local CarouselScrollButtons = CollectionViews.CarouselScrollButtons

local function updateScrollAvailability(current): (boolean, boolean) -- 1 equivalent call inferred from this helper
	local v = math.max(0, current.AbsoluteCanvasSize.X - current.AbsoluteWindowSize.X)
	return current.CanvasPosition.X > 1, v > 1 and current.CanvasPosition.X < v - 1
end

local function MomentSearchRecommendationsSwimlane(props)
	local v = Foundation.Hooks.useTokens()
	local v2 = usePreferredInput() == Enum.PreferredInput.KeyboardAndMouse
	local ref = React.useRef(nil)
	local state, setState = React.useState(false)
	local state2, setState2 = React.useState(false)

	local v3 = React.useCallback(function()
		local current = ref.current

		if v2 and current ~= nil then
			local v3, v4 = updateScrollAvailability(current) -- inferred equivalent call
			setState(v3)
			setState2(v4)
		else
			setState(false)
			setState2(false)
		end
	end, { v2 })

	local handleScrollLeft = React.useCallback(function()
		local current = ref.current

		if current == nil then
			return
		end

		local v4 = math.max(1, current.AbsoluteWindowSize.X * 0.85)
		current.CanvasPosition = Vector2.new(math.max(0, current.CanvasPosition.X - v4), current.CanvasPosition.Y)
		v3()
	end, { v3 })

	local handleScrollRight = React.useCallback(function()
		local current = ref.current

		if current == nil then
			return
		end

		local v4 = math.max(1, current.AbsoluteWindowSize.X * 0.85)
		local v5 = math.max(0, current.AbsoluteCanvasSize.X - current.AbsoluteWindowSize.X)
		current.CanvasPosition = Vector2.new(math.min(v5, current.CanvasPosition.X + v4), current.CanvasPosition.Y)

		v3()
	end, { v3 })

	React.useEffect(function()
		v3()
	end, { v3, props.children })

	local createElement = React.createElement
	local v4 = {
		LayoutOrder = props.LayoutOrder,
		Size = UDim2.new(1, 0, 0, 200),
		testId = "--moments-search-recommended-swimlane"
	}

	local v5 = {
		Scroll = React.createElement(ScrollView, {
			tag = "size-full",
			scrollingFrameRef = ref,
			onAbsoluteSizeChanged = function(_)
				v3()
			end,
			onAbsoluteCanvasSizeChanged = function(_)
				v3()
			end,
			onCanvasPositionChanged = function(_)
				v3()
			end,
			layout = {
				FillDirection = Enum.FillDirection.Horizontal,
				Padding = props.gap,
				SortOrder = Enum.SortOrder.LayoutOrder
			},
			scroll = {
				AutomaticCanvasSize = Enum.AutomaticSize.X,
				CanvasSize = UDim2.new(),
				ScrollingDirection = Enum.ScrollingDirection.X,
				scrollBarVisibility = Enums.Visibility.None
			}
		}, props.children),
		ScrollButtons = 0
	}
	local scrollButtons

	if v2 then
		scrollButtons = React.createElement(CarouselScrollButtons, {
			handleScrollLeft = handleScrollLeft,
			handleScrollRight = handleScrollRight,
			leftScrollingEnabled = state,
			rightScrollingEnabled = state2,
			ZIndex = 10,
			Size = UDim2.fromScale(1, 1),
			buttonOffsetFromEdge = v.Size.Size_200
		})
	end

	v5.ScrollButtons = scrollButtons
	return createElement(View, v4, v5)
end

return MomentSearchRecommendationsSwimlane
