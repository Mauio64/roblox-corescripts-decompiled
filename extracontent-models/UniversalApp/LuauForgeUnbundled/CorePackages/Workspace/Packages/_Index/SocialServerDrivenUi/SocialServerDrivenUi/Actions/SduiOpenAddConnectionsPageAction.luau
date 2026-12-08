local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialServerDrivenUi/RobloxAppEnums").AppPage
require("@game/CorePackages/Workspace/Packages/_Workspace/SocialServerDrivenUi/SduiCoreSystem")

return function(p2, p3, p4, p5)
	p4.dependencies.getNavigation().navigate(appPage.CoHubAddConnections)
end
