local parent = script:FindFirstAncestor("SocialServerDrivenUi").Parent
local RobloxAppEnums = require(parent.RobloxAppEnums)
local AppPage = RobloxAppEnums.AppPage
require(parent.SduiCoreSystem)

return function(_, _, p, _)
	p.dependencies.getNavigation().navigate(AppPage.CoHubAddConnections)
end
