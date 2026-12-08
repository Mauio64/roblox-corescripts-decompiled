local module = require("@luauforge/bundled/ivC")
local module2 = require("@luauforge/bundled/ivN")
local useStore = module2.Hooks.RoactRodux.useStore
local useDispatch = module2.Hooks.RoactRodux.useDispatch
local useSelector = module2.Hooks.RoactRodux.useSelector
local useSignalState = require("@luauforge/bundled/iwc").useSignalState
local getAppearanceSnapshotStore = require("@luauforge/bundled/iwi").Stores.getAppearanceSnapshotStore
local module3 = require("@luauforge/bundled/iwm")
local module4 = require("@luauforge/bundled/ivZ")
local useAvatarSaveContext = module3.Context.useAvatarSaveContext
local module5 = require("@luauforge/bundled/iwe")
local supportRegionAvatarOverlayAnalytics = require("@luauforge/bundled/ivU").Surfaces.SupportRegionAvatarOverlayAnalytics
require("@luauforge/bundled/ivB")

local function isAppearanceReadyForCapture(p2): boolean
	local avatarEditor = p2.AvatarExperience.AvatarEditor
	local character = avatarEditor.Character
	local status = module5.PerformFetch.GetStatus(p2, "avatareditor.getprofileconfiguration")

	if
		avatarEditor.HasAvatarData
		and character.AvatarType ~= nil
		and character.EquippedAssets ~= nil
		and character.AvatarScales ~= nil
		and character.BodyColor3s ~= nil
		and character.BodyPartRangeIds ~= nil
		and avatarEditor.EquippedEmotes ~= nil
		and (avatarEditor.DefaultBodyColorRanges == nil or #avatarEditor.DefaultBodyColorRanges ~= 0)
		and status ~= module5.Enum.RetrievalStatus.Fetching
	then
		return true
	end

	return false
end

local function selectEquippedAssets(p2)
	return p2.AvatarExperience.AvatarEditor.Character.EquippedAssets
end

local function useSupportRegionAvatarSwitching(data, current, p2, p3, callback, callback2, callback3)
	local v5 = useStore()
	local v6 = useDispatch()
	local appearanceSnapshotStore = getAppearanceSnapshotStore(false)
	local v7 = useSignalState(appearanceSnapshotStore.getSnapshot)
	local v8 = useAvatarSaveContext()
	local captureAppearanceSnapshot = v8.captureAppearanceSnapshot
	local restoreAppearanceSnapshot = v8.restoreAppearanceSnapshot

	local state, setState = module.useState(nil)
	local v9 = state ~= nil
	local ref = module.useRef(nil)

	local v10 = module.useCallback(function(p4)
		local ownedItemIdsBySubtype = p4.AvatarExperience.AvatarEditor.Character.OwnedItemIdsBySubtype
		return ownedItemIdsBySubtype and ownedItemIdsBySubtype[data.EditableCharacterKey] or {}
	end, { data.EditableCharacterKey })
	local v11 = module.useCallback(function(p4)
		return #v10(p4)
	end, { v10 })
	local v12 = module.useCallback(function(p4)
		if state == nil or state == "" then
			return 0
		end

		return table.find(v10(p4), state) or 0
	end, { state, v10 })
	local v13 = module.useCallback(function(p4): boolean
		local pageFinished = p4.AvatarExperience.AvatarEditor.PageFinished
		return pageFinished ~= nil and pageFinished[data.EditableCharacterKey] == true
	end, { data.EditableCharacterKey })
	local v15 = useSelector((module.useCallback(function(p4)
		local v15 = v10(p4)[1]

		if v15 then
			return p4.AvatarExperience.AvatarEditor.OutfitInfos[v15]
		end

		return nil
	end, { v10 })))
	local v16 = useSelector(selectEquippedAssets)
	local v17 = useSelector(isAppearanceReadyForCapture)

	local v18 = useSelector(v11)
	local v19 = useSelector(v12)
	local v20 = useSelector(v13)

	module.useEffect(function()
		if current == nil or not p2 or v9 and ref.current == current then
			return
		end

		local v21 = v10(v5:getState())

		if current == "" and v21[1] ~= nil then
			if not v17 or v16 == nil or next(v16) == nil then
				return
			end

			if v15 == nil then
				v6(data.GetOutfit(v21[1]))
				return
			end

			if data.isWearingOutfit(v5:getState(), v15) then
				ref.current = current
				setState(v21[1])
				return
			end
		end

		ref.current = current
		setState(not table.find(v21, current) and "" or current)
	end, {
		v9,
		current,
		p2,
		v10,
		v5,
		v15,
		v17,
		v16,
		v6,
		data
	})

	local v21 = v9 and v19 < v18

	local v23 = module.useCallback(function(p4)
		local state2 = v5:getState()

		if p3.current then
			return
		end

		local v24 = v10(state2)

		if state == nil then
			return
		end

		local v25 = state == "" and 0 or table.find(v24, state) or 0

		local v26 = v25 + (p4 == module4.Previous and -1 or 1)

		if v26 < 0 or v26 == 0 and appearanceSnapshotStore.getSnapshot(false) == nil then
			return
		end

		if #v24 < v26 then
			if p4 == module4.Next and v13(state2) then
				callback3()
			end
		else
			local v27 = v24[v26]

			if v26 > 0 and v27 == nil then
				return
			end

			local outfitInfos = state2.AvatarExperience.AvatarEditor.OutfitInfos
			local v28 = if v27 then outfitInfos[v27] else nil
			supportRegionAvatarOverlayAnalytics.logChevronClick(p4, v26 == 0 or v28 ~= nil)

			if v27 and v28 == nil then
				v6(data.GetOutfit(v27))
				return
			end

			local v29

			if v25 > 0 then
				local outfitInfo = outfitInfos[state]

				if outfitInfo == nil then
					v6(data.GetOutfit(state))
					return
				end

				v29 = not data.isWearingOutfit(state2, outfitInfo)
			else
				v29 = false
			end

			local function applySwitch()
				if v25 == 0 then
					if not (isAppearanceReadyForCapture(v5:getState()) and captureAppearanceSnapshot()) then
						return
					end
				end

				if not callback() then
					return
				end

				if v26 == 0 then
					ref.current = assert(appearanceSnapshotStore.getSnapshot(false)).lastEquippedOutfitId
					v6(data.StartedWaitingOnLCUpdate())
					restoreAppearanceSnapshot()
					setState("")
				else
					ref.current = v27
					v6(data.EquipOutfit({ outfitInfo = v28 }))
					setState(v27)
				end
			end

			if v29 then
				callback2(applySwitch)
			else
				applySwitch()
			end
		end
	end, {
		v10,
		v13,
		state,
		callback3,
		appearanceSnapshotStore,
		v5,
		p3,
		data,
		v6,
		captureAppearanceSnapshot,
		restoreAppearanceSnapshot,
		callback,
		callback2
	})

	local v24 = module.useCallback(function()
		v23(module4.Previous)
	end, { v23 })
	local v25 = module.useCallback(function()
		v23(module4.Next)
	end, { v23 })

	local v27 = v19 > 1 or v19 == 1 and v7 ~= nil
	return {
		shouldShowLeftChevron = v27,
		shouldShowRightChevron = v21 or v20,
		hasNextOutfit = v21,
		hasNoAdditionalAvatars = v9 and v20 and not v21,
		onLeftChevronActivated = v24,
		onRightChevronActivated = v25
	}
end

return useSupportRegionAvatarSwitching
