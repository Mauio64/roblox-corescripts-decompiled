local CorePackages = game:GetService("CorePackages")

local Cryo = require(CorePackages.Packages.Cryo)
local React = require(CorePackages.Packages.React)
local tutils = require(CorePackages.Packages.tutils)

local module = require("@luauforge/bundled/hwn")
local module2 = require("@luauforge/bundled/hwo")
local defineFastFlag = game:DefineFastFlag("AXInventoryItemCardPerf", false)
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local fFlagAXSpawnEffects = AvatarExperienceFlags.FFlagAXSpawnEffects
local fFlagAXSpawnEffectAnalytics = AvatarExperienceFlags.FFlagAXSpawnEffectAnalytics
local fFlagAXSpawnEffectTilesForSubscribers = AvatarExperienceFlags.FFlagAXSpawnEffectTilesForSubscribers

local function doNothing() end

local function InventoryItemCardContainer(p2)
	local v5 = module2(p2)
	local v6

	if fFlagAXSpawnEffects and p2.onUpsellActivated and v5.itemStatus == nil and not v5.isSelected then
		v5.onActivated = p2.onUpsellActivated
		v6 = fFlagAXSpawnEffectAnalytics
	else
		v6 = false
	end

	if fFlagAXSpawnEffectTilesForSubscribers and p2.isSpawnEffectGrantPending then
		return React.createElement(
			module,
			Cryo.Dictionary.join(v5, {
				onActivated = doNothing,
				isSpawnEffectGrantPending = true
			})
		)
	end

	if v6 then
		return React.createElement(
			module,
			Cryo.Dictionary.join(v5, { isSpawnEffectsPlusUpsellTarget = true })
		)
	end

	return React.createElement(module, v5)
end

local memo = React.memo
local v5 = if defineFastFlag then tutils.deepEqual else nil
return memo(InventoryItemCardContainer, v5)
