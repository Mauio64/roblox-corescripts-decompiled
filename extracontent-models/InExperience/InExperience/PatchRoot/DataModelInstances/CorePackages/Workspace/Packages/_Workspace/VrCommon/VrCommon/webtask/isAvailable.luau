local VrCommon = script:FindFirstAncestor("VrCommon")
local parent = VrCommon.Parent

local AppCommonLib = require(parent.AppCommonLib)
local IsVRAppBuild = AppCommonLib.IsVRAppBuild

local FFlagEnableQuestWebTasks = require(VrCommon.Flags.FFlagEnableQuestWebTasks)

local function isAvailable()
	return FFlagEnableQuestWebTasks and IsVRAppBuild()
end

return isAvailable
