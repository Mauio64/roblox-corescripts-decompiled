local DataHydration = script:FindFirstAncestor("DataHydration")
local parent = DataHydration.Parent
local Promise = require(parent.Promise)
local Signals = require(parent.Signals)
local SharedFlags = require(parent.SharedFlags)
local FFlagEnableGroupSidebarSdui = SharedFlags.FFlagEnableGroupSidebarSdui

local createDataCache = require(DataHydration.createDataCache)
require(DataHydration.DataHydrationTypes)
require(script.Parent.GroupInfoStoreTypes)
local createDataResolver = require(DataHydration.createDataResolver)

local function createGroupInfoStore()
	local dataCache = createDataCache()
	local dataResolver = createDataResolver({
		cache = dataCache,
		fetchFn = function(_)
			return Promise.resolve({})
		end
	})
	local v, v2

	if FFlagEnableGroupSidebarSdui then
		v, v2 = Signals.createSignal(0)
	else
		v2 = nil
		v = nil
	end

	local function notifyMembershipChanged()
		v2(v(false) + 1)
	end

	local groupInfoStore = {
		getGroupInfo = dataResolver.getCachedItem,
		getGroupInfos = dataResolver.getCachedItems,
		updateGroupInfo = dataCache.updateItem,
		updateGroupInfos = dataCache.updateItems,
		membershipChangeCount = 0,
		notifyMembershipChanged = 0,
		clear = 0,
		dispose = 0
	}
	local membershipChangeCount

	if FFlagEnableGroupSidebarSdui then
		membershipChangeCount = v
	end

	groupInfoStore.membershipChangeCount = membershipChangeCount

	if not FFlagEnableGroupSidebarSdui then
		notifyMembershipChanged = nil
	end

	groupInfoStore.notifyMembershipChanged = notifyMembershipChanged

	groupInfoStore.clear = dataResolver.clear
	groupInfoStore.dispose = dataResolver.dispose
	return groupInfoStore
end

return createGroupInfoStore
