local parent = script:FindFirstAncestor("PioneerUtils").Parent

local SharedFlags = require(parent.SharedFlags)
local FFlagEnablePioneerLandingPageLayout = SharedFlags.FFlagEnablePioneerLandingPageLayout
local isPioneerLaunch = require(script.Parent.isPioneerLaunch)

local function isPioneerLandingPage()
	return FFlagEnablePioneerLandingPageLayout and isPioneerLaunch()
end

return isPioneerLandingPage
