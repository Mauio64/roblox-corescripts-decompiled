local parent = script:FindFirstAncestor("InExperienceSideSheet").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local Text = Foundation.Text
local View = Foundation.View

local function SideSheetTraversalButton(props)
	return React.createElement(
		View,
		{
			tag = "row align-y-center gap-none size-full-1000 padding-left-xsmall radius-medium",
			LayoutOrder = props.layoutOrder,
			onActivated = props.onActivated,
			testId = "side-sheet-traversal-button"
		},
		{
			IconContainer = React.createElement(
				View,
				{ tag = "align-x-center align-y-center size-1000", LayoutOrder = 1 },
				{
					Icon = React.createElement(Icon, {
						name = IconName.ChevronLargeLeft,
						size = IconSize.Medium
					})
				}
			),
			Label = React.createElement(Text, {
				Text = props.text,
				LayoutOrder = 2,
				tag = "shrink auto-xy padding-x-small text-label-medium text-align-x-left text-truncate-end content-emphasis"
			})
		}
	)
end

return React.memo(SideSheetTraversalButton)
