local BuilderIcons = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/BuilderIcons")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")

require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/FeedMuteToggle/getFeedMuteVariant")

local iconButton = Foundation.IconButton
local inputSize = Foundation.Enums.InputSize
local view = Foundation.View

local function FeedMuteToggleView(props)
	local v5 = props.placement == "PlayButton"
	local createElement = React.createElement
	local v8 = if props.isMuted then BuilderIcons.Icon.SpeakerSlash else BuilderIcons.Icon.Speaker

	local v9 = if v5 then inputSize.Large else inputSize.Medium
	local element = createElement(iconButton, {
		icon = v8,
		isCircular = v5,
		size = v9,
		onActivated = props.onActivated,
		LayoutOrder = props.LayoutOrder,
		testId = v5 and "--moments-feed-mute-toggle" or "--moments-feed-mute-toggle-under-more"
	})

	if v5 then
		return React.createElement(view, {
			tag = "auto-xy radius-circle bg-over-media-0"
		}, {
			Button = element
		})
	end

	return element
end

return FeedMuteToggleView
