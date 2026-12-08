local CollectionViews = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/CollectionViews")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/React")
local SduiCoreSystem = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SduiCoreSystem")
local SduiSharedContent = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SduiSharedContent")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SignalsReact")
local usePreferredTextSizeLineBudget = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SduiSharedUtilities").usePreferredTextSizeLineBudget
local fFlagSduiPreferredTextSizeLineBudgets = require("@game/CorePackages/Workspace/Packages/_Workspace/ServerDrivenUi/SharedFlags").FFlagSduiPreferredTextSizeLineBudgets

local udim = UDim.new(0.5625, 48)

local function SduiCollectionGridPlaceholder(props)
	local v5 = Foundation.Hooks.useTokens()
	local scale = v5.Config.UI.Scale
	local v6 = CollectionViews.useCollectionLayout(props.collectionItemSize)
	local itemsPerRow = v6.itemsPerRow
	local gutter = v6.gutter
	local verticalGap = v6.verticalGap
	local v7 = SignalsReact.useSignalBinding(v6.getContainerWidth)
	local v8, v9 = React.useBinding(0)

	local v10 = not fFlagSduiPreferredTextSizeLineBudgets and 0
		or usePreferredTextSizeLineBudget(props.preferredTextSizeLineCount)

	local itemHeightFromWidth = props.itemHeightFromWidth or udim
	local v11 = math.max(0, (math.floor(props.rowCount or 3)))
	local v12 = not props.headerComponent and 0 or v5.Size.Size_400
	local v13 = React.useMemo(function()
		return {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, v12)
		}
	end, { v12 })
	local v14 = React.useCallback(function(p2)
		v9(p2.AbsoluteSize.X)
	end, { v9 })

	local v15, v16 = React.useMemo(function()
		local mapped = React.joinBindings({ measured = v8, container = v7 }):map(function(p2)
			local v17 = if p2.measured > 0 then p2.measured else p2.container
			return (math.max(
				0,
				CollectionViews.calculateItemWidth(itemsPerRow, gutter, 0, v17, 0) * itemHeightFromWidth.Scale + itemHeightFromWidth.Offset * scale + v10
			))
		end)

		local udim2 = UDim.new(1 / itemsPerRow, (math.floor(-gutter * (itemsPerRow - 1) / itemsPerRow)))
		return mapped:map(function(p2)
			return UDim2.new(udim2, UDim.new(0, p2))
		end), mapped:map(function(p2)
			return UDim2.new(1, 0, 0, v11 * math.floor(p2) + math.max(0, v11 - 1) * verticalGap)
		end)
	end, {
		v8,
		v7,
		itemsPerRow,
		gutter,
		itemHeightFromWidth,
		scale,
		v10,
		v11,
		verticalGap
	})

	if v11 == 0 then
		return nil
	end

	local v17 = props.headerComponent
	local itemPlaceholderComponent = props.itemPlaceholderComponent
	local transparencyBinding = props.transparencyBinding

	if transparencyBinding then
		local v18 = { transparencyBinding = transparencyBinding }

		v17 = v17 and SduiCoreSystem.cloneWithLocalProps(v17, v18)

		if itemPlaceholderComponent then
			itemPlaceholderComponent = SduiCoreSystem.cloneWithLocalProps(itemPlaceholderComponent, v18)
		end
	end

	local v18 = itemPlaceholderComponent or React.createElement(SduiSharedContent.SduiPlaceholderTile, {
		imageAspectRatio = 16 / 9,
		transparencyBinding = transparencyBinding
	})

	local v19 = {
		Layout = React.createElement("UIGridLayout", {
			CellSize = v15,
			CellPadding = UDim2.fromOffset(gutter, verticalGap),
			FillDirectionMaxCells = itemsPerRow,
			SortOrder = Enum.SortOrder.LayoutOrder
		})
	}

	for i = 1, v11 * itemsPerRow do
		v19[`Placeholder{i}`] = v18
	end

	local createElement = React.createElement
	local view = Foundation.View
	local v20 = {
		tag = "size-full-0 auto-y",
		backgroundStyle = v5.Color.None,
		LayoutOrder = props.layoutOrder,
		Position = props.position,
		ZIndex = props.zIndex,
		testId = props.testId,
		layout = v13
	}

	local v22 = if v17 then React.createElement(
		Foundation.View,
		{
			tag = "col align-x-center size-full-0 auto-y",
			backgroundStyle = v5.Color.None,
			LayoutOrder = 1
		},
		{ Header = v17 }
	) else nil
	return createElement(view, v20, {
		HeaderContainer = v22,
		Grid = React.createElement(
			Foundation.View,
			{
				backgroundStyle = v5.Color.None,
				LayoutOrder = 2,
				Size = v16,
				onAbsoluteSizeChanged = v14
			},
			v19
		)
	})
end

return React.memo(SduiCollectionGridPlaceholder)
