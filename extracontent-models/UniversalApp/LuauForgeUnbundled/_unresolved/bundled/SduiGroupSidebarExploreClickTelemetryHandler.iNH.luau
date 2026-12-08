require("@luauforge/bundled/iMr")
local actions = require("@luauforge/bundled/iMD").getGroupSidebar().actions

local function SduiGroupSidebarExploreClickTelemetryHandler(p2, p3, p4)
	actions.exploreClicked(p4.configKey)
end

return SduiGroupSidebarExploreClickTelemetryHandler
