local Groups = script:FindFirstAncestor("Groups")
local parent = Groups.Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)

local constants = require(Groups.Common.constants)

local View = Foundation.View
local Skeleton = Foundation.Skeleton
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens

local function GroupHeaderSkeleton()
	local v = useTokens()

	return React.createElement(
		View,
		{ tag = "col align-x-center size-full-0 auto-y", testId = "GroupPageFrame.HeaderSkeleton" },
		{
			Body = React.createElement(View, {
				tag = "col gap-large size-full-0 auto-y",
				padding = Vector2.new(v.Size.Size_800, v.Padding.Large),
				sizeConstraint = {
					MaxSize = Vector2.new(constants.COMMUNITY_CONTENT_MAX_WIDTH + 2 * v.Size.Size_800, 1e999)
				},
				testId = "GroupPageFrame.HeaderSkeleton.Body"
			}, {
				Identity = React.createElement(
					View,
					{ LayoutOrder = 1, tag = "row align-y-center gap-medium size-full-0 auto-y" },
					{
						Emblem = React.createElement(Skeleton, {
							LayoutOrder = 1,
							Size = UDim2.fromOffset(72, 72),
							radius = Radius.Medium
						}),
						Titles = React.createElement(
							View,
							{ LayoutOrder = 2, tag = "col fill gap-xsmall size-0-0 auto-y" },
							{
								Name = React.createElement(Skeleton, {
									LayoutOrder = 1,
									Size = UDim2.new(0.6, 0, 0, 28),
									radius = Radius.Medium
								}),
								Owner = React.createElement(Skeleton, {
									LayoutOrder = 2,
									Size = UDim2.new(0.3, 0, 0, 16),
									radius = Radius.Medium
								})
							}
						)
					}
				),
				Pills = React.createElement(View, {
					LayoutOrder = 2,
					tag = "row gap-small size-full-0 auto-y"
				}, {
					Members = React.createElement(Skeleton, {
						LayoutOrder = 1,
						Size = UDim2.fromOffset(96, 32),
						radius = Radius.Circle
					}),
					Rank = React.createElement(Skeleton, {
						LayoutOrder = 2,
						Size = UDim2.fromOffset(96, 32),
						radius = Radius.Circle
					})
				}),
				Description = React.createElement(View, {
					LayoutOrder = 3,
					tag = "size-full-0 auto-y"
				}, {
					Line = React.createElement(Skeleton, {
						Size = UDim2.new(0.8, 0, 0, 16),
						radius = Radius.Medium
					})
				})
			})
		}
	)
end

return React.memo(GroupHeaderSkeleton)
