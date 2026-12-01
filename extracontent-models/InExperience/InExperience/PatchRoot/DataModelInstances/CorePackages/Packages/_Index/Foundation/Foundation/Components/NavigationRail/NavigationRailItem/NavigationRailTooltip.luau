local Foundation = script:FindFirstAncestor("Foundation")
local parent = Foundation.Parent

local React = require(parent.React)

local Constants = require(Foundation.Constants)
local Popover = require(Foundation.Components.Popover)
local PopoverSide = require(Foundation.Enums.PopoverSide)
local Radius = require(Foundation.Enums.Radius)
local Text = require(Foundation.Components.Text)
require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local isPluginSecurity = require(Foundation.Utility.isPluginSecurity)
local usePlugin = require(Foundation.Providers.Plugin.usePlugin)
local useScaledValue = require(Foundation.Utility.useScaledValue)
local useTokens = require(Foundation.Providers.Style.useTokens)

local function NavigationRailTooltipPanel(props)
	local v = useTokens()
	local state, setState = React.useState(false)

	React.useEffect(function()
		setState(props.isHovered and props.noLabel)
	end, { props.isHovered, props.noLabel })

	local v2 = useScaledValue(Constants.TOOLTIP_MAX_WIDTH)
	local side = React.useMemo(function()
		return { position = PopoverSide.Right, offset = v.Size.Size_200 }
	end, { v })

	return React.createElement(Popover.Root, {
		isOpen = state and props.noLabel,
		testId = props.testId
	}, {
		Anchor = React.createElement(Popover.Anchor, { anchorRef = props.anchorRef }),
		Content = React.createElement(
			Popover.Content,
			{
				side = side,
				radius = Radius.Small,
				backgroundStyle = v.Inverse.Surface.Surface_0,
				selectionGroup = false
			},
			React.createElement(View, {
				tag = "col gap-xsmall auto-xy",
				padding = {
					top = UDim.new(0, v.Size.Size_100),
					bottom = UDim.new(0, v.Size.Size_150),
					left = UDim.new(0, v.Size.Size_150),
					right = UDim.new(0, v.Size.Size_150)
				},
				sizeConstraint = { MaxSize = Vector2.new(v2, 1e999) }
			}, {
				Title = React.createElement(Text, {
					LayoutOrder = 1,
					Text = props.title,
					tag = "shrink auto-xy text-body-small text-truncate-end content-inverse-emphasis",
					testId = `{props.testId}--title`
				})
			})
		)
	})
end

local function NavigationRailTooltip(p)
	local _, v = usePlugin()

	if isPluginSecurity() and v then
		return nil
	end

	return React.createElement(NavigationRailTooltipPanel, p)
end

return NavigationRailTooltip
