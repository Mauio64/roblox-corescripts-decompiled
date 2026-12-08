local parent = script:FindFirstAncestor("AvatarWorkshop").Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)

local function VerticalLayout(props)
	local createElement = React.createElement
	local view = Foundation.View

	local v = {
		Header = React.createElement(Foundation.View, {
			tag = "size-full-0 auto-y",
			LayoutOrder = 1
		}, {
			HeaderSlot = props.headerSlot
		}),
		Content = React.createElement(Foundation.View, {
			tag = "col fill size-full-0",
			LayoutOrder = 2
		}, {
			TopItemContainer = React.createElement(Foundation.View, {
				Size = UDim2.fromScale(1, 0.4)
			}, {
				TopItem = props.topItemSlot
			}),
			Divider = React.createElement(Foundation.Divider, {
				Position = UDim2.fromScale(0, 0.4),
				ZIndex = 2
			}),
			BottomItemContainer = React.createElement(
				Foundation.View,
				{ tag = "position-bottom-left anchor-bottom-left", Size = UDim2.fromScale(1, 0.6) },
				{ BottomItem = props.bottomItemSlot }
			)
		}),
		Footer = 0
	}
	local footer

	if props.footerSlot then
		footer = React.createElement(Foundation.View, {
			tag = "size-full-0 auto-y",
			LayoutOrder = 3
		}, {
			FooterSlot = props.footerSlot
		})
	end

	v.Footer = footer
	return (createElement(view, { tag = "col size-full-full" }, v))
end

return VerticalLayout
