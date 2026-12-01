local React = require("@game/CorePackages/Workspace/Packages/_Workspace/IAPExperience/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/IAPExperience/Foundation")
local BuilderIcons = require("@game/CorePackages/Workspace/Packages/_Workspace/IAPExperience/BuilderIcons")

local iconButton = Foundation.IconButton
local menu = Foundation.Menu
local buttonVariant = Foundation.Enums.ButtonVariant
local inputSize = Foundation.Enums.InputSize
local popoverAlign = Foundation.Enums.PopoverAlign
local popoverSide = Foundation.Enums.PopoverSide

local function ManageRecommendationsMenuView(props)
	local v5 = {
		{
			id = "manage-recommendations",
			icon = BuilderIcons.Icon.Gear,
			text = props.label,
			onActivated = props.onItemActivated
		}
	}

	return React.createElement(menu, {
		align = popoverAlign.End,
		items = v5,
		isOpen = props.isOpen,
		onPressedOutside = props.onDismiss,
		side = popoverSide.Bottom,
		size = inputSize.Medium,
		testId = "ManageRecommendationsMenuView"
	}, {
		Anchor = React.createElement(iconButton, {
			icon = BuilderIcons.Icon.ThreeDotsHorizontal,
			size = inputSize.Small,
			variant = buttonVariant.Utility,
			onActivated = props.onTriggerActivated,
			testId = "ManageRecommendationsMenuView-trigger",
			ref = props.triggerRef
		})
	})
end

return ManageRecommendationsMenuView
