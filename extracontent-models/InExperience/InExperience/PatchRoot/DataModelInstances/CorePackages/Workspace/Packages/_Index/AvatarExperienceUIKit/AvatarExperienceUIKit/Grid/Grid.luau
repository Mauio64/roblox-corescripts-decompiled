local parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(parent.React)
local Loggers = require(parent.Loggers)
local mutedError = Loggers.mutedError

local defineFastFlag = game:DefineFastFlag("AXDebugGridShouldErrorOnInvalidRowCount", false)

local AvatarExperienceFlags = require(parent.AvatarExperienceFlags)
local FFlagAXGridKeepPlaceholderTileOnLoad = AvatarExperienceFlags.FFlagAXGridKeepPlaceholderTileOnLoad

local function GridRow(props)
	local children = {
		GridRowLayout = React.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			SortOrder = Enum.SortOrder.LayoutOrder
		})
	}

	for k, item in props.items do
		local v = `item-{props.getItemId(item)}-{k}`
		local name

		if FFlagAXGridKeepPlaceholderTileOnLoad and props.getItemKey then
			name = v
			v = props.getItemKey(item, k)
		end

		children[v] = React.createElement("Frame", {
			Name = name,
			Size = UDim2.new(UDim.new(1 / props.itemsPerRow, 0), UDim.new(0, 0)),
			AutomaticSize = Enum.AutomaticSize.Y,
			BorderSizePixel = 0,
			BackgroundTransparency = 1,
			LayoutOrder = k
		}, {
			Padding = React.createElement("UIPadding", {
				PaddingLeft = UDim.new(0, props.gapHorizontal / 2),
				PaddingRight = UDim.new(0, props.gapHorizontal / 2)
			}),
			Content = props.renderItem({
				item = item,
				index = (props.rowIndex - 1) * props.itemsPerRow + k,
				gridInformation = {
					row = props.rowIndex,
					column = (k - 1) % props.itemsPerRow + 1
				}
			})
		})
	end

	return React.createElement("Frame", {
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = props.LayoutOrder
	}, children)
end

return (React.forwardRef(function(props, ref)
	local itemsPerRow = props.itemsPerRow <= 0 and 1 or props.itemsPerRow

	if defineFastFlag and props.itemsPerRow <= 0 then
		mutedError(`itemsPerRow must be a positive number greater than 0, received {itemsPerRow}`)
	end

	local gapVertical = props.gapVertical or 0
	local gapHorizontal = props.gapHorizontal or 0

	local v = math.ceil(#props.items / itemsPerRow)

	local children = {
		GridLayout = React.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = Enum.VerticalAlignment.Top,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, gapVertical)
		}),
		Padding = React.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, -gapHorizontal / 2),
			PaddingRight = UDim.new(0, -gapHorizontal / 2)
		})
	}

	for i = 1, v do
		local v2 = (i - 1) * itemsPerRow + 1
		local items = {}
		table.move(props.items, v2, v2 + itemsPerRow - 1, v2, items)
		local v3 = "row-" .. tostring(i)
		local createElement = React.createElement
		local v4 = {
			items = items,
			itemsPerRow = itemsPerRow,
			renderItem = props.renderItem,
			getItemId = props.getItemId,
			getItemKey = 0,
			LayoutOrder = 0,
			gapHorizontal = 0,
			rowIndex = 0
		}
		local getItemKey

		if FFlagAXGridKeepPlaceholderTileOnLoad then
			getItemKey = props.getItemKey
		end

		v4.getItemKey = getItemKey
		v4.LayoutOrder = i
		v4.gapHorizontal = gapHorizontal
		v4.rowIndex = i
		children[v3] = createElement(GridRow, v4)
	end

	return React.createElement("Frame", {
		Size = props.Size or UDim2.fromScale(1, 1),
		AutomaticSize = props.AutomaticSize,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = props.LayoutOrder,
		ref = ref
	}, children)
end))
