local parent = script:FindFirstAncestor("Groups").Parent
local React = require(parent.React)
local Foundation = require(parent.Foundation)

local Radius = Foundation.Enums.Radius

local function SkeletonRow(p)
	local v = Foundation.Hooks.useTokens()
	return React.createElement(
		Foundation.View,
		{
			tag = "row align-y-center gap-large size-full-1200 padding-y-xsmall padding-left-medium padding-right-small",
			LayoutOrder = p.layoutOrder
		},
		{
			Leading = React.createElement(
				Foundation.View,
				{ tag = "col align-x-center align-y-center size-600-full", LayoutOrder = 1 },
				{
					LeadingSkeleton = React.createElement(Foundation.Skeleton, {
						Size = UDim2.fromOffset(v.Size.Size_600, v.Size.Size_600),
						radius = Radius.Small
					})
				}
			),
			Name = React.createElement(
				Foundation.View,
				{ tag = "row align-y-center fill size-0-full", LayoutOrder = 2 },
				{
					NameSkeleton = React.createElement(Foundation.View, {
						Size = UDim2.new(1, 0, 0, v.Size.Size_350),
						sizeConstraint = { MaxSize = Vector2.new(200, 1e999) }
					}, {
						Bar = React.createElement(Foundation.Skeleton, {
							Size = UDim2.fromScale(1, 1),
							radius = Radius.Small
						})
					})
				}
			)
		}
	)
end

local function GroupSidebarSkeleton()
	local v = Foundation.Hooks.useTokens()
	local children = {}

	for i = 1, 3 do
		children[`Row_{i}`] = React.createElement(SkeletonRow, { layoutOrder = i })
	end

	return React.createElement(Foundation.View, {
		tag = "col gap-xxsmall size-full-0 auto-y",
		padding = {
			top = UDim.new(0, v.Padding.Medium),
			left = UDim.new(0, v.Padding.Medium),
			right = UDim.new(0, v.Padding.Medium)
		},
		testId = "GroupSidebar.Skeleton"
	}, children)
end

return GroupSidebarSkeleton
