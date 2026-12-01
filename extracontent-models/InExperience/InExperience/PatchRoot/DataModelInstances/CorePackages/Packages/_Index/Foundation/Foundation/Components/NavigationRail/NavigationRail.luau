local Foundation = script:FindFirstAncestor("Foundation")
local parent = Foundation.Parent

local React = require(parent.React)
local ReactOtter = require(parent.ReactOtter)

local Divider = require(Foundation.Components.Divider)
local NavigationRailItemContext = require(script.Parent.NavigationRailItem.NavigationRailItemContext)
local NavigationRailItem = require(script.Parent.NavigationRailItem)
local Orientation = require(Foundation.Enums.Orientation)
local ScrollView = require(Foundation.Components.ScrollView)
require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local Visibility = require(Foundation.Enums.Visibility)
local useNavigationRailVariants = require(script.Parent.useNavigationRailVariants)
local usePreferences = require(Foundation.Providers.Preferences.usePreferences)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

local v = {
	collapsedLabels = false,
	isCollapsed = false,
	stickyFooter = false,
	stickyHeader = false,
	testId = "--foundation-navigation-rail"
}

local function renderItems(props)
	local children = {}

	for k, item in props.items do
		children[tostring(item.id)] = React.createElement(NavigationRailItem, {
			text = item.text,
			icon = item.icon,
			selectedIcon = item.selectedIcon,
			indicator = item.indicator,
			hasDivider = item.hasDivider,
			sectionTitle = item.sectionTitle,
			isActive = item.id == props.activeItemId,
			isCollapsed = props.isCollapsed,
			collapsedLabels = props.collapsedLabels,
			id = item.id,
			onActivated = item.onActivated,
			onRailActivated = props.onActivated,
			LayoutOrder = k,
			testId = item.testId or `{props.testId}--item-{item.id}`
		})
	end

	return children
end

