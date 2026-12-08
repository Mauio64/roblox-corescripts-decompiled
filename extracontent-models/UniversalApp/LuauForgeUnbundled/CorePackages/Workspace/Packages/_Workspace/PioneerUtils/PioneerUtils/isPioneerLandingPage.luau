local fFlagEnablePioneerLandingPageLayout = require("@game/CorePackages/Workspace/Packages/_Workspace/PioneerUtils/SharedFlags").FFlagEnablePioneerLandingPageLayout
local isPioneerLaunch = require("@game/CorePackages/Workspace/Packages/_Workspace/PioneerUtils/PioneerUtils/isPioneerLaunch")

local function isPioneerLandingPage()
	return fFlagEnablePioneerLandingPageLayout and isPioneerLaunch()
end

return isPioneerLandingPage
