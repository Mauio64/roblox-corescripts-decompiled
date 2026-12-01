local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/Promise")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/Signals")
local fFlagEnableGroupSidebarSdui = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/SharedFlags").FFlagEnableGroupSidebarSdui

local createDataCache = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/createDataCache")
require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/DataHydrationTypes")
require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/Group/GroupInfoStoreTypes")
local createDataResolver = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/createDataResolver")

local function createGroupInfoStore()
	local v5 = createDataCache()
	local v6 = createDataResolver({
		cache = v5,
		fetchFn = function(p2)
			return Promise.resolve({})
		end
	})
	local v7, v8

	if fFlagEnableGroupSidebarSdui then
		v7, v8 = Signals.createSignal(0)
	else
		v8 = nil
		v7 = nil
	end

	local function notifyMembershipChanged()
		v8(v7(false) + 1)
	end

	local groupInfoStore = {
		getGroupInfo = v6.getCachedItem,
		getGroupInfos = v6.getCachedItems,
		updateGroupInfo = v5.updateItem,
		updateGroupInfos = v5.updateItems,
		membershipChangeCount = if fFlagEnableGroupSidebarSdui then v7 else nil,
		notifyMembershipChanged = 0,
		clear = 0,
		dispose = 0
	}

	if not fFlagEnableGroupSidebarSdui then
		notifyMembershipChanged = nil
	end

	groupInfoStore.notifyMembershipChanged = notifyMembershipChanged

	groupInfoStore.clear = v6.clear
	groupInfoStore.dispose = v6.dispose
	return groupInfoStore
end

return createGroupInfoStore
