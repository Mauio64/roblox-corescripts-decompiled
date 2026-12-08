local parent = script:FindFirstAncestor("Moments").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local PlayButtonMuteToggle = require(script.Parent.PlayButtonMuteToggle)
local PlaybackToggleIndicatorLayout = require(script.Parent.PlaybackToggleIndicatorLayout)

local View = Foundation.View

local function StaticMomentMuteToggle()
	return React.createElement(
		View,
		{
			tag = "position-center-center anchor-center-center",
			Size = UDim2.fromOffset(
				PlaybackToggleIndicatorLayout.CIRCLE_SIZE,
				PlaybackToggleIndicatorLayout.CIRCLE_SIZE
			),
			BackgroundTransparency = 1,
			ZIndex = PlaybackToggleIndicatorLayout.ZINDEX
		},
		{
			MuteToggle = React.createElement(PlayButtonMuteToggle)
		}
	)
end

return StaticMomentMuteToggle
