local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/DataHydration")
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SduiSharedUtilities")

local v5 = {}
local signal, v6 = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Signals").createSignal(0)
local v7 = {}

local function readCount()
	return DataHydration.Group.getGroupInfoStore(false).membershipChangeCount(false)
end

return {
	isOutdated = function(p2): boolean
		local v8 = v5[p2]
		return v8 ~= nil and v8 ~= DataHydration.Group.getGroupInfoStore(false).membershipChangeCount(false)
	end,
	countForRequest = function(p2)
		if SduiSharedUtilities.getSduiApiStore().isInFlight(p2) then
			return nil
		end

		return (DataHydration.Group.getGroupInfoStore(false).membershipChangeCount(false))
	end,
	markFetched = function(p2, p3)
		if p3 ~= nil then
			v5[p2] = p3
		end
	end,
	getRefreshCount = signal,
	markRefreshed = function()
		v6(signal(false) + 1)
	end,
	missedRefresh = function(p2): boolean
		local v8 = v7[p2]
		return v8 ~= nil and v8 ~= signal(false)
	end,
	countForLoad = function(p2)
		if v7[p2] == nil then
			v7[p2] = -1
		end

		if SduiSharedUtilities.getSduiApiStore().isInFlight(p2) then
			return nil
		end

		return (signal(false))
	end,
	markLoaded = function(p2, p3)
		if p3 ~= nil then
			v7[p2] = p3
		end
	end,
	resetForTests = function()
		table.clear(v5)
		table.clear(v7)
		v6(0)
	end
}
