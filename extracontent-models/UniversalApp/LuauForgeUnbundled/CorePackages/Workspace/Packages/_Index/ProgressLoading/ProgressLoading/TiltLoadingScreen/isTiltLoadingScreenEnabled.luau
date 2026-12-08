local fFlagEnableTiltLoadingScreen = require("@game/CorePackages/Workspace/Packages/_Workspace/ProgressLoading/SharedFlags").FFlagEnableTiltLoadingScreen
local isPioneerLaunch = require("@game/CorePackages/Workspace/Packages/_Workspace/ProgressLoading/PioneerUtils").isPioneerLaunch

local function isTiltLoadingScreenEnabled()
	return fFlagEnableTiltLoadingScreen or isPioneerLaunch()
end

return isTiltLoadingScreenEnabled
