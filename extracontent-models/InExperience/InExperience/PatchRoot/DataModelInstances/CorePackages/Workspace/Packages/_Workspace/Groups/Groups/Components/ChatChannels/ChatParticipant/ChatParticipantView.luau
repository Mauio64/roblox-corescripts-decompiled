local parent = script:FindFirstAncestor("Groups").Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
require(script.Parent.Parent.ChatOverflowMenuView)
local ChatOverflowMenuContainer = require(script.Parent.Parent.ChatOverflowMenuContainer)

local function ChatParticipantView(props)
	local icon = props.icon
	local createElement = React.createElement
	local view = Foundation.View
	local v = {
		tag = "row align-y-center gap-medium size-full-0 auto-y padding-x-small padding-y-medium",
		LayoutOrder = props.LayoutOrder,
		testId = props.testId
	}
	local icon2

	if icon.iconType == "user" then
		icon2 = React.createElement(Foundation.Avatar, {
			userId = icon.iconTargetId,
			size = Foundation.Enums.AvatarSize.Medium,
			LayoutOrder = 1,
			testId = `{props.testId}--icon`
		})
	else
		icon2 = React.createElement(Foundation.Text, {
			Text = icon.iconText,
			tag = "size-1000-1000 text-label-medium text-no-wrap text-align-x-center text-align-y-center text-truncate-end radius-medium bg-shift-200 content-default",
			LayoutOrder = 1,
			testId = `{props.testId}--icon`
		})
	end

	local createElement2 = React.createElement
	local view2 = Foundation.View

	local createElement3 = React.createElement
	local view3 = Foundation.View

	local v3 = {
		Title = React.createElement(Foundation.Text, {
			Text = props.title,
			tag = "shrink auto-xy text-title-medium text-no-wrap text-align-x-left text-truncate-split content-default",
			LayoutOrder = 1,
			testId = `{props.testId}--title`
		}),
		TitlePill = 0
	}
	local titlePill

	if props.titlePill then
		titlePill = React.createElement(Foundation.Badge, {
			text = props.titlePill.label,
			variant = props.titlePill.variant or Foundation.Enums.BadgeVariant.Standard,
			shape = Foundation.Enums.BadgeShape.Pill,
			size = Foundation.Enums.BadgeSize.XSmall,
			LayoutOrder = 2,
			testId = `{props.testId}--pill`
		})
	end

	v3.TitlePill = titlePill
	local v4 = {
		TitleRow = createElement3(
			view3,
			{ tag = "row align-y-center gap-small size-full-0 auto-y", LayoutOrder = 1 },
			v3
		),
		Description = 0
	}
	local description

	if props.description ~= "" then
		description = React.createElement(Foundation.Text, {
			Text = props.description,
			tag = "size-full-0 auto-y text-body-medium text-no-wrap text-align-x-left text-truncate-split content-muted",
			LayoutOrder = 2,
			testId = `{props.testId}--description`
		})
	end

	v4.Description = description
	local v2 = {
		Icon = icon2,
		Details = createElement2(view2, { tag = "col fill size-0-0 auto-y", LayoutOrder = 2 }, v4),
		CTA = 0,
		Overflow = 0
	}
	local cta

	if props.ctaButton then
		cta = React.createElement(Foundation.Button, {
			text = props.ctaButton.title,
			onActivated = props.ctaButton.action,
			variant = props.ctaButton.type,
			size = Foundation.Enums.InputSize.Small,
			LayoutOrder = 3,
			testId = `{props.testId}--cta`
		})
	end

	v2.CTA = cta
	local overflow

	if #props.menu.menuItems > 0 then
		overflow = React.createElement(ChatOverflowMenuContainer, {
			menuItems = props.menu.menuItems,
			isMenuOpen = props.menu.isMenuOpen,
			onToggleMenu = props.menu.onToggleMenu,
			onCloseMenu = props.menu.onCloseMenu,
			LayoutOrder = 4,
			testId = props.testId
		})
	end

	v2.Overflow = overflow
	return createElement(view, v, v2)
end

return ChatParticipantView
