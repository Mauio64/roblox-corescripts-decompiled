require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Signals")
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SduiSharedUtilities")

local function getSidebarEntryIdentifier(p2, p3): nil | string
	local sduiApiStore = SduiSharedUtilities.getSduiApiStore()

	if
		sduiApiStore.getRootConfig(p2, p3, `{p2}_groupSidebar`) == nil
		and sduiApiStore.getRootConfig(p2, p3, p2) ~= nil
	then
		return nil
	end

	return "groupSidebar"
end

return getSidebarEntryIdentifier
