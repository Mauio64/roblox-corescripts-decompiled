local isVRAppBuild = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/AppCommonLib").IsVRAppBuild

local FFlagEnableQuestWebTasks = require("@game/CorePackages/Workspace/Packages/_Workspace/VrCommon/VrCommon/Flags/FFlagEnableQuestWebTasks")

local function isAvailable()
	return FFlagEnableQuestWebTasks and isVRAppBuild()
end

return isAvailable
