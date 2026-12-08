local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local parent = AvatarExperienceSearch.Parent

local React = require(parent.React)
local AXCommon = require(parent.AXCommon)

local SuggestedItem = require(AvatarExperienceSearch.Components.SuggestedItem)
local Divider = require(AvatarExperienceSearch.Components.Divider)

local AXRecentlyViewedSearchItemsIXPTest = AXCommon.Experiments.AXRecentlyViewedSearchItemsIXPTest

local function SuggestedItemList(props)
	local v = React.useMemo(function()
		local children = {}

		children.Layout = React.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Vertical
		})

		for k, item in props.items do
			local formatted = `SuggestedItem{k}`
			local createElement = React.createElement
			local v = {
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.XY,
				AnchorPoint = Vector2.new(0, 0),
				Position = UDim2.new(0, 0, 0, 0),
				BorderSizePixel = 0,
				BackgroundTransparency = 1,
				LayoutOrder = k
			}

			local children2 = {
				ItemLayout = React.createElement("UIListLayout", {
					SortOrder = Enum.SortOrder.LayoutOrder,
					FillDirection = Enum.FillDirection.Vertical
				}),
				Item = 0,
				Divider = 0
			}

			local createElement2 = React.createElement
			local v2 = {
				text = item.text,
				type = item.type,
				onActivate = item.onActivate,
				onTrailingButtonActivate = item.onRemove,
				layoutOrder = 0,
				ref = 0
			}
			local ref

			if k == 1 then
				ref = props.firstSuggestedItemRef
			end

			v2.ref = ref
			children2.Item = createElement2(SuggestedItem, v2)
			local divider

			if k < #props.items then
				divider = React.createElement(Divider, { layoutOrder = 1 })
			end

			children2.Divider = divider
			children[formatted] = createElement("Frame", v, children2)
		end

		return children
	end, { props.items })

	local createElement = React.createElement
	local v2 = {
		BorderSizePixel = 0,
		AutomaticCanvasSize = Enum.AutomaticSize.XY,
		AutomaticSize = 0,
		BackgroundTransparency = 1,
		CanvasSize = 0,
		ScrollBarThickness = 0,
		ScrollingDirection = 0,
		Selectable = false,
		Size = 0
	}
	local automaticSize

	if AXRecentlyViewedSearchItemsIXPTest.isEnabled() and props.disableScroll then
		automaticSize = Enum.AutomaticSize.Y
	end

	v2.AutomaticSize = automaticSize

	v2.CanvasSize = UDim2.fromScale(1, 1)

	v2.ScrollingDirection = Enum.ScrollingDirection.Y

	v2.Size = UDim2.fromScale(1, 1)
	return createElement("ScrollingFrame", v2, v)
end

return SuggestedItemList
