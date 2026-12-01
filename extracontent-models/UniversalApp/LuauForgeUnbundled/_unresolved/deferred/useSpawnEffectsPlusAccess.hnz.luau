local module = require("@luauforge/deferred/hmx")
local module2 = require("@luauforge/deferred/hno")
local module3 = require("@luauforge/deferred/hnp")
local useAppPolicy = require("@luauforge/deferred/hnq").useAppPolicy

local module4 = require("@luauforge/deferred/hnA")

local function openSubscriptionPurchase(p2, p3)
	module2.initiateRobloxSubscriptionPurchase(
		p2,
		p3,
		nil,
		module2.SurfaceName.AvatarSpawnEffects,
		module2.SurfaceContext.InApp
	)
end

local function openUpsellSubscriptionPurchase(p2, p3, p4, p5)
	local HttpService = game:GetService("HttpService")
	local guid = HttpService:GenerateGUID(false)
	module4.sendUpsellClick(p2, p3, guid)
	module2.initiateRobloxSubscriptionPurchase(
		p4,
		p5,
		nil,
		module2.SurfaceName.AvatarSpawnEffects,
		module2.SurfaceContext.InApp,
		nil,
		{
			clientSessionId = {
				clientSessionIdType = module2.PurchaseClientSessionIdType.PurchaseFlowUUID,
				clientSessionId = guid
			}
		}
	)
end

local function useSpawnEffectsPlusAccess()
	local v5 = module2.RobloxSubscriptionSignals.get()
	local v6 = module3.useSignalState(v5.getHasRobloxSubscription)
	local v7 = useAppPolicy(function(p2)
		return p2.getDisableBlackbirdEntrypoints()
	end)

	return module.useMemo(function()
		return {
			hasActiveSubscription = v6,
			showSubscribeUpsell = not (v6 or v7),
			openSubscriptionPurchase = openSubscriptionPurchase,
			openUpsellSubscriptionPurchase = openUpsellSubscriptionPurchase
		}
	end, { v6, v7 })
end

return useSpawnEffectsPlusAccess
