return {
	VRControllerModel = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/VrCommon/VRControllerModel"),
	LaserPointer = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/VrCommon/LaserPointer"),
	Panel3D = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/VrCommon/Panel3D"),
	VRUtil = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/VrCommon/VRUtil"),
	VRHub = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/VrCommon/VRHub"),
	FIntSafetyBubbleRadius = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/VrCommon/FIntSafetyBubbleRadius"),
	FIntSafetyBubbleTransparencyPercent = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/VrCommon/FIntSafetyBubbleTransparencyPercent"),
	getWebTask = function()
		return require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/VrCommon/webtask")
	end
}
