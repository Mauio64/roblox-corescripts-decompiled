local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/Foundation")
local useTokens = Foundation.Hooks.useTokens
local text = Foundation.Text
local icon = Foundation.Icon
local iconSize = Foundation.Enums.IconSize
local statusIndicator = Foundation.StatusIndicator
local statusIndicatorVariant = Foundation.Enums.StatusIndicatorVariant
local Constants = require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/FlyoutSidePanel/Constants")

local FFlagFlyoutUseFoundationPrimaryNavItem = require("@game/CorePackages/Workspace/Packages/_Index/FlyoutSidePanel/FlyoutSidePanel/Flags/FFlagFlyoutUseFoundationPrimaryNavItem")

local getTestId = if not FFlagFlyoutUseFoundationPrimaryNavItem then require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/RoactUtils").getTestId else nil

local fFlagLuaAppAddTestIdsForArrow = require("@game/CorePackages/Workspace/Packages/_Workspace/FlyoutSidePanel/SharedFlags").FFlagLuaAppAddTestIdsForArrow

local function PrimaryNavigationItem(props)
	local v5 = useTokens()
	local v6

	if props.icon then
		v6 = React.createElement(Foundation.View, {
			tag = "auto-xy padding-small",
			LayoutOrder = 1
		}, {
			Icon = React.createElement(icon, {
				style = v5.Color.Content.Emphasis,
				name = props.icon,
				size = iconSize.Medium
			})
		})
	end

	local v7

	if props.text then
		v7 = React.createElement(text, {
			LayoutOrder = 2,
			Text = props.text,
			tag = "auto-xy padding-y-small text-align-x-left text-truncate-end text-title-large text-wrap content-emphasis"
		})
	end

	local createElement = React.createElement
	local view = Foundation.View
	local v8 = { tag = "size-full-0 auto-y", LayoutOrder = props.layoutOrder }
	local v10

	if FFlagFlyoutUseFoundationPrimaryNavItem then
		local createElement2 = React.createElement
		local view2 = Foundation.View
		local v11 = {
			tag = "row align-y-center gap-small size-full-0 auto-y radius-medium",
			onActivated = props.onActivated,
			testId = 0
		}
		local v12 = if fFlagLuaAppAddTestIdsForArrow and props.testId then `--core-ui-flyout-nav-item-{props.testId}` else nil
		v11.testId = v12
		v10 = createElement2(view2, v11, { IconContainer = v6, Text = v7 })
	else
		local createElement2 = React.createElement
		local v12 = {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Text = "",
			[React.Event.Activated] = props.onActivated
		}
		local tag = React.Tag
		local v13 = if fFlagLuaAppAddTestIdsForArrow then getTestId("core-ui-flyout-nav-item", props.testId) else nil
		v12[tag] = v13
		v10 = createElement2("TextButton", v12, {
			UIListLayout = React.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				SortOrder = Enum.SortOrder.LayoutOrder,
				HorizontalAlignment = Enum.HorizontalAlignment.Left,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				Padding = UDim.new(0, v5.Gap.Small)
			}),
			IconContainer = v6,
			Text = v7
		})
	end

	local v11 = if props.notificationCount then React.createElement(statusIndicator, {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -v5.Gap.Medium, 0.5, 0),
		LayoutOrder = 3,
		value = props.notificationCount,
		variant = statusIndicatorVariant.Emphasis,
		max = Constants.MAX_SHOWN_STATUS_INDICATOR_COUNT
	}) else nil
	return createElement(view, v8, {
		PrimaryNavigationButton = v10,
		StatusIndicator = v11
	})
end

return PrimaryNavigationItem
