local Foundation = script:FindFirstAncestor("Foundation")
local parent = Foundation.Parent

local Dash = require(parent.Dash)
local React = require(parent.React)

local Breakpoint = require(Foundation.Enums.Breakpoint)
local BreakpointConfig = require(Foundation.Utility.Responsive.BreakpointConfig)
local Divider = require(Foundation.Components.Divider)
local NavigationBarActiveIndicator = require(script.Parent.NavigationBarActiveIndicator)
local NavigationBarTab = require(script.Parent.NavigationBarTab)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)
require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

local width = BreakpointConfig.widths[Breakpoint.Small]

local v = { isDocked = true, hasLabels = true, testId = "--foundation-navigation-bar" }

local function NavigationBar(p, ref4)
	local v2 = withDefaults(p, v)

	local state, setState = React.useState(v2.defaultActiveItemId or Dash.get(v2.items, { 1, "id" }))

	if v2.activeItemId ~= nil then
		state = v2.activeItemId
	end

	local onActivated = React.useCallback(function(p2)
		setState(p2)

		if v2.onActivated then
			v2.onActivated(p2)
		end
	end, { v2.onActivated })

	local v3 = useTokens()
	local isCapsule = not v2.isDocked
	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)
	local ref3 = React.useRef({})
	local tabRefs = React.useMemo(function()
		local current = ref3.current

		for _, item in v2.items do
			if not current[item.id] then
				current[item.id] = React.createRef()
			end
		end

		return current
	end, { v2.items })

	local some = Dash.some(v2.items, function(p2): boolean
		return p2.id == state
	end)
	local containerRef

	if isCapsule then
		containerRef = ref2
	else
		containerRef = ref4 or ref
	end

	local element = React.createElement(NavigationBarActiveIndicator, {
		activeItemId = state,
		isVisible = some,
		isCapsule = isCapsule,
		containerRef = containerRef,
		tabRefs = tabRefs,
		items = v2.items,
		hasLabels = v2.hasLabels,
		testId = `{v2.testId}--active-indicator`
	})

	local mapped = Dash.map(v2.items, function(p2, layoutOrder)
		return React.createElement(NavigationBarTab, {
			key = tostring(p2.id),
			item = p2,
			isActive = p2.id == state,
			hasLabel = v2.hasLabels,
			isCapsule = isCapsule,
			onActivated = onActivated,
			LayoutOrder = layoutOrder,
			ref = tabRefs[p2.id],
			testId = `{v2.testId}--item-{p2.id}`
		})
	end)

	if isCapsule then
		return React.createElement(
			View,
			withCommonProps(v2, { tag = "size-full-0 auto-y margin-x-small", ref = ref4 }),
			{
				Capsule = React.createElement(View, {
					tag = "position-top-center anchor-top-center size-full-0 auto-y padding-x-medium padding-y-xsmall stroke-standard stroke-default radius-circle bg-over-media-100",
					sizeConstraint = { MaxSize = Vector2.new(width, 1e999) },
					onActivated = Dash.noop,
					stateLayer = { affordance = StateLayerAffordance.None },
					selection = { Selectable = false },
					testId = `{v2.testId}--capsule`
				}, {
					ActiveIndicator = element,
					Tabs = React.createElement(View, {
						tag = "size-full-0 auto-y",
						layout = {
							FillDirection = Enum.FillDirection.Horizontal,
							Padding = UDim.new(0, v3.Size.Size_150),
							SortOrder = Enum.SortOrder.LayoutOrder
						},
						ref = ref2,
						ZIndex = 2,
						testId = `{v2.testId}--tabs`
					}, mapped)
				})
			}
		)
	end

	return React.createElement(View, withCommonProps(v2, {
		tag = "size-full-0 auto-y",
		backgroundStyle = v3.Color.Common.NavigationBar,
		onActivated = Dash.noop,
		stateLayer = { affordance = StateLayerAffordance.None },
		selection = { Selectable = false },
		ref = ref4 or ref
	}), {
		ActiveIndicator = element,
		Divider = React.createElement(Divider, { testId = `{v2.testId}--divider` }),
		Tabs = React.createElement(View, {
			tag = "row gap-small position-top-center anchor-top-center size-full-0 auto-y margin-x-small",
			sizeConstraint = { MaxSize = Vector2.new(width, 1e999) },
			ZIndex = 2,
			testId = `{v2.testId}--tabs`
		}, mapped)
	})
end

return React.memo(React.forwardRef(NavigationBar))
