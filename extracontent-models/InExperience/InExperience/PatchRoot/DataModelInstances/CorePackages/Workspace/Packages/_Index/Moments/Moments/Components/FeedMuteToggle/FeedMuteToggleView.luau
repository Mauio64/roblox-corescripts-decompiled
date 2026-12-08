local parent = script:FindFirstAncestor("Moments").Parent

local BuilderIcons = require(parent.BuilderIcons)
local Foundation = require(parent.Foundation)
local React = require(parent.React)

require(script.Parent.getFeedMuteVariant)

local IconButton = Foundation.IconButton
local InputSize = Foundation.Enums.InputSize
local View = Foundation.View

local function FeedMuteToggleView(props)
	local isCircular = props.placement == "PlayButton"
	local createElement = React.createElement
	local icon

	if props.isMuted then
		icon = BuilderIcons.Icon.SpeakerSlash
	else
		icon = BuilderIcons.Icon.Speaker
	end

	local size

	if isCircular then
		size = InputSize.Large
	else
		size = InputSize.Medium
	end

	local element = createElement(IconButton, {
		icon = icon,
		isCircular = isCircular,
		size = size,
		onActivated = props.onActivated,
		LayoutOrder = props.LayoutOrder,
		testId = isCircular and "--moments-feed-mute-toggle" or "--moments-feed-mute-toggle-under-more"
	})

	if isCircular then
		return React.createElement(View, { tag = "auto-xy radius-circle bg-over-media-0" }, {
			Button = element
		})
	end

	return element
end

return FeedMuteToggleView