local function NavigationRail(p, ref2)
	local v2 = withDefaults(p, v)
	local v3 = useTokens()
	local v4 = usePreferences()
	local v5 = useNavigationRailVariants(v3, v2.isCollapsed)

	local navigationBar = v3.Color.Common.NavigationBar
	local width = v5.container.width
	local widths = v5.widths

	local state, setState = React.useState(false)

	local v6 = React.useCallback(function()
		setState(false)
	end, {})

	local railWidth, v7 = ReactOtter.useAnimatedBinding(width, v6)

	local ref = React.useRef(width)

	if ref.current ~= width then
		ref.current = width
		setState(true)
	end

	React.useEffect(function()
		if not v4.reducedMotion then
			v7(ReactOtter.ease(width, {
				easingStyle = v3.Ease.StandardOut,
				duration = v3.Time.Time_200
			}))

			return
		end

		v7((ReactOtter.instant(width)))
		setState(false)
	end, { width, v4.reducedMotion, v3.Ease.StandardOut, v3.Time.Time_200 })

	local isCollapsed = v2.isCollapsed and not state

	local collapseProgress = React.useMemo(function()
		return railWidth:map(function(p2: number)
			return 1 - math.clamp((p2 - widths.collapsed) / (widths.expanded - widths.collapsed), 0, 1)
		end)
	end, { railWidth, widths })

	local size = React.useMemo(function()
		return railWidth:map(function(p2: number)
			return UDim2.new(0, p2, 1, 0)
		end)
	end, { railWidth })

	local v8 = React.useMemo(function()
		local v8 = {
			backgroundStyle = navigationBar,
			collapseProgress = collapseProgress,
			heldWidth = 0,
			isResizing = 0,
			isTargetCollapsed = 0,
			railWidth = 0
		}
		local heldWidth

		if state and not v2.collapsedLabels then
			heldWidth = v5.items.heldWidth
		end

		v8.heldWidth = heldWidth
		v8.isResizing = state
		v8.isTargetCollapsed = v2.isCollapsed
		v8.railWidth = railWidth
		return v8
	end, {
		navigationBar,
		collapseProgress,
		state,
		v2.collapsedLabels,
		v5.items.heldWidth,
		v2.isCollapsed,
		railWidth
	})

	local v9, v10 = React.useBinding(0)

	local onAbsoluteWindowSizeChanged = React.useCallback(function(p2)
		v10(p2.AbsoluteWindowSize.Y)
	end, {})

	local size2 = React.useMemo(function()
		return v9:map(function(p2: number)
			return UDim2.new(1, 0, 0, p2)
		end)
	end, { v9 })
	local tag

	if v2.collapsedLabels then
		tag = v5.labeledList.tag
	else
		tag = v5.items.tag
	end

	local footerItems = v2.footerItems
	local footerItems2

	if not (footerItems == nil or not (#footerItems > 0)) then
		local createElement = React.createElement
		local tag2

		if v2.collapsedLabels then
			tag2 = v5.labeledList.tag
		else
			tag2 = v5.footerItems.tag
		end

		footerItems2 = createElement(
			View,
			{ tag = tag2, LayoutOrder = 2, testId = `{v2.testId}--footer-items` },
			renderItems({
				items = footerItems,
				activeItemId = v2.activeItemId,
				isCollapsed = isCollapsed,
				collapsedLabels = v2.collapsedLabels,
				onActivated = v2.onActivated,
				testId = v2.testId
			})
		)
	end

	local header

	if v2.header ~= nil then
		header = React.createElement(
			View,
			{ tag = v5.header.tag, LayoutOrder = 1, testId = `{v2.testId}--header` },
			v2.header
		)
	end

	local element = React.createElement(
		View,
		{ tag = tag, LayoutOrder = 2, testId = `{v2.testId}--items` },
		renderItems({
			items = v2.items,
			activeItemId = v2.activeItemId,
			isCollapsed = isCollapsed,
			collapsedLabels = v2.collapsedLabels,
			onActivated = v2.onActivated,
			testId = v2.testId
		})
	)
	local footer

	if not (v2.footer == nil and footerItems2 == nil) then
		local createElement = React.createElement
		local v11 = { tag = v5.block.tag, LayoutOrder = 3, testId = `{v2.testId}--footer-block` }
		local footer2

		if v2.footer ~= nil then
			footer2 = React.createElement(
				View,
				{ tag = v5.footerItems.tag, LayoutOrder = 1, testId = `{v2.testId}--footer` },
				v2.footer
			)
		end

		footer = createElement(View, v11, { Footer = footer2, FooterItems = footerItems2 })
	end

	local createElement = React.createElement

	local v11 = withCommonProps(v2, {
		tag = v5.container.tag,
		backgroundStyle = navigationBar,
		Size = size,
		selectionGroup = true,
		ref = ref2
	})

	local createElement2 = React.createElement
	local provider = NavigationRailItemContext.Provider
	local createElement3 = React.createElement
	local v12 = { tag = v5.content.tag }
	local header2

	if v2.stickyHeader then
		header2 = header
	end

	local createElement4 = React.createElement
	local v13 = {
		tag = v5.body.tag,
		LayoutOrder = 2,
		selection = { Selectable = false },
		scroll = 0,
		onAbsoluteWindowSizeChanged = 0,
		testId = 0
	}

	local scroll = {
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		CanvasSize = UDim2.fromScale(1, 0),
		ScrollingDirection = Enum.ScrollingDirection.Y,
		scrollBarVisibility = 0
	}
	local scrollBarVisibility

	if v2.isCollapsed then
		scrollBarVisibility = Visibility.None
	end

	scroll.scrollBarVisibility = scrollBarVisibility
	v13.scroll = scroll

	v13.onAbsoluteWindowSizeChanged = onAbsoluteWindowSizeChanged
	v13.testId = `{v2.testId}--body`

	local createElement5 = React.createElement
	local v14 = { tag = v5.column.tag, Size = size2, testId = `{v2.testId}--column` }

	local createElement6 = React.createElement
	local v15 = { tag = v5.block.tag, LayoutOrder = 1 }

	if v2.stickyHeader then
		header = nil
	end

	local v16 = {
		Top = createElement6(View, v15, { Header = header, Items = element }),
		Bottom = 0
	}
	local bottom

	if not v2.stickyFooter then
		bottom = footer
	end

	v16.Bottom = bottom
	local v17 = {
		Header = header2,
		Body = createElement4(ScrollView, v13, { Column = createElement5(View, v14, v16) }),
		Footer = 0
	}

	if not v2.stickyFooter then
		footer = nil
	end

	v17.Footer = footer
	return createElement(View, v11, {
		Content = createElement2(provider, { value = v8 }, {
			Content = createElement3(View, v12, v17)
		}),
		Edge = React.createElement(Divider, {
			orientation = Orientation.Vertical,
			AnchorPoint = v5.edge.AnchorPoint,
			Position = v5.edge.Position,
			testId = `{v2.testId}--edge`
		})
	})
end

return React.memo(React.forwardRef(NavigationRail))
