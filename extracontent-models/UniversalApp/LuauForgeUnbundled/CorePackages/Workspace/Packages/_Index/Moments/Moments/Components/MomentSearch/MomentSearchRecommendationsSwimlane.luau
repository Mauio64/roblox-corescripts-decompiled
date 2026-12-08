local CollectionViews = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/CollectionViews")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")

local usePreferredInput = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Hooks/usePreferredInput")

local scrollView = Foundation.ScrollView
local view = Foundation.View
local enums = Foundation.Enums
local carouselScrollButtons = CollectionViews.CarouselScrollButtons

local function updateScrollAvailability(data): (boolean, boolean)
	local v5 = math.max(0, data.AbsoluteCanvasSize.X - data.AbsoluteWindowSize.X)
	return data.CanvasPosition.X > 1, v5 > 1 and data.CanvasPosition.X < v5 - 1
end

local function MomentSearchRecommendationsSwimlane(props)
	local v5 = Foundation.Hooks.useTokens()
	local v6 = usePreferredInput() == Enum.PreferredInput.KeyboardAndMouse
	local ref = React.useRef(nil)
	local state, setState = React.useState(false)
	local state2, setState2 = React.useState(false)

	local v7 = React.useCallback(function()
		local current = ref.current

		if v6 and current ~= nil then
			local v8 = math.max(0, current.AbsoluteCanvasSize.X - current.AbsoluteWindowSize.X)
			local v9 = current.CanvasPosition.X > 1
			local v10 = v8 > 1 and current.CanvasPosition.X < v8 - 1

			setState(v9)
			setState2(v10)
		else
			setState(false)
			setState2(false)
		end
	end, { v6 })

	local v8 = React.useCallback(function()
		local current = ref.current

		if current == nil then
			return
		end

		local v9 = math.max(1, current.AbsoluteWindowSize.X * 0.85)
		current.CanvasPosition = Vector2.new(
			math.max(0, current.CanvasPosition.X - v9),
			current.CanvasPosition.Y
		)
		v7()
	end, { v7 })

	local v9 = React.useCallback(function()
		local current = ref.current

		if current == nil then
			return
		end

		local v10 = math.max(1, current.AbsoluteWindowSize.X * 0.85)
		local v11 = math.max(0, current.AbsoluteCanvasSize.X - current.AbsoluteWindowSize.X)
		current.CanvasPosition = Vector2.new(
			math.min(v11, current.CanvasPosition.X + v10),
			current.CanvasPosition.Y
		)

		v7()
	end, { v7 })

	React.useEffect(function()
		v7()
	end, { v7, props.children })

	local createElement = React.createElement
	local v11 = {
		LayoutOrder = props.LayoutOrder,
		Size = UDim2.new(1, 0, 0, 200),
		testId = "--moments-search-recommended-swimlane"
	}

	local v12 = {
		Scroll = React.createElement(scrollView, {
			tag = "size-full",
			scrollingFrameRef = ref,
			onAbsoluteSizeChanged = function(p2)
				v7()
			end,
			onAbsoluteCanvasSizeChanged = function(p2)
				v7()
			end,
			onCanvasPositionChanged = function(p2)
				v7()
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
				scrollBarVisibility = enums.Visibility.None
			}
		}, props.children),
		ScrollButtons = 0
	}

	local v13 = if v6 then React.createElement(carouselScrollButtons, {
		handleScrollLeft = v8,
		handleScrollRight = v9,
		leftScrollingEnabled = state,
		rightScrollingEnabled = state2,
		ZIndex = 10,
		Size = UDim2.fromScale(1, 1),
		buttonOffsetFromEdge = v5.Size.Size_200
	}) else nil
	v12.ScrollButtons = v13
	return createElement(view, v11, v12)
end

return MomentSearchRecommendationsSwimlane
