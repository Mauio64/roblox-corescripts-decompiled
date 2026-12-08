local module = require("@luauforge/bundled/huH")
local useLocalization = require("@game/CorePackages/Workspace/Packages/Localization").Hooks.useLocalization
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local fFlagAXSpawnEffectAnalytics = AvatarExperienceFlags.FFlagAXSpawnEffectAnalytics
local fFlagAXSpawnEffectSheetSubtitle = AvatarExperienceFlags.FFlagAXSpawnEffectSheetSubtitle

local function useOpenSpawnEffectsPlusSheet(p2)
	local v5 = module.useSpawnEffectsPlusAccess()
	local v6 = useLocalization({
		sheetTitle = "Feature.RobloxSubscription.Title.SubscribeToPlus",
		sheetSubtitle = fFlagAXSpawnEffectSheetSubtitle and "Feature.RobloxSubscription.Description.SpawnEffectsPlusUpsell" or nil
	})

	if v5.showSubscribeUpsell then
		return function(onFlowComplete, p3)
			local v7 = { title = v6.sheetTitle, subtitle = v6.sheetSubtitle }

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
