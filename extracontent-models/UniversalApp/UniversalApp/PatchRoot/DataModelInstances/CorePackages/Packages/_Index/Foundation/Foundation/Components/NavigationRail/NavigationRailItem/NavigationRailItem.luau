local Foundation = script:FindFirstAncestor("Foundation")
local parent = Foundation.Parent

local React = require(parent.React)

local ControlState = require(Foundation.Enums.ControlState)
local IconSize = require(Foundation.Enums.IconSize)
local MorphingRow = require(script.Parent.MorphingRow)
require(script.Parent.MorphingRowIndicator)
local NavigationRailItemContext = require(script.Parent.NavigationRailItemContext)
local NavigationRailItemIcon = require(script.Parent.NavigationRailItemIcon)
local NavigationRailTooltip = require(script.Parent.NavigationRailTooltip)
local SectionHeader = require(script.Parent.SectionHeader)
require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local getIndicatorRing = require(script.Parent.getIndicatorRing)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withCommonProps = require(Foundation.Utility.withCommonProps)
local withDefaults = require(Foundation.Utility.withDefaults)

local v = {
	collapsedLabels = false,
	hasDivider = false,
	isActive = false,
	isCollapsed = false,
	testId = "--foundation-navigation-rail-item"
}

local function NavigationRailTab(p, p2)
	local v2 = withDefaults(p, v)
	local v3 = useTokens()
	local v4 = React.useContext(NavigationRailItemContext)
	local state, setState = React.useState(ControlState.Default)
	local ref = React.useRef(nil)
	React.useImperativeHandle(p2, function()
		return ref.current
	end, {})
	local isHeld

	if v4.heldWidth == nil then
		isHeld = false
	else
		isHeld = not v2.isCollapsed
	end

	local v5 = React.useMemo(function()
		local v5

		if v2.isCollapsed then
			v5 = v3.Size.Size_1800
		else
			v5 = v3.Size.Size_100 * 64
		end

		return React.createBinding(v5)
	end, { v2.isCollapsed, v3 })
	local v6 = React.useMemo(function()
		return React.createBinding(v2.isCollapsed and 1 or 0)
	end, { v2.isCollapsed })
	local railWidth = v4.railWidth or v5
	local collapseProgress = v4.collapseProgress or v6

	local v7 = v2.onActivated ~= nil or v2.onRailActivated ~= nil
	local onActivated = React.useCallback(function()
		local onActivated = v2.onActivated

		if onActivated ~= nil then
			onActivated()
			return
		end

		local onRailActivated = v2.onRailActivated
		local id = v2.id

		if onRailActivated ~= nil and id ~= nil then
			onRailActivated(id)
		end
	end, { v2.onActivated, v2.onRailActivated, v2.id })

	local value = v2.indicator and v2.indicator.value
	local createElement = React.createElement
	local icon

	if v2.isActive and v2.selectedIcon then
		icon = v2.selectedIcon
	else
		icon = v2.icon
	end

	local v8 = {
		icon = icon,
		isActive = v2.isActive,
		size = IconSize.Medium,
		style = 0,
		testId = 0
	}
	local style

	if v2.isActive then
		style = v3.Color.Content.Emphasis
	else
		style = v3.Color.Content.Default
	end

	v8.style = style
	v8.testId = `{v2.testId}--icon`
	local element = createElement(NavigationRailItemIcon, v8)

	local backgroundStyle = v4.backgroundStyle or v3.Color.Common.NavigationBar

	local collapsedLabels = v2.collapsedLabels
	local isActive = v2.isActive

	local v9 = if v7 then state else ControlState.Default
	local indicatorRing, indicatorPlate = getIndicatorRing(v3, backgroundStyle, value, collapsedLabels, isActive, v9)

	local createElement2 = React.createElement

	local v10 = withCommonProps(v2, { tag = "col size-full-0 auto-y" })

	local children = {
		SectionHeader = React.createElement(SectionHeader, {
			hasDivider = v2.hasDivider,
			sectionTitle = v2.sectionTitle,
			isCompact = v2.isCollapsed,
			isTargetCollapsed = v4.isTargetCollapsed,
			testId = v2.testId,
			isHeld = isHeld,
			heldWidth = v4.heldWidth,
			hasSectionPadding = true,
			isResizing = v4.isResizing,
			collapseProgress = collapseProgress,
			railWidth = railWidth
		}),
		Row = 0,
		Tooltip = 0
	}

	local createElement3 = React.createElement
	local v11 = {
		railWidth = railWidth,
		collapseProgress = collapseProgress,
		showCaption = v2.collapsedLabels,
		showSideLabel = v2.collapsedLabels or not v2.isCollapsed,
		rowRef = ref,
		text = v2.text,
		icon = element,
		indicator = v2.indicator,
		indicatorMask = indicatorRing,
		indicatorPlate = indicatorPlate,
		onStateChanged = setState,
		isActive = v2.isActive,
		isResizing = v4.isResizing,
		onActivated = 0,
		testId = 0
	}

	if not v7 then
		onActivated = nil
	end

	v11.onActivated = onActivated
	v11.testId = v2.testId
	children.Row = createElement3(MorphingRow, v11)

	children.Tooltip = React.createElement(NavigationRailTooltip, {
		title = v2.tooltipText or v2.text,
		anchorRef = ref,
		noLabel = v2.isCollapsed and not v2.collapsedLabels,
		isHovered = state == ControlState.Hover,
		testId = `{v2.testId}--tooltip`
	})
	return createElement2(View, v10, children)
end

return React.memo(React.forwardRef(NavigationRailTab))
