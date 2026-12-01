local module = require("@luauforge/deferred/hmt")
local useLocalization = require("@game/CorePackages/Workspace/Packages/Localization").Hooks.useLocalization

local fFlagAXSpawnEffectAnalytics = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXSpawnEffectAnalytics

require("@luauforge/deferred/hnS")
local module2 = require("@luauforge/deferred/hnU")

local backgroundsPlusLocalizationKeys = module.BackgroundsPlusLocalizationKeys
local spawnEffectsPlusAnalytics = module.SpawnEffectsPlusAnalytics

local function useSpawnEffectsPlusUpsellViewModel(p2)
	local v6

	if fFlagAXSpawnEffectAnalytics then
		v6 = spawnEffectsPlusAnalytics.EntrySource.InventoryHeader
	end

	local v7 = module2(v6)

	local v8 = useLocalization({
		exclusiveWithPlus = backgroundsPlusLocalizationKeys.ExclusiveWithPlus,
		unlockSpawnEffects = "Feature.RobloxSubscription.Description.UnlockSpawnEffectsWithPlus",
		subscribe = backgroundsPlusLocalizationKeys.Subscribe
	})
	local v9

	if fFlagAXSpawnEffectAnalytics then
		v9 = spawnEffectsPlusAnalytics.useUpsellImpressionTarget(
			spawnEffectsPlusAnalytics.EntrySource.InventoryHeader,
			v7 ~= nil,
			true
		)
	end

	if v7 then
		return {
			exclusiveWithPlusText = v8.exclusiveWithPlus,
			upsellMessageText = v8.unlockSpawnEffects,
			subscribeText = v8.subscribe,
			onSubscribeActivated = function()
				v7()
			end,
			impressionRef = v9,
			LayoutOrder = p2
		}
	end

	return nil
end

return useSpawnEffectsPlusUpsellViewModel
