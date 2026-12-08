local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local React = require(parent.React)

local InventoryGridView = require(AvatarWorkshop.Components.Inventory.InventoryGrid.InventoryGridView)
local ItemSlotsLayout = require(AvatarWorkshop.Components.Layouts.ItemSlotsLayout)
local Screens = require(AvatarWorkshop.Navigation.Screens)
require(script.Parent.EmotesPageTypes)

local function EmotesPageView(props)
	return React.createElement(
		ItemSlotsLayout,
		{
			slots = props.slots,
			activeSlotIds = props.activeSlotIds,
			onSlotActivated = props.onSlotActivated,
			testId = `--avatar-workshop-slots-{Screens.Inventory.Emotes}`
		},
		{
			Grid = React.createElement(InventoryGridView, props.grid)
		}
	)
end

return EmotesPageView
