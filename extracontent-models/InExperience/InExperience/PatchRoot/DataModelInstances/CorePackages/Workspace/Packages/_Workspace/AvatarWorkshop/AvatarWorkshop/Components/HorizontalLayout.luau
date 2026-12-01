local parent = script:FindFirstAncestor("AvatarWorkshop").Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local DividerOrientation = Foundation.Enums.DividerOrientation
local SharedFlags = require(parent.SharedFlags)
local FFlagAlignSideSheetWindowCloseRight = SharedFlags.FFlagAlignSideSheetWindowCloseRight

local function HorizontalLayout(props)
	local createElement = React.createElement
	local view = Foundation.View

	local v = {
		LeftPanel = React.createElement(Foundation.View, {
			tag = "col",
			Size = UDim2.fromScale(0.67, 1)
		}, {
			Header = React.createElement(
				Foundation.View,
				{ tag = "size-full-0 auto-y padding-bottom-small", LayoutOrder = 1 },
				{ HeaderSlot = props.headerSlot }
			),
			LeftItemContainer = React.createElement(Foundation.View, {
				tag = "fill size-full-0",
				LayoutOrder = 2
			}, {
				LeftItem = props.leftItemSlot
			})
		}),
		RightPanel = React.createElement(
			Foundation.View,
			{
				tag = "position-top-right anchor-top-right",
				Size = UDim2.fromScale(0.32999999999999996, 1)
			},
			{ RightItem = props.rightItemSlot }
		),
		Divider = React.createElement(Foundation.Divider, {
			Position = UDim2.fromScale(0.67, 0),
			ZIndex = 2,
			orientation = DividerOrientation.Vertical
		}),
		CloseButtonContainer = 0
	}
	local closeButtonContainer

	if FFlagAlignSideSheetWindowCloseRight and props.onClose then
		closeButtonContainer = React.createElement(
			Foundation.View,
			{
				tag = "row align-y-center position-top-right anchor-top-right size-0-1200 auto-x padding-x-medium",
				ZIndex = 3
			},
			{
				CloseButton = React.createElement(Foundation.Image, {
					tag = "size-600 radius-small",
					Image = "icons/navigation/close",
					onActivated = props.onClose,
					testId = "avatar-workshop-close-button"
				})
			}
		)
	end

	v.CloseButtonContainer = closeButtonContainer
	return (createElement(view, { tag = "size-full-full" }, v))
end

return HorizontalLayout
