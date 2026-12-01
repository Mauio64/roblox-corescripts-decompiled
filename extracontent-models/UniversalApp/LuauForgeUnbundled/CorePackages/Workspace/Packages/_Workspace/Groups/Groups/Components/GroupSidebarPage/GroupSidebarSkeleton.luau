local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Foundation")

local radius = Foundation.Enums.Radius

local function SkeletonRow(p2)
	local v5 = Foundation.Hooks.useTokens()
	return React.createElement(
		Foundation.View,
		{
			tag = "row align-y-center size-full-1000 padding-left-xsmall",
			LayoutOrder = p2.layoutOrder
		},
		{
			Leading = React.createElement(
				Foundation.View,
				{
					tag = "col align-x-center align-y-center size-1000-1000",
					LayoutOrder = 1
				},
				{
					LeadingSkeleton = React.createElement(Foundation.Skeleton, {
						Size = UDim2.fromOffset(v5.Size.Size_600, v5.Size.Size_600),
						radius = radius.Small
					})
				}
			),
			Name = React.createElement(
				Foundation.View,
				{
					tag = "row align-y-center fill size-0-full padding-x-small",
					LayoutOrder = 2
				},
				{
					NameSkeleton = React.createElement(Foundation.View, {
						Size = UDim2.new(1, 0, 0, v5.Size.Size_350),
						sizeConstraint = { MaxSize = Vector2.new(200, 1e999) }
					}, {
						Bar = React.createElement(Foundation.Skeleton, {
							Size = UDim2.fromScale(1, 1),
							radius = radius.Small
						})
					})
				}
			)
		}
	)
end

local function GroupSidebarSkeleton()
	local v5 = Foundation.Hooks.useTokens()
	local children = {}

	for i = 1, 3 do
		children[`Row_{i}`] = React.createElement(SkeletonRow, { layoutOrder = i })
	end

	return React.createElement(Foundation.View, {
		tag = "col gap-xxsmall size-full-0 auto-y",
		padding = {
			left = UDim.new(0, v5.Padding.Medium),
			right = UDim.new(0, v5.Padding.Medium)
		},
		testId = "GroupSidebar.Skeleton"
	}, children)
end

return GroupSidebarSkeleton
