local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Foundation")

local constants = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/constants")

local view = Foundation.View
local skeleton = Foundation.Skeleton
local radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens

local function GroupHeaderSkeleton()
	local v5 = useTokens()

	return React.createElement(
		view,
		{
			tag = "col align-x-center size-full-0 auto-y",
			testId = "GroupPageFrame.HeaderSkeleton"
		},
		{
			Body = React.createElement(view, {
				tag = "col gap-large size-full-0 auto-y",
				padding = Vector2.new(v5.Size.Size_800, v5.Padding.Large),
				sizeConstraint = {
					MaxSize = Vector2.new(constants.COMMUNITY_CONTENT_MAX_WIDTH + 2 * v5.Size.Size_800, 1e999)
				},
				testId = "GroupPageFrame.HeaderSkeleton.Body"
			}, {
				Identity = React.createElement(
					view,
					{
						LayoutOrder = 1,
						tag = "row align-y-center gap-medium size-full-0 auto-y"
					},
					{
						Emblem = React.createElement(skeleton, {
							LayoutOrder = 1,
							Size = UDim2.fromOffset(72, 72),
							radius = radius.Medium
						}),
						Titles = React.createElement(
							view,
							{
								LayoutOrder = 2,
								tag = "col fill gap-xsmall size-0-0 auto-y"
							},
							{
								Name = React.createElement(skeleton, {
									LayoutOrder = 1,
									Size = UDim2.new(0.6, 0, 0, 28),
									radius = radius.Medium
								}),
								Owner = React.createElement(skeleton, {
									LayoutOrder = 2,
									Size = UDim2.new(0.3, 0, 0, 16),
									radius = radius.Medium
								})
							}
						)
					}
				),
				Pills = React.createElement(
					view,
					{ LayoutOrder = 2, tag = "row gap-small size-full-0 auto-y" },
					{
						Members = React.createElement(skeleton, {
							LayoutOrder = 1,
							Size = UDim2.fromOffset(96, 32),
							radius = radius.Circle
						}),
						Rank = React.createElement(skeleton, {
							LayoutOrder = 2,
							Size = UDim2.fromOffset(96, 32),
							radius = radius.Circle
						})
					}
				),
				Description = React.createElement(view, {
					LayoutOrder = 3,
					tag = "size-full-0 auto-y"
				}, {
					Line = React.createElement(skeleton, {
						Size = UDim2.new(0.8, 0, 0, 16),
						radius = radius.Medium
					})
				})
			})
		}
	)
end

return React.memo(GroupHeaderSkeleton)
