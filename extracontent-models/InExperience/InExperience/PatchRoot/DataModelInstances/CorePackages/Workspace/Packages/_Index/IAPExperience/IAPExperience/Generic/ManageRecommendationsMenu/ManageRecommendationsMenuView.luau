local parent = script:FindFirstAncestor("IAPExperience").Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local BuilderIcons = require(parent.BuilderIcons)

local IconButton = Foundation.IconButton
local Menu = Foundation.Menu
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide

local function ManageRecommendationsMenuView(props)
	local items = {
		{
			id = "manage-recommendations",
			icon = BuilderIcons.Icon.Gear,
			text = props.label,
			onActivated = props.onItemActivated
		}
	}

	return React.createElement(Menu, {
		align = PopoverAlign.End,
		items = items,
		isOpen = props.isOpen,
		onPressedOutside = props.onDismiss,
		side = PopoverSide.Bottom,
		size = InputSize.Medium,
		testId = "ManageRecommendationsMenuView"
	}, {
		Anchor = React.createElement(IconButton, {
			icon = BuilderIcons.Icon.ThreeDotsHorizontal,
			size = InputSize.Small,
			variant = ButtonVariant.Utility,
			onActivated = props.onTriggerActivated,
			testId = "ManageRecommendationsMenuView-trigger",
			ref = props.triggerRef
		})
	})
end

return ManageRecommendationsMenuView
