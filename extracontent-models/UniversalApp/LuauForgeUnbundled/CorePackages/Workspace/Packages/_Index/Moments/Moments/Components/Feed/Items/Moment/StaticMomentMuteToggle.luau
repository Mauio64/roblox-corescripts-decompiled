local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")

local PlayButtonMuteToggle = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/Items/Moment/PlayButtonMuteToggle")
local PlaybackToggleIndicatorLayout = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/Items/Moment/PlaybackToggleIndicatorLayout")

local view = Foundation.View

local function StaticMomentMuteToggle()
	return React.createElement(
		view,
		{
			tag = "position-center-center anchor-center-center",
			Size = UDim2.fromOffset(PlaybackToggleIndicatorLayout.CIRCLE_SIZE, PlaybackToggleIndicatorLayout.CIRCLE_SIZE),
			BackgroundTransparency = 1,
			ZIndex = PlaybackToggleIndicatorLayout.ZINDEX
		},
		{ MuteToggle = React.createElement(PlayButtonMuteToggle) }
	)
end

return StaticMomentMuteToggle
