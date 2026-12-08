local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local FeedMuteToggleContainer = require(Moments.Components.FeedMuteToggle.FeedMuteToggleContainer)

local View = Foundation.View

local function PlayButtonMuteToggle()
	return React.createElement(
		View,
		{ tag = "position-top-center anchor-bottom-center auto-xy padding-bottom-large" },
		{
			Toggle = React.createElement(FeedMuteToggleContainer, { placement = "PlayButton" })
		}
	)
end

return PlayButtonMuteToggle
