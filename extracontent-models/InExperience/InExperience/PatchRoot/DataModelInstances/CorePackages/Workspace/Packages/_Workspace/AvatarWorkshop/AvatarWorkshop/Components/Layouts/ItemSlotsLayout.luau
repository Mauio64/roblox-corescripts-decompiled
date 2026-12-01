local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Visibility = Foundation.Enums.Visibility

local ItemSlotCard = require(AvatarWorkshop.Components.ItemSlots.ItemSlotCard)

local function ItemSlotsLayout(props)
	local v = useTokens()

	local children = {
		Padding = React.createElement("UIPadding", {
			PaddingTop = UDim.new(0, v.Padding.Medium),
			PaddingBottom = UDim.new(0, v.Padding.Medium),
			PaddingLeft = UDim.new(0, v.Padding.XLarge),
			PaddingRight = UDim.new(0, v.Padding.XLarge)
		})
	}

	for k, slot in props.slots do
		children[tostring(slot.id)] = React.createElement(ItemSlotCard, {
			id = slot.id,
			text = slot.text,
			slotType = slot.slotType,
			slotContent = slot.content,
			onActivated = props.onSlotActivated,
			selected = slot.id == props.activeSlotId,
			LayoutOrder = k
		})
	end

	return React.createElement(Foundation.View, { tag = "col size-full" }, {
		SlotsContainer = React.createElement(
			Foundation.View,
			{ tag = "size-full-0 auto-y bg-shift-100", LayoutOrder = 1, testId = props.testId },
			{
				Slots = React.createElement(Foundation.ScrollView, {
					tag = "size-full-0 auto-y",
					layout = {
						FillDirection = Enum.FillDirection.Horizontal,
						Padding = UDim.new(0, v.Gap.Small),
						SortOrder = Enum.SortOrder.LayoutOrder
					},
					scroll = {
						AutomaticSize = Enum.AutomaticSize.Y,
						AutomaticCanvasSize = Enum.AutomaticSize.X,
						CanvasSize = UDim2.fromScale(0, 0),
						ScrollingDirection = Enum.ScrollingDirection.X,
						scrollBarVisibility = Visibility.None
					}
				}, children)
			}
		),
		ContentContainer = React.createElement(Foundation.View, {
			tag = "grow size-full-0",
			LayoutOrder = 2
		}, {
			props.children
		})
	})
end

return ItemSlotsLayout
