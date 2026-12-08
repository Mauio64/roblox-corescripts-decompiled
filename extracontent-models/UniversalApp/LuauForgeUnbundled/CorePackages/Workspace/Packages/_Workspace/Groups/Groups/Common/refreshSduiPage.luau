local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Promise")
require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SduiSharedUtilities")
require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Signals")

require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/getGroupSduiPageConfig")
local sidebarChangeCounts = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/sidebarChangeCounts")
require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/Types")

local function refreshSduiPage(p2, p3, p4, p5, p6)
	local function read()
		if p4 then
			return sidebarChangeCounts.fetchCounted(p2, p4, true, p5, p6)
		end

		return sidebarChangeCounts.fetchRefresh(p2, p6)
	end

	local v5, v6

	if p4 then
		v5, v6 = sidebarChangeCounts.fetchCounted(p2, p4, true, p5, p6)
	else
		v5, v6 = sidebarChangeCounts.fetchRefresh(p2, p6)
	end

	if v6 then
		local function readAgainIfOutdated()
			return Promise.defer(function(callback)
				local v7

				if p3 or sidebarChangeCounts.isOutdated(p2.configKey) then
					v7 = if p4 then sidebarChangeCounts.fetchCounted(p2, p4, true, p5, p6) else sidebarChangeCounts.fetchRefresh(p2, p6)
				end

				callback(v7)
			end)
		end

		v5 = v5:andThen(readAgainIfOutdated, readAgainIfOutdated)
	end

	return v5:catch(function() end)
end

return refreshSduiPage
