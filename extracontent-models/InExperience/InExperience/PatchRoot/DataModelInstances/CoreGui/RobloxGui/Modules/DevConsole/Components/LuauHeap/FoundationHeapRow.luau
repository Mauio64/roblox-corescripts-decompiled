local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local FoundationHeapCell = require(script.Parent.FoundationHeapCell)

local function FoundationHeapRow(props)
	local createElement = React.createElement
	local text = Foundation.Text
	local v = { Text = props.name, ref = props.nameRef, Size = 0, tag = 0 }
	local size

	if props.tooltipText then
		size = UDim2.fromOffset((props.nameSize or Vector2.zero).X, (props.nameSize or Vector2.zero).Y)
	end

	v.Size = size

	v.tag = {
		["text-caption-small text-no-wrap text-align-x-left text-truncate-end content-default"] = true,
		["size-full"] = props.tooltipText == nil
	}
	local text2 = createElement(text, v)

	local values = props.values or {}

	local createElement2 = React.createElement
	local v2 = {
		column = 1,
		columnCount = #values + 1
	}

	local createElement3 = React.createElement
	local view = Foundation.View
	local indent

	if props.depth and props.depth > 0 then
		indent = React.createElement(Foundation.View, {
			Size = UDim2.new(0, props.depth * props.tokens.Padding.Medium, 1, 0),
			LayoutOrder = 1
		})
	end

	local chevron

	if props.reserveChevron then
		local createElement4 = React.createElement
		local view2 = Foundation.View
		local icon2

		if props.isExpandable then
			local createElement5 = React.createElement
			local icon = Foundation.Icon
			local name

			if props.isExpanded then
				name = Foundation.Enums.IconName.ChevronSmallDown
			else
				name = Foundation.Enums.IconName.ChevronSmallRight
			end

			icon2 = createElement5(icon, { name = name, size = Foundation.Enums.IconSize.XSmall })
		end

		chevron = createElement4(view2, {
			tag = "row align-y-center size-400-full",
			LayoutOrder = 2
		}, { Icon = icon2 })
	end

	local createElement4 = React.createElement
	local view2 = Foundation.View
	local v3 = {
		tag = "fill size-0-full",
		LayoutOrder = 3,
		onAbsoluteSizeChanged = props.onNameSizeChanged
	}

	if props.tooltipText then
		text2 = React.createElement(Foundation.Tooltip, {
			title = "",
			text = props.tooltipText,
			side = Foundation.Enums.PopoverSide.Bottom,
			hasArrow = false,
			testId = "--luau-heap-row-tooltip"
		}, { Text = text2 })
	end

	local children = {
		Name = createElement2(FoundationHeapCell, v2, {
			Content = createElement3(view, { tag = "row align-y-center size-full" }, {
				Indent = indent,
				Chevron = chevron,
				Label = createElement4(view2, v3, { Text = text2 })
			})
		})
	}

	for k, value in values do
		children[tostring(k)] = React.createElement(FoundationHeapCell, {
			column = k + 1,
			columnCount = #values + 1,
			text = value
		})
	end

	local createElement5 = React.createElement
	local view3 = Foundation.View
	local v4 = { tag = "col size-full-500", Size = props.size, LayoutOrder = props.layoutOrder }
	local divider

	if props.hasDivider ~= false then
		divider = React.createElement(Foundation.Divider, { LayoutOrder = 1 })
	end

	return createElement5(view3, v4, {
		Divider = divider,
		Content = React.createElement(Foundation.View, {
			tag = "row fill size-full-0",
			onActivated = props.onActivated,
			selection = {
				Selectable = props.onActivated ~= nil
			},
			stateLayer = {},
			LayoutOrder = 2
		}, children)
	})
end

return FoundationHeapRow
