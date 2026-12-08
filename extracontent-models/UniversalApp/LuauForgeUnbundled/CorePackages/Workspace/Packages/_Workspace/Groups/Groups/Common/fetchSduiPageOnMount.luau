local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SduiSharedUtilities")
require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Signals")

require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/getGroupSduiPageConfig")
local refreshSduiPage = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/refreshSduiPage")
local sidebarChangeCounts = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/sidebarChangeCounts")

local function fetchSduiPageOnMount(p2, p3, p4, callback)
	local configKey = p2.configKey
	local v5 = not (callback == nil) and sidebarChangeCounts.missedWebViewReturn(configKey, callback(false))

	if v5 or sidebarChangeCounts.isOutdated(configKey) or SduiSharedUtilities.getSduiApiStore().isInFlight(configKey) then
		refreshSduiPage(p2, v5, p3, p4, callback)
	else
		sidebarChangeCounts.fetchCounted(p2, p3, false, p4, callback)
	end
end

return fetchSduiPageOnMount
