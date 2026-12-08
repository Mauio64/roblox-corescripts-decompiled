local CorePackages = game:GetService("CorePackages")
local Packages = CorePackages.Packages
local React = require(Packages.React)
local Foundation = require(Packages.Foundation)

local function LuauHeapHelpView(props)
	local v = React.createElement(Foundation.IconButton, {
		icon = Foundation.Enums.IconName.CircleI,
		size = Foundation.Enums.InputSize.XSmall,
		variant = Foundation.Enums.ButtonVariant.Utility,
		onActivated = props.onToggle,
		ref = props.anchorRef,
		testId = "--luau-heap-help-button"
	})

	local createElement = React.createElement
	local root = Foundation.Popover.Root
	local v2 = { isOpen = props.isOpen, testId = "--luau-heap-help" }

	if not props.isOpen then
		v = React.createElement(
			Foundation.Tooltip,
			{
				title = `About {props.title}`,
				side = Foundation.Enums.PopoverSide.Bottom,
				align = Foundation.Enums.PopoverAlign.End,
				testId = "--luau-heap-help-tooltip"
			},
			{ Button = v }
		)
	end

	local children = {
		Trigger = v,
		Anchor = React.createElement(Foundation.Popover.Anchor, { anchorRef = props.anchorRef }),
		Content = 0
	}

	local createElement2 = React.createElement
	local content = Foundation.Popover.Content
	local v3 = {
		side = Foundation.Enums.PopoverSide.Bottom,
		align = Foundation.Enums.PopoverAlign.End,
		hasArrow = false,
		onPressedOutside = props.onClose,
		ref = props.focusRef
	}

	local createElement3 = React.createElement
	local view = Foundation.View
	local v4 = {
		Size = UDim2.fromOffset(props.width, 0),
		tag = "col gap-small auto-y padding-medium"
	}

	local createElement4 = React.createElement
	local view2 = Foundation.View

	local v5 = {
		Title = React.createElement(Foundation.Text, {
			Text = props.title,
			tag = "fill size-0-0 auto-y text-label-small text-wrap text-align-x-left content-default",
			LayoutOrder = 1
		}),
		Close = 0
	}
	local close

	if props.showClose then
		close = React.createElement(Foundation.IconButton, {
			icon = Foundation.Enums.IconName.X,
			size = Foundation.Enums.InputSize.XSmall,
			variant = Foundation.Enums.ButtonVariant.Utility,
			onActivated = props.onClose,
			LayoutOrder = 2,
			testId = "--luau-heap-help-close"
		})
	end

	v5.Close = close
	children.Content = createElement2(content, v3, {
		Body = createElement3(view, v4, {
			Header = createElement4(
				view2,
				{ tag = "row align-y-center gap-small size-full-0 auto-y", LayoutOrder = 1 },
				v5
			),
			Explanation = React.createElement(Foundation.ScrollView, {
				Size = UDim2.new(1, 0, 0, props.textHeight),
				scroll = {
					AutomaticCanvasSize = Enum.AutomaticSize.Y,
					CanvasSize = UDim2.fromOffset(0, props.contentHeight),
					ScrollingDirection = Enum.ScrollingDirection.Y
				},
				selection = { Selectable = true },
				scrollingFrameRef = props.scrollRef,
				layout = {
					FillDirection = Enum.FillDirection.Vertical,
					SortOrder = Enum.SortOrder.LayoutOrder
				},
				LayoutOrder = 2,
				testId = "--luau-heap-help-explanation"
			}, {
				Text = React.createElement(Foundation.Text, {
					Text = props.text,
					tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left text-align-y-top content-default"
				})
			})
		})
	})
	return createElement(root, v2, children)
end

return LuauHeapHelpView
