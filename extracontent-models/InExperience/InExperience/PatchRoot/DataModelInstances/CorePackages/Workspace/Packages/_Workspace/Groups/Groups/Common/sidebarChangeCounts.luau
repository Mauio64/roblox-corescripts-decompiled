local parent = script:FindFirstAncestor("Groups").Parent
local DataHydration = require(parent.DataHydration)
local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local Signals = require(parent.Signals)

local v = {}

local signal, v2 = Signals.createSignal(0)
local v3 = {}

local function readCount() -- 2 equivalent calls inferred from this helper
	return DataHydration.Group.getGroupInfoStore(false).membershipChangeCount(false)
end

local SidebarChangeCounts = {}

function SidebarChangeCounts.isOutdated(p: string): boolean
	local v4 = v[p]
	return v4 ~= nil and v4 ~= readCount() -- inferred equivalent call
end

function SidebarChangeCounts.countForRequest(p: string)
	if SduiSharedUtilities.getSduiApiStore().isInFlight(p) then
		return nil
	end

	return (readCount()) -- inferred equivalent call
end

function SidebarChangeCounts.markFetched(p: string, p2: number?)
	if p2 ~= nil then
		v[p] = p2
	end
end

SidebarChangeCounts.getRefreshCount = signal

function SidebarChangeCounts.markRefreshed()
	v2(signal(false) + 1)
end

function SidebarChangeCounts.missedRefresh(p: string): boolean
	local v4 = v3[p]
	return v4 ~= nil and v4 ~= signal(false)
end

function SidebarChangeCounts.countForLoad(p: string)
	if v3[p] == nil then
		v3[p] = -1
	end

	if SduiSharedUtilities.getSduiApiStore().isInFlight(p) then
		return nil
	end

	return (signal(false))
end

function SidebarChangeCounts.markLoaded(p: string, p2: number?)
	if p2 ~= nil then
		v3[p] = p2
	end
end
function SidebarChangeCounts.resetForTests()
	table.clear(v)
	table.clear(v3)
	v2(0)
end

return SidebarChangeCounts
