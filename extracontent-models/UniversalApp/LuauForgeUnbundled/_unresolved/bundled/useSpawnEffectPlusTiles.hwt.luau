local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local AvatarExperienceCommon = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local module3 = require("@luauforge/bundled/huH")
local module4 = require("@luauforge/bundled/egQ")
local module5 = require("@luauforge/bundled/eaN")
local useDispatch = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useDispatch
local module6 = require("@luauforge/bundled/hjp")

require("@luauforge/bundled/hwc")
local module7 = require("@luauforge/bundled/hwu")
local module8 = require("@luauforge/bundled/hwv")
local module9 = require("@luauforge/bundled/hwi")
local module10 = require("@luauforge/bundled/hww")

local avatarEditorSubcategories = module4.Enums.AvatarEditorSubcategories
local fFlagAXEnableInventorySearch = AvatarExperienceFlags.FFlagAXEnableInventorySearch
local fFlagAXSpawnEffectAnalytics = AvatarExperienceFlags.FFlagAXSpawnEffectAnalytics
local fFlagAXSpawnEffectPreview = AvatarExperienceFlags.FFlagAXSpawnEffectPreview
local fFlagAXSpawnEffectTilesForSubscribers = AvatarExperienceFlags.FFlagAXSpawnEffectTilesForSubscribers
local fullView = AvatarExperienceCommon.Enums.FullView
local setSpawnEffectPreview = module5.Actions.SetSpawnEffectPreview

local function ownsListedSpawnEffect(items): boolean
	local v5 = module8()

	for k, item in items do
		if item.itemId and v5[tostring(item.itemId)] then
			return true
		end
	end

	return false
end

local function useSpawnEffectPlusTiles(items, p2, p3, p4, p5, p6)
	local v5 = useDispatch()
	local v7

	if fFlagAXSpawnEffectAnalytics then
		v7 = module3.SpawnEffectsPlusAnalytics.EntrySource.InventoryExclusiveTile
	end

	local v8 = module9(v7)

	if p2 ~= avatarEditorSubcategories.SpawnEffects or p3 then
		v8 = nil
	end

	local v9 = v8 ~= nil
	local v10

	if fFlagAXSpawnEffectTilesForSubscribers then
		local v12

		if p2 == avatarEditorSubcategories.SpawnEffects then
			v12 = not p3

			if v12 then
				v12 = not fFlagAXEnableInventorySearch or p6 ~= true
			end
		else
			v12 = false
		end

		local v13 = module8()
		local flag = true
		local v14

		for k, item in items do
			if item.itemId and v13[tostring(item.itemId)] then
				v14 = true
				flag = false
				break
			end
		end

		if flag then
			v14 = false
		end

		v10 = module10(v12, v14)
		v9 = v9 or v10
	else
		v10 = false
	end

	if fFlagAXEnableInventorySearch and p6 then
		v9 = false
	end

	return {
		items = React.useMemo(function()
			if v9 then
				return (module7(items, module8))
			end

			return items
		end, { items, v9 }),
		isGrantPendingTile = fFlagAXSpawnEffectTilesForSubscribers and function(p7)
			local v11 = v10

			if v11 then
				v11 = not (p7 == nil) and module8()[p7] == true
			end

			return v11
		end or nil,
		getUpsell = function(p7)
			if v8 and p7 and module8()[p7] then
				return function()
					if not fFlagAXSpawnEffectPreview then
						v8(nil, p7)
						return
					end

					v5(module6(p4, p5, fullView.None))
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
