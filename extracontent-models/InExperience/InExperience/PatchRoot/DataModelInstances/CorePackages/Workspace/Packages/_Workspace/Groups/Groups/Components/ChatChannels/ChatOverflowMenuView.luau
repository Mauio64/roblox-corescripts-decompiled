local parent = script:FindFirstAncestor("Groups").Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)

local function ChatOverflowMenuView(props)
	if #props.menuItems == 0 then
		return nil
	end

	return React.createElement(Foundation.Menu, {
		items = props.menuItems,
		isOpen = props.isMenuOpen,
		onPressedOutside = props.onCloseMenu,
		side = Foundation.Enums.PopoverSide.Bottom,
		align = Foundation.Enums.PopoverAlign.End,
		selectionGroup = {
			SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
			SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
			SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
			SelectionBehaviorRight = Enum.SelectionBehavior.Stop
		},
		ref = props.menuRef,
		LayoutOrder = props.LayoutOrder,
		testId = `{props.testId}--menu`
	}, {
		Trigger = React.createElement(Foundation.IconButton, {
			icon = Foundation.Enums.IconName.ThreeDotsHorizontal,
			variant = Foundation.Enums.ButtonVariant.Utility,
			size = Foundation.Enums.InputSize.Small,
			onActivated = props.onToggleMenu,
			testId = `{props.testId}--overflow`
		})
	})
end

return ChatOverflowMenuView
