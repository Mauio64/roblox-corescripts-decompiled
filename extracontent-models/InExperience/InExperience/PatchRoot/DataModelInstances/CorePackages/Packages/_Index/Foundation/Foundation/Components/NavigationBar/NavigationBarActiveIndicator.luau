local Foundation = script:FindFirstAncestor("Foundation")
local parent = Foundation.Parent

local React = require(parent.React)

require(script.Parent.NavigationBarTab)
require(Foundation.Components.Types)
local View = require(Foundation.Components.View)
local useAnimatedHighlight = require(Foundation.Utility.useAnimatedHighlight)
local useTokens = require(Foundation.Providers.Style.useTokens)

local function NavigationBarActiveIndicator(props)
	local v = useTokens()

	local v2 = useAnimatedHighlight(props.activeItemId, props.containerRef, props.tabRefs, props.items, props.hasLabels)

	if props.isCapsule then
		return React.createElement(View, {
			tag = "radius-circle bg-shift-200",
			Size = React.joinBindings({ v2.highlightWidth, v2.activeItemHeight }):map(function(list)
				return UDim2.fromOffset(list[1] + 2 * v.Size.Size_200, list[2])
			end),
			Position = v2.highlightPosition:map(function(p: number)
				return UDim2.fromOffset(p - v.Size.Size_200, 0)
			end),
			Visible = props.isVisible,
			testId = props.testId
		})
	end

	return React.createElement(View, {
		tag = "radius-circle bg-system-contrast",
		Size = v2.highlightWidth:map(function(p: number)
			return UDim2.fromOffset(p, v.Size.Size_50)
		end),
		Position = v2.highlightPosition:map(function(p: number)
			return UDim2.fromOffset(p, 0)
		end),
		Visible = props.isVisible,
		ZIndex = 3,
		testId = props.testId
	})
end

return NavigationBarActiveIndicator
