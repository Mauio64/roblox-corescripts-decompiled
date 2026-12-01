local module = require("@luauforge/deferred/hmt")
local useLocalization = require("@game/CorePackages/Workspace/Packages/Localization").Hooks.useLocalization

local fFlagAXSpawnEffectAnalytics = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXSpawnEffectAnalytics

local function useOpenSpawnEffectsPlusSheet(p2)
	local v5 = module.useSpawnEffectsPlusAccess()
	local v6 = useLocalization({
		sheetTitle = "Feature.RobloxSubscription.Title.SubscribeToPlus"
	})

	if v5.showSubscribeUpsell then
		return function(onFlowComplete, p3)
			local v7 = { title = v6.sheetTitle }
			local v8 = onFlowComplete and { onFlowComplete = onFlowComplete } or nil

			if fFlagAXSpawnEffectAnalytics and p2 then
				v5.openUpsellSubscriptionPurchase(p2, p3, v7, v8)
			else
				v5.openSubscriptionPurchase(v7, v8)
			end
		end
	end

	return nil
end

return useOpenSpawnEffectsPlusSheet
