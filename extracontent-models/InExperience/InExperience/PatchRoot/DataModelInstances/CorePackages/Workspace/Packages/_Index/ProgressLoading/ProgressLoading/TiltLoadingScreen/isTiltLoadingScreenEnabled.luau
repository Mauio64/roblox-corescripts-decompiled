local parent = script:FindFirstAncestor("ProgressLoading").Parent

local SharedFlags = require(parent.SharedFlags)
local FFlagEnableTiltLoadingScreen = SharedFlags.FFlagEnableTiltLoadingScreen
local PioneerUtils = require(parent.PioneerUtils)
local isPioneerLaunch = PioneerUtils.isPioneerLaunch

local function isTiltLoadingScreenEnabled()
	return FFlagEnableTiltLoadingScreen or isPioneerLaunch()
end

return isTiltLoadingScreenEnabled
