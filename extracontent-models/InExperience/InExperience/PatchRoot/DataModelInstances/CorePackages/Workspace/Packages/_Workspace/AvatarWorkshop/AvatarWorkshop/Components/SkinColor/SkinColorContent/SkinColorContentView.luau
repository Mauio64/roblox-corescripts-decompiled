local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)

local ItemSlotsLayoutContext = require(AvatarWorkshop.Components.Layouts.ItemSlotsLayoutContext)
local SkinColorSlider = require(AvatarWorkshop.Components.SkinColor.SkinColorSlider)
local SkinColorSwatch = require(AvatarWorkshop.Components.SkinColor.SkinColorSwatch)
local VirtualizedGrid = require(AvatarWorkshop.Components.VirtualizedGrid.VirtualizedGrid)
require(script.Parent.SkinColorContentTypes)

local View = Foundation.View
local Divider = Foundation.Divider
local useTokens = Foundation.Hooks.useTokens

local function SkinColorContentView(props)
	local v = useTokens()
	local v2 = React.useContext(ItemSlotsLayoutContext)

	local function fn(props2, _: number)
		return React.createElement(SkinColorSwatch, {
			color = props2.color,
			isSelected = props2.isSelected,
			onActivated = props2.onActivated
		})
	end

	local element = React.createElement(
		View,
		{ tag = "col gap-medium size-full-0 auto-y padding-x-xsmall padding-top-medium" },
		{
			Divider = React.createElement(Divider, { LayoutOrder = 1 }),
			ColorSlider = React.createElement(SkinColorSlider, {
				value = props.sliderValue,
				colorSequence = props.colorSequence,
				onValueChanged = props.onSliderValueChanged,
				onDragEnded = props.onSliderDragEnded,
				LayoutOrder = 2
			})
		}
	)
	return React.createElement(View, { tag = "size-full", testId = "SkinColorContentView" }, {
		SwatchList = React.createElement(View, { tag = "size-full" }, {
			Grid = React.createElement(VirtualizedGrid, {
				data = props.swatchItems,
				fallbackNumColumns = props.fallbackNumColumns,
				minItemWidth = props.minItemWidth,
				minColumns = props.minColumns,
				lastMeasuredGridWidth = props.lastMeasuredGridWidth,
				onGridWidthChanged = props.onGridWidthChanged,
				rowGap = props.rowGap,
				columnGap = props.columnGap,
				contentPaddingTop = v.Padding.XSmall + v2.contentInsetTop,
				onScroll = v2.onContentScrolled,
				renderItem = fn,
				keyExtractor = function(p)
					return p.id
				end,
				ListFooterSlot = element
			})
		})
	})
end

return SkinColorContentView
