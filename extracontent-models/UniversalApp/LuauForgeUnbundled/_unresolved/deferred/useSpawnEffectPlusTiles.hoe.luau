local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local AvatarExperienceCommon = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local module3 = require("@luauforge/deferred/hmt")
local module4 = require("@luauforge/bundled/dWJ")
local module5 = require("@luauforge/bundled/dSk")
local useDispatch = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useDispatch
local module6 = require("@luauforge/bundled/hbf")

require("@luauforge/deferred/hnO")
local module7 = require("@luauforge/deferred/hof")
local module8 = require("@luauforge/deferred/hog")
local module9 = require("@luauforge/deferred/hnU")

local avatarEditorSubcategories = module4.Enums.AvatarEditorSubcategories
local fFlagAXSpawnEffectAnalytics = AvatarExperienceFlags.FFlagAXSpawnEffectAnalytics
local fFlagAXSpawnEffectPreview = AvatarExperienceFlags.FFlagAXSpawnEffectPreview
local fullView = AvatarExperienceCommon.Enums.FullView
local setSpawnEffectPreview = module5.Actions.SetSpawnEffectPreview

local function useSpawnEffectPlusTiles(p2, p3, p4, p5, p6)
	local v5 = useDispatch()
	local v7

	if fFlagAXSpawnEffectAnalytics then
		v7 = module3.SpawnEffectsPlusAnalytics.EntrySource.InventoryExclusiveTile
	end

	local v8 = module9(v7)

	if p3 ~= avatarEditorSubcategories.SpawnEffects or p4 then
		v8 = nil
	end

	local v9 = v8 ~= nil
	return {
		items = React.useMemo(function()
			if v9 then
				return (module7(p2, module8))
			end

			return p2
		end, { p2, v9 }),
		getUpsell = function(p7)
			if v8 and p7 and module8()[p7] then
				return function()
					if not fFlagAXSpawnEffectPreview then
						v8(nil, p7)
						return
					end

					v5(module6(p5, p6, fullView.None))
					v5(setSpawnEffectPreview(p7))
					v8(function()
						v5(setSpawnEffectPreview(nil))
					end, p7)
				end
			end

			return nil
		end
	}
end

return useSpawnEffectPlusTiles
