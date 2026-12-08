local parent = script:FindFirstAncestor("BuildExperience").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local IconButton = Foundation.IconButton
local Menu = Foundation.Menu
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide

local function ChatAttachmentMenuView(props)
	return React.createElement(Menu, {
		ref = props.focusRootRef,
		isOpen = props.isOpen,
		items = props.items,
		side = PopoverSide.Top,
		align = PopoverAlign.Start,
		size = InputSize.Large,
		onPressedOutside = props.onClose,
		LayoutOrder = props.LayoutOrder,
		testId = `{props.testId}.Menu`
	}, {
		Anchor = React.createElement(IconButton, {
			icon = IconName.PlusSmall,
			isCircular = true,
			isDisabled = props.isDisabled,
			onActivated = props.onToggle,
			size = InputSize.Small,
			variant = ButtonVariant.Standard,
			testId = props.testId
		})
	})
end

return ChatAttachmentMenuView
