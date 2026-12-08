local parent = script:FindFirstAncestor("ServerDrivenUi").Parent

local CollectionViews = require(parent.CollectionViews)
local Foundation = require(parent.Foundation)
local React = require(parent.React)
local SduiCoreSystem = require(parent.SduiCoreSystem)
local SduiSharedContent = require(parent.SduiSharedContent)
local SignalsReact = require(parent.SignalsReact)
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local usePreferredTextSizeLineBudget = SduiSharedUtilities.usePreferredTextSizeLineBudget
local SharedFlags = require(parent.SharedFlags)
local FFlagSduiPreferredTextSizeLineBudgets = SharedFlags.FFlagSduiPreferredTextSizeLineBudgets

local udim = UDim.new(0.5625, 48)

local function SduiCollectionGridPlaceholder(props)
	local v = Foundation.Hooks.useTokens()
	local scale = v.Config.UI.Scale
	local v2 = CollectionViews.useCollectionLayout(props.collectionItemSize)
	local itemsPerRow = v2.itemsPerRow
	local gutter = v2.gutter
	local verticalGap = v2.verticalGap
	local container = SignalsReact.useSignalBinding(v2.getContainerWidth)
	local measured, v3 = React.useBinding(0)

	local v4 = not FFlagSduiPreferredTextSizeLineBudgets and 0
		or usePreferredTextSizeLineBudget(props.preferredTextSizeLineCount)

	local itemHeightFromWidth = props.itemHeightFromWidth or udim
	local v5 = math.max(0, (math.floor(props.rowCount or 3)))
	local v6 = not props.headerComponent and 0 or v.Size.Size_400
	local layout = React.useMemo(function()
		return {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, v6)
		}
	end, { v6 })
	local onAbsoluteSizeChanged = React.useCallback(function(p)
		v3(p.AbsoluteSize.X)
	end, { v3 })

	local cellSize, size = React.useMemo(function()
		local mapped = React.joinBindings({ measured = measured, container = container }):map(function(p)
			local v7

			if p.measured > 0 then
				v7 = p.measured
			else
				v7 = p.container
			end

			return (math.max(
				0,
				CollectionViews.calculateItemWidth(itemsPerRow, gutter, 0, v7, 0) * itemHeightFromWidth.Scale + itemHeightFromWidth.Offset * scale + v4
			))
		end)

		local udim2 = UDim.new(1 / itemsPerRow, (math.floor(-gutter * (itemsPerRow - 1) / itemsPerRow)))
		return mapped:map(function(p: number)
			return UDim2.new(udim2, UDim.new(0, p))
		end), mapped:map(function(p: number)
			return UDim2.new(1, 0, 0, v5 * math.floor(p) + math.max(0, v5 - 1) * verticalGap)
		end)
	end, {
		measured,
		container,
		itemsPerRow,
		gutter,
		itemHeightFromWidth,
		scale,
		v4,
		v5,
		verticalGap
	})

	if v5 == 0 then
		return nil
	end

	local header = props.headerComponent
	local itemPlaceholderComponent = props.itemPlaceholderComponent
	local transparencyBinding = props.transparencyBinding

	if transparencyBinding then
		local v7 = { transparencyBinding = transparencyBinding }

		header = header and SduiCoreSystem.cloneWithLocalProps(header, v7)

		if itemPlaceholderComponent then
			itemPlaceholderComponent = SduiCoreSystem.cloneWithLocalProps(itemPlaceholderComponent, v7)
		end
	end

	local v7 = itemPlaceholderComponent or React.createElement(SduiSharedContent.SduiPlaceholderTile, {
		imageAspectRatio = 16 / 9,
		transparencyBinding = transparencyBinding
	})

	local v8 = {
		Layout = React.createElement("UIGridLayout", {
			CellSize = cellSize,
			CellPadding = UDim2.fromOffset(gutter, verticalGap),
			FillDirectionMaxCells = itemsPerRow,
			SortOrder = Enum.SortOrder.LayoutOrder
		})
	}

	for i = 1, v5 * itemsPerRow do
		v8[`Placeholder{i}`] = v7
	end

	local createElement = React.createElement
	local view = Foundation.View
	local v9 = {
		tag = "size-full-0 auto-y",
		backgroundStyle = v.Color.None,
		LayoutOrder = props.layoutOrder,
		Position = props.position,
		ZIndex = props.zIndex,
		testId = props.testId,
		layout = layout
	}
	local headerContainer

	if header then
		headerContainer = React.createElement(
			Foundation.View,
			{
				tag = "col align-x-center size-full-0 auto-y",
				backgroundStyle = v.Color.None,
				LayoutOrder = 1
			},
			{ Header = header }
		)
	end

	return createElement(view, v9, {
		HeaderContainer = headerContainer,
		Grid = React.createElement(
			Foundation.View,
			{
				backgroundStyle = v.Color.None,
				LayoutOrder = 2,
				Size = size,
				onAbsoluteSizeChanged = onAbsoluteSizeChanged
			},
			v8
		)
	})
end

return React.memo(SduiCollectionGridPlaceholder)
