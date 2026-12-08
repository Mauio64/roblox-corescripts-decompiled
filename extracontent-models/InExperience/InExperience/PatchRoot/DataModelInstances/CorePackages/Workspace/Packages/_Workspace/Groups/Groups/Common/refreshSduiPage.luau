local Groups = script:FindFirstAncestor("Groups")
local parent = Groups.Parent

local Promise = require(parent.Promise)
require(parent.SduiSharedUtilities)
require(parent.Signals)

require(Groups.Common.getGroupSduiPageConfig)
local sidebarChangeCounts = require(Groups.Common.sidebarChangeCounts)
require(Groups.Common.Types)

local function refreshSduiPage(p, flag: boolean?, p2, p3: number?, p4)
	local function read() -- 1 equivalent call inferred from this helper
		if p2 then
			return sidebarChangeCounts.fetchCounted(p, p2, true, p3, p4)
		end

		return sidebarChangeCounts.fetchRefresh(p, p4)
	end

	local v, v2

	if p2 then
		v, v2 = sidebarChangeCounts.fetchCounted(p, p2, true, p3, p4)
	else
		v, v2 = sidebarChangeCounts.fetchRefresh(p, p4)
	end

	if v2 then
		local function readAgainIfOutdated()
			return Promise.defer(function(callback)
				local v3

				if flag or sidebarChangeCounts.isOutdated(p.configKey) then
					v3 = read() -- inferred equivalent call
				end

				callback(v3)
			end)
		end

		v = v:andThen(readAgainIfOutdated, readAgainIfOutdated)
	end

	return v:catch(function() end)
end

return refreshSduiPage
