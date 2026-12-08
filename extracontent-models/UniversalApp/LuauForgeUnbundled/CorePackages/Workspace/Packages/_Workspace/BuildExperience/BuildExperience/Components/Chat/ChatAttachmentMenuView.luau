local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

local iconButton = Foundation.IconButton
local menu = Foundation.Menu
local buttonVariant = Foundation.Enums.ButtonVariant
local iconName = Foundation.Enums.IconName
local inputSize = Foundation.Enums.InputSize
local popoverAlign = Foundation.Enums.PopoverAlign
local popoverSide = Foundation.Enums.PopoverSide

local function ChatAttachmentMenuView(props)
	return React.createElement(menu, {
		ref = props.focusRootRef,
		isOpen = props.isOpen,
		items = props.items,
		side = popoverSide.Top,
		align = popoverAlign.Start,
		size = inputSize.Large,
		onPressedOutside = props.onClose,
		LayoutOrder = props.LayoutOrder,
		testId = `{props.testId}.Menu`
	}, {
		Anchor = React.createElement(iconButton, {
			icon = iconName.PlusSmall,
			isCircular = true,
			isDisabled = props.isDisabled,
			onActivated = props.onToggle,
			size = inputSize.Small,
			variant = buttonVariant.Standard,
			testId = props.testId
		})
	})
end

return ChatAttachmentMenuView
