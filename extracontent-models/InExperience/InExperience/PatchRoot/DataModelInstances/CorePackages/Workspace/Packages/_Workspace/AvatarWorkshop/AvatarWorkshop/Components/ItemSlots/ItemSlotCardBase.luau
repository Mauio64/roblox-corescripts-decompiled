local parent = script:FindFirstAncestor("AvatarWorkshop").Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local useTokens = Foundation.Hooks.useTokens

local function ItemSlotCardBase(props)
	local surface_200 = useTokens().Color.Surface.Surface_200

	return React.createElement(
		Foundation.View,
		{ tag = "col gap-xsmall size-1500-0 auto-y", LayoutOrder = props.LayoutOrder },
		{
			Card = React.createElement(Foundation.View, {
				tag = {
					["size-1500-1500 radius-medium"] = true,
					["stroke-contrast"] = props.selected,
					["stroke-default"] = not props.selected
				},
				LayoutOrder = 1,
				backgroundStyle = {
					Color3 = surface_200.Color3,
					Transparency = props.transparent and 1 or surface_200.Transparency
				},
				onActivated = props.onActivated
			}, { props.children }),
			Title = React.createElement(Foundation.Text, {
				tag = "size-full-0 auto-y text-caption-small text-truncate-end content-muted",
				Text = props.title,
				LayoutOrder = 2
			})
		}
	)
end

return ItemSlotCardBase
