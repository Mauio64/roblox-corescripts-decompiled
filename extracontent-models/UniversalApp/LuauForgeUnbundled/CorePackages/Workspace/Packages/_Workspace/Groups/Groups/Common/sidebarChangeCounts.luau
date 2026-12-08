local DataHydration = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/DataHydration")
local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Promise")
local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/SduiSharedUtilities")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Signals")

local fetchGroupSduiPage = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/fetchGroupSduiPage")
require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/getGroupSduiPageConfig")
require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Groups/Common/Types")

local v5 = {}

local v6 = {}

local signal, v7 = Signals.createSignal(0)
local v8 = {}

local computed = Signals.createComputed(function(p2)
	return DataHydration.Group.getGroupInfoStore(p2).membershipChangeCount(p2)
end)

local v9 = {}

local function readCount()
	return DataHydration.Group.getGroupInfoStore(false).membershipChangeCount(false)
end

local function fetchCounted(p2, loadTimer, p3, p4, callback)
	local configKey = p2.configKey
	local v10

	if SduiSharedUtilities.getSduiApiStore().isInFlight(configKey) then
		v10 = nil
	else
		v10 = DataHydration.Group.getGroupInfoStore(false).membershipChangeCount(false)
	end

	local v11 = if not (v10 == nil or not callback) then callback(false) else nil
	return fetchGroupSduiPage(p2, loadTimer, p3, p4):andThen(function()
		if v10 ~= nil then
			v5[configKey] = v10
		end

		if v11 ~= nil then
			v6[configKey] = v11
		end
	end, function() end), v10 == nil
end

local function settleWaiters(p2, object)
	local waiters = p2.waiters
	p2.waiters = {}

	for k, waiter in waiters do
		object:finally(waiter)
	end
end

return {
	isOutdated = function(p2): boolean
		local v10 = v5[p2]
		return v10 ~= nil and v10 ~= DataHydration.Group.getGroupInfoStore(false).membershipChangeCount(false)
	end,
	readMembershipChangeCount = computed,
	fetchCounted = fetchCounted,
	fetchRefresh = function(p2, p3)
		local loadTimer = SduiSharedUtilities.SduiLoadTimer.createLoadTimer(p2.surfaceKey)
		loadTimer.start("refresh")
		local v10, v11 = fetchCounted(p2, loadTimer, true, nil, p3)
		return v10:finally(loadTimer.logRefreshComplete), v11
	end,
	missedWebViewReturn = function(p2, p3): boolean
		local v10 = v6[p2]
		return v10 ~= nil and v10 ~= p3
	end,
	answerMembershipChanges = function(p2, callback)
		local v10 = v9[p2]

		if not v10 then
			v10 = {
				changeCount = DataHydration.Group.getGroupInfoStore(false).membershipChangeCount(false),
				promise = Promise.resolve(),
				refreshes = {},
				waiters = {},
				dispose = function() end
			}

			v10.dispose = Signals.createEffect(function(p3)
				local v11 = computed(p3)

				if v11 == v10.changeCount then
					return
				end

				v10.changeCount = v11
				v10.promise = v10.refreshes[#v10.refreshes]()
				settleWaiters(v10, v10.promise)
			end)
			v9[p2] = v10
		end

		table.insert(v10.refreshes, callback)
		return function()
			local index = table.find(v10.refreshes, callback)

			if index then
				table.remove(v10.refreshes, index)
			end

			if #v10.refreshes > 0 then
				return
			end

			v10.dispose()

			if v9[p2] == v10 then
				v9[p2] = nil
			end

			if #v10.waiters > 0 then
				settleWaiters(v10, callback())
			end
		end
	end,
	waitForMembershipRefresh = function(p2, p3, callback)
		local v10 = v9[p2]

		if not v10 then
			return callback()
		end

		if p3 < v10.changeCount then
			return v10.promise
		end

		return Promise.new(function(p4)
			table.insert(v10.waiters, p4)
		end)
	end,
	getRefreshCount = signal,
	markRefreshed = function()
		v7(signal(false) + 1)
	end,
	missedRefresh = function(p2): boolean
		local v10 = v8[p2]
		return v10 ~= nil and v10 ~= signal(false)
	end,
	countForLoad = function(p2)
		if v8[p2] == nil then
			v8[p2] = -1
		end

		if SduiSharedUtilities.getSduiApiStore().isInFlight(p2) then
			return nil
		end

		return (signal(false))
	end,
	markLoaded = function(p2, p3)
		if p3 ~= nil then
			v8[p2] = p3
		end
	end,
	resetForTests = function()
		for k, v10 in v9 do
			v10.dispose()
		end

		table.clear(v9)
		table.clear(v5)
		table.clear(v6)
		table.clear(v8)
		v7(0)
	end
}
