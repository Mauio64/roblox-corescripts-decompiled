local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Foundation")

local iconName = Foundation.Enums.IconName

local function backButton(props, p2)
	return React.createElement(Foundation.IconButton, {
		icon = iconName.ChevronLargeLeft,
		size = Foundation.Enums.InputSize.Medium,
		variant = Foundation.Enums.ButtonVariant.Utility,
		isCircular = true,
		onActivated = props.onBack,
		LayoutOrder = p2,
		testId = "GroupSidebar.Back"
	})
end

local function createAction(props, p2)
	return React.createElement(Foundation.View, {
		tag = "row align-y-center auto-xy",
		LayoutOrder = 3
	}, {
		Tooltip = React.createElement(Foundation.Tooltip, {
			title = props.createLabel or ""
		}, { Create = p2 })
	})
end

local function CompactHeaderBar(props)
	return React.createElement(
		Foundation.View,
		{
			tag = "col size-full-0 auto-y",
			LayoutOrder = props.LayoutOrder,
			testId = "GroupSidebar.Header"
		},
		{
			Bar = React.createElement(
				Foundation.View,
				{
					tag = "row align-y-center gap-small size-full-1400 padding-x-medium",
					LayoutOrder = 1
				},
				{
					Back = backButton(props, 1),
					Label = React.createElement(
						Foundation.View,
						{ tag = "row align-y-center fill size-0-full", LayoutOrder = 2 },
						{
							Title = React.createElement(Foundation.Text, {
								Text = props.title,
								tag = "size-full-0 auto-y text-heading-medium text-align-x-left text-truncate-end content-emphasis",
								testId = "GroupSidebar.Title"
							})
						}
					),
					Actions = createAction(props, React.createElement(Foundation.IconButton, {
						icon = iconName.PlusSmall,
						size = Foundation.Enums.InputSize.Medium,
						variant = Foundation.Enums.ButtonVariant.Utility,
						isCircular = true,
						onActivated = props.onCreate,
						isDisabled = not props.canCreate,
						testId = "GroupSidebar.Create"
					}))
				}
			),
			Divider = React.createElement(
				Foundation.View,
				{
					tag = "size-full-0 auto-y padding-x-large padding-top-xsmall",
					LayoutOrder = 2
				},
				{
					Line = React.createElement(Foundation.Divider, {})
				}
			)
		}
	)
end

local function GroupSidebarHeaderBar(props)
	local v5 = Foundation.Hooks.useTokens()

	if props.isCompactTouch then
		return React.createElement(CompactHeaderBar, props)
	end

	local udim = UDim.new(0, v5.Padding.Medium)
	local createElement = React.createElement
	local view = Foundation.View
	local v6 = {
		tag = "col size-full-0 auto-y",
		padding = { top = udim, left = udim, right = udim },
		LayoutOrder = props.LayoutOrder,
		testId = "GroupSidebar.Header"
	}

	local createElement2 = React.createElement
	local view2 = Foundation.View

	local v8 = {
		Back = React.createElement(Foundation.View, {
			tag = "size-1000-1000",
			LayoutOrder = 1
		}, {
			Button = backButton(props)
		}),
		Label = React.createElement(
			Foundation.View,
			{ tag = "fill size-0-full padding-x-small", LayoutOrder = 2 },
			{
				Title = React.createElement(Foundation.Text, {
					Text = props.title,
					tag = "size-full text-title-large text-align-x-left text-truncate-end content-emphasis",
					testId = "GroupSidebar.Title"
				})
			}
		),
		Actions = 0
	}

	local createElement3 = React.createElement
	local view3 = Foundation.View

	local v11 = if props.canCreate then props.onCreate else nil
	v8.Actions = createAction(props, createElement3(view3, {
		tag = "col align-x-center align-y-center size-600-600 radius-small",
		onActivated = v11,
		isDisabled = not props.canCreate,
		GroupTransparency = not props.canCreate and 0.5 or nil,
		testId = "GroupSidebar.Create"
	}, {
		Icon = React.createElement(Foundation.Icon, {
			name = iconName.PlusSmall,
			size = Foundation.Enums.IconSize.Large,
			style = v5.Color.Content.Emphasis
		})
	}))
	return createElement(view, v6, {
		Bar = createElement2(
			view2,
			{
				tag = "row align-y-center size-full-1000 padding-left-xsmall padding-right-small",
				LayoutOrder = 1
			},
			v8
		),
		Divider = React.createElement(Foundation.View, {
			tag = "size-full-0 auto-y",
			padding = {
				top = udim,
				left = UDim.new(0, v5.Padding.XSmall),
				right = UDim.new(0, v5.Padding.XSmall)
			},
			LayoutOrder = 2
		}, {
			Line = React.createElement(Foundation.Divider, {})
		})
	})
end

return GroupSidebarHeaderBar
