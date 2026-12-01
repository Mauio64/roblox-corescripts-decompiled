local CorePackages = game:GetService("CorePackages")

require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")
require("@luauforge/bundled/dSk")
require(CorePackages.Packages.Thumbnailing)
require("@luauforge/bundled/dWI")

return {
	AnimationTrackWithConnectionsTypes = {
		ToolHold = "ToolHold",
		LookAround = "LookAround",
		Mood = "Mood",
		MainBody = "MainBody",
		CameraStream = "CameraStream"
	}
}
