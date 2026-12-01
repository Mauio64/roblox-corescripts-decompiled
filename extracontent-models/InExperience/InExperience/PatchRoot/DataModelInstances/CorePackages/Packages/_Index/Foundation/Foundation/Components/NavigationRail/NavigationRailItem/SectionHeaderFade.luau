local Foundation = script:FindFirstAncestor("Foundation")
local parent = Foundation.Parent

local React = require(parent.React)
local ReactRoblox = require(parent.ReactRoblox)

require(Foundation.Components.Types)
local View = require(Foundation.Components.View)

local function useSizedStableContainer(contentSize)
	local v = React.useMemo(function()
		local stableContent = Instance.new("Frame")
		stableContent.Name = "StableContent"
		stableContent.BackgroundTransparency = 1
		stableContent.BorderSizePixel = 0
		stableContent.AutomaticSize = contentSize
		local size

		if contentSize == Enum.AutomaticSize.Y then
			size = UDim2.fromScale(1, 0)
		else
			size = UDim2.fromOffset(0, 0)
		end

		stableContent.Size = size
		return stableContent
	end, { contentSize })

	React.useEffect(function()
		return function()
			v:Destroy()
		end
	end, { v })

	return v, (React.useCallback(function(parent2)
		v.Parent = parent2
	end, { v }))
end

local function SectionHeaderFade(props)
	local v, ref = useSizedStableContainer(props.contentSize)

	local createElement = React.createElement
	local fragment = React.Fragment
	local createElement2 = React.createElement
	local v2 = {
		AnchorPoint = props.AnchorPoint,
		Position = props.Position,
		Size = props.Size,
		ZIndex = props.ZIndex,
		padding = props.padding,
		tag = props.tag,
		backgroundStyle = props.backgroundStyle,
		LayoutOrder = props.LayoutOrder,
		testId = props.testId,
		GroupTransparency = 0,
		ref = 0
	}
	local groupTransparency

	if props.isFading then
		groupTransparency = props.transparency
	end

	v2.GroupTransparency = groupTransparency
	v2.ref = ref
	local v3 = { Host = createElement2(View, v2), Content = 0 }
	local content

	if props.children ~= nil then
		content = ReactRoblox.createPortal(props.children, v)
	end

	v3.Content = content
	return createElement(fragment, nil, v3)
end

return SectionHeaderFade
