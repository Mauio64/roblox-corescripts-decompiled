local parent = script:FindFirstAncestor("Groups").Parent
require(parent.Signals)
local SduiSharedUtilities = require(parent.SduiSharedUtilities)

local function getSidebarEntryIdentifier(p: string, p2): nil | string
	local sduiApiStore = SduiSharedUtilities.getSduiApiStore()

	if sduiApiStore.getRootConfig(p, p2, `{p}_groupSidebar`) == nil and sduiApiStore.getRootConfig(p, p2, p) ~= nil then
		return nil
	end

	return "groupSidebar"
end

return getSidebarEntryIdentifier
