local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")

local FeedMuteToggleContainer = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/FeedMuteToggle/FeedMuteToggleContainer")

local view = Foundation.View

local function PlayButtonMuteToggle()
	return React.createElement(
		view,
		{
			tag = "position-top-center anchor-bottom-center auto-xy padding-bottom-large"
		},
		{
			Toggle = React.createElement(FeedMuteToggleContainer, { placement = "PlayButton" })
		}
	)
end

return PlayButtonMuteToggle
