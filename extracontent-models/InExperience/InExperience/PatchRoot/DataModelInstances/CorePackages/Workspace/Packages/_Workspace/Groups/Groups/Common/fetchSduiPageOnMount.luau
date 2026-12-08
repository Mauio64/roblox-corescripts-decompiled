local Groups = script:FindFirstAncestor("Groups")
local parent = Groups.Parent

local SduiSharedUtilities = require(parent.SduiSharedUtilities)
require(parent.Signals)

require(Groups.Common.getGroupSduiPageConfig)
local refreshSduiPage = require(Groups.Common.refreshSduiPage)
local sidebarChangeCounts = require(Groups.Common.sidebarChangeCounts)

local function fetchSduiPageOnMount(p, p2, p3: number?, callback)
	local configKey = p.configKey
	local v

	if callback == nil then
		v = false
	else
		v = sidebarChangeCounts.missedWebViewReturn(configKey, callback(false))
	end

	if
		v
		or sidebarChangeCounts.isOutdated(configKey)
		or SduiSharedUtilities.getSduiApiStore().isInFlight(configKey)
	then
		refreshSduiPage(p, v, p2, p3, callback)
	else
		sidebarChangeCounts.fetchCounted(p, p2, false, p3, callback)
	end
end

return fetchSduiPageOnMount
