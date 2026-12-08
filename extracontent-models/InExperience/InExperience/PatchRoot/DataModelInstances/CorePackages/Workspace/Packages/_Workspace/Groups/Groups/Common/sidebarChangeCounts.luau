local parent = script:FindFirstAncestor("Groups").Parent
local DataHydration = require(parent.DataHydration)
local Promise = require(parent.Promise)
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local Signals = require(parent.Signals)

local fetchGroupSduiPage = require(script.Parent.fetchGroupSduiPage)
require(script.Parent.getGroupSduiPageConfig)
require(script.Parent.Types)

local v = {}

local v2 = {}

local signal, v3 = Signals.createSignal(0)
local v4 = {}

local readMembershipChangeCount = Signals.createComputed(function(p)
	return DataHydration.Group.getGroupInfoStore(p).membershipChangeCount(p)
end)

local v5 = {}

local function readCount() -- 3 equivalent calls inferred from this helper
	return DataHydration.Group.getGroupInfoStore(false).membershipChangeCount(false)
end

local function fetchCounted(p, loadTimer, flag: boolean?, p2: number?, callback)
	local configKey = p.configKey
	local v6

	if SduiSharedUtilities.getSduiApiStore().isInFlight(configKey) then
		v6 = nil
	else
		v6 = readCount() -- inferred equivalent call
	end

	local v7

	if v6 == nil or not callback then
		v7 = nil
	else
		v7 = callback(false)
	end

	return fetchGroupSduiPage(p, loadTimer, flag, p2):andThen(function()
		if v6 ~= nil then
			v[configKey] = v6
		end

		if v7 ~= nil then
			v2[configKey] = v7
		end
	end, function() end), v6 == nil
end

local function settleWaiters(p, object)
	local waiters = p.waiters
	p.waiters = {}

	for _, waiter in waiters do
		object:finally(waiter)
	end
end

local SidebarChangeCounts = {}

function SidebarChangeCounts.isOutdated(p: string): boolean
	local v6 = v[p]
	return v6 ~= nil and v6 ~= readCount() -- inferred equivalent call
end

SidebarChangeCounts.readMembershipChangeCount = readMembershipChangeCount
SidebarChangeCounts.fetchCounted = fetchCounted

function SidebarChangeCounts.fetchRefresh(p, p2)
	local loadTimer = SduiSharedUtilities.SduiLoadTimer.createLoadTimer(p.surfaceKey)
	loadTimer.start("refresh")
	local v6, v7 = fetchCounted(p, loadTimer, true, nil, p2)
	return v6:finally(loadTimer.logRefreshComplete), v7
end

function SidebarChangeCounts.missedWebViewReturn(p: string, p2: number): boolean
	local v6 = v2[p]
	return v6 ~= nil and v6 ~= p2
end

function SidebarChangeCounts.answerMembershipChanges(p: string, callback)
	local v6 = v5[p]

	if not v6 then
		v6 = {
			changeCount = readCount(), -- inferred equivalent call
			promise = Promise.resolve(),
			refreshes = {},
			waiters = {},
			dispose = function() end
		}

		v6.dispose = Signals.createEffect(function(p2)
			local changeCount = readMembershipChangeCount(p2)

			if changeCount == v6.changeCount then
				return
			end

			v6.changeCount = changeCount
			v6.promise = v6.refreshes[#v6.refreshes]()
			settleWaiters(v6, v6.promise)
		end)
		v5[p] = v6
	end

	table.insert(v6.refreshes, callback)
	return function()
		local index = table.find(v6.refreshes, callback)

		if index then
			table.remove(v6.refreshes, index)
		end

		if #v6.refreshes > 0 then
			return
		end

		v6.dispose()

		if v5[p] == v6 then
			v5[p] = nil
		end

		if #v6.waiters > 0 then
			settleWaiters(v6, callback())
		end
	end
end

function SidebarChangeCounts.waitForMembershipRefresh(p: string, p2: number, callback)
	local v6 = v5[p]

	if not v6 then
		return callback()
	end

	if p2 < v6.changeCount then
		return v6.promise
	end

	return Promise.new(function(p3)
		table.insert(v6.waiters, p3)
	end)
end

SidebarChangeCounts.getRefreshCount = signal

function SidebarChangeCounts.markRefreshed()
	v3(signal(false) + 1)
end

function SidebarChangeCounts.missedRefresh(p: string): boolean
	local v6 = v4[p]
	return v6 ~= nil and v6 ~= signal(false)
end

function SidebarChangeCounts.countForLoad(p: string)
	if v4[p] == nil then
		v4[p] = -1
	end

	if SduiSharedUtilities.getSduiApiStore().isInFlight(p) then
		return nil
	end

	return (signal(false))
end

function SidebarChangeCounts.markLoaded(p: string, p2: number?)
	if p2 ~= nil then
		v4[p] = p2
	end
end
function SidebarChangeCounts.resetForTests()
	for _, v6 in v5 do
		v6.dispose()
	end

	table.clear(v5)
	table.clear(v)
	table.clear(v2)
	table.clear(v4)
	v3(0)
end

return SidebarChangeCounts
