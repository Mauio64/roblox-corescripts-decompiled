local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)

local function AnimationAutoplayView(props)
	return React.createElement(
		"Frame",
		{
			ref = props.frameRef,
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1
		},
		{
			Thumbnail = React.createElement("Frame", {
				ref = props.thumbnailRef,
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Visible = not props.isShowingPreview,
				[React.Tag] = "data-testid=animation-autoplay-thumbnail"
			}, props.children),
			StageHost = React.createElement("Frame", {
				ref = props.stageHostRef,
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				[React.Tag] = "data-testid=animation-autoplay-stage-host"
			}),
			Overlay = props.overlay
		}
	)
end

return AnimationAutoplayView
