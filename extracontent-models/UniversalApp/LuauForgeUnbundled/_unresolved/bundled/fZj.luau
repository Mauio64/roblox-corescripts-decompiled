local module = require("@luauforge/bundled/fZk")

local module2 = require("@luauforge/bundled/fZl")
local fFlagCampaignDeepLinkRefreshEligibility = require("@luauforge/bundled/fYV").FFlagCampaignDeepLinkRefreshEligibility

local signal, v5 = module.createSignal(0)

local signal2, v6 = module.createSignal({})
local v7, v8

if fFlagCampaignDeepLinkRefreshEligibility then
	v7, v8 = module.createSignal(0)
else
	v8 = nil
	v7 = nil
end

local v9, v10

if module2 then
	v9, v10 = module.createSignal(false)
else
	v9 = nil
	v10 = nil
end

local function swapLastSeenExistingSubscriptionUpgraded(p2)
	local v11 = v9(false)
	v10(p2)
	return v11
end

local function requestRefetch()
	v8(v7(false) + 1)
end

local v11 = {
	markAllStale = function()
		v5(signal(false) + 1)
	end,
	getGeneration = function()
		return signal(false)
	end,
	getRefetchRequest = if fFlagCampaignDeepLinkRefreshEligibility then v7 else nil,
	requestRefetch = 0,
	isStale = 0,
	markFetched = 0,
	swapLastSeenExistingSubscriptionUpgraded = 0
}

if not fFlagCampaignDeepLinkRefreshEligibility then
	requestRefetch = nil
end

v11.requestRefetch = requestRefetch

function v11.isStale(p2): boolean
	local v11 = signal2(false)[p2]
	return v11 ~= nil and v11 ~= signal(false)
end

function v11.markFetched(p2, p3)
	local clone = table.clone(signal2(false))
	clone[p2] = p3
	v6(clone)
end

if not module2 then
	swapLastSeenExistingSubscriptionUpgraded = nil
end

v11.swapLastSeenExistingSubscriptionUpgraded = swapLastSeenExistingSubscriptionUpgraded
return v11
