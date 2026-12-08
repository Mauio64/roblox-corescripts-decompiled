local CorePackages = game:GetService("CorePackages")
local MemStorageService = game:GetService("MemStorageService")

local React = require(CorePackages.Packages.React)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState
local performFetch = require("@game/CorePackages/Workspace/Packages/Http").PerformFetch
local RoactUtils = require("@game/CorePackages/Workspace/Packages/RoactUtils")
local AvatarExperienceCommon = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")
local module3 = require("@luauforge/bundled/egQ")
local module4 = require("@luauforge/bundled/hkB")
local module5 = require("@luauforge/bundled/fWC")

local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useStore = RoactUtils.Hooks.RoactRodux.useStore
local getUseSelectorDeepEquals = AvatarExperienceCommon.Utils.getUseSelectorDeepEquals
local useNetworking = AvatarExperienceCommon.Hooks.useNetworking
local avatarEditorCategories = module3.Enums.AvatarEditorCategories

local getStaleInventoryGrantStore = require("@luauforge/bundled/fRd").Stores.getStaleInventoryGrantStore
local isPlusExclusiveBackground = AvatarExperienceCommon.Backgrounds.isPlusExclusiveBackground
local getPhotoboothMomentsStore = module4.Stores.GetPhotoboothMomentsStore
local defaultBackgroundAssetId = module4.Constants.DefaultBackgroundAssetId

local module6 = require("@luauforge/bundled/hsn")
local module7 = require("@luauforge/bundled/ejN")
local module8 = require("@luauforge/bundled/eiW")

local module9 = require("@luauforge/bundled/eji")
local module10 = require("@luauforge/bundled/fRT")

local fFlagAXPhotoboothMomentsBugFixes = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXPhotoboothMomentsBugFixes

local fFlagAXPhotoboothMomentsFetchMissingDetails = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXPhotoboothMomentsFetchMissingDetails
local fFlagAXPhotoboothMomentsHidePlusBackgroundsWhenUnsubscribed = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXPhotoboothMomentsHidePlusBackgroundsWhenUnsubscribed
local module11 = require("@luauforge/bundled/hCR")
require("@luauforge/bundled/eaM")

local function getBackgroundsCategory()
	for k, v5 in module8() do
		if v5.Id == avatarEditorCategories.Backgrounds then
			return v5
		end
	end

	return nil
end

local function makeSelectOwnedBackgroundIds(p2)
	return function(p3)
		if p2 then
			return p3.AvatarExperience.AvatarEditor.Character.OwnedItemIdsBySubtype[p2]
		end

		return nil
	end
end

local function usePhotoboothMomentsBackgrounds()
	local v5 = useDispatch()
	local v6 = useStore()
	local v7 = useNetworking()

	local useMemo = React.useMemo
	local v8 = if fFlagAXPhotoboothMomentsBugFixes then module9 else getBackgroundsCategory
	local v9 = useMemo(v8, {})

	local searchUuid = if v9 then v9.SearchUuid else nil

	local v10 = if fFlagAXPhotoboothMomentsHidePlusBackgroundsWhenUnsubscribed then useSignalState(module5.RobloxSubscriptionSignals.get().getHasRobloxSubscription) else nil
	local v11 = fFlagAXPhotoboothMomentsHidePlusBackgroundsWhenUnsubscribed and not v10

	local function fn(p2)
		if not searchUuid then
			return {}
		end

		local ownedItemId = p2.AvatarExperience.AvatarEditor.Character.OwnedItemIdsBySubtype[searchUuid]

		if not ownedItemId then
			return {}
		end

		local assetInfos = p2.AvatarExperience.Common.AssetInfos
		local result = {}

		for k, v12 in ownedItemId do
			local assetInfo = assetInfos[v12]

			local v13 = fFlagAXPhotoboothMomentsHidePlusBackgroundsWhenUnsubscribed and v11

			if v13 then
				local v15 = if assetInfo then assetInfo.isPlusExclusive else nil
				v13 = isPlusExclusiveBackground(v12, v15)
			end

			if not assetInfo or not assetInfo.name or v13 then
				continue
			end

			table.insert(result, { assetId = v12, name = assetInfo.name })
		end

		return result
	end

	local v14 = React.useCallback(fn, {
		searchUuid,
		if fFlagAXPhotoboothMomentsHidePlusBackgroundsWhenUnsubscribed then v11 else nil
	})

	local v15 = React.useCallback(function(p2): boolean
		if searchUuid then
			return not p2.AvatarExperience.AvatarEditor.PageFinished[searchUuid]
		end

		return false
	end, { searchUuid })

	local v16 = useSelector(v14, getUseSelectorDeepEquals())
	local v17 = useSelector(v15)

	if fFlagAXPhotoboothMomentsFetchMissingDetails then
		module11((React.useMemo(function()
			local v19 = searchUuid
			return function(p2)
				if v19 then
					return p2.AvatarExperience.AvatarEditor.Character.OwnedItemIdsBySubtype[v19]
				end

				return nil
			end
		end, { searchUuid })))
	end

	local v18 = React.useCallback(function()
		if not (v9 and searchUuid) then
			return
		end

		local state = v6:getState()

		if
			state.AvatarExperience.AvatarEditor.PageFinished[searchUuid]
			or performFetch.GetStatus(state, searchUuid) == module10.Fetching
		then
			return
		end

		v5(module6(v7, v9, searchUuid))
	end, { v9, searchUuid, v6, v5, v7 })

	if fFlagAXPhotoboothMomentsBugFixes then
		local staleInventoryGrantStore = getStaleInventoryGrantStore()
		local v19 = useSignalState(staleInventoryGrantStore.getStaleSearchUuids)
		local v20 = not (searchUuid == nil) and v19[searchUuid] == true
		local v22 = useSelector((React.useCallback(function(p2): boolean
			return searchUuid ~= nil and performFetch.GetStatus(p2, searchUuid) == module10.Fetching
		end, { searchUuid })))

		React.useEffect(function()
			if not v20 or v22 or not (v9 and searchUuid) then
				return
			end

			staleInventoryGrantStore.clearSearchUuidStale(searchUuid)
			MemStorageService:SetItem(searchUuid, "")
			v5(module7(searchUuid, false))

			if v6:getState().AvatarExperience.AvatarEditor.Character.OwnedItemIdsBySubtype[searchUuid] then
				v5(module6(v7, v9, searchUuid))
			end
		end, { v20, v22, v9, searchUuid, staleInventoryGrantStore, v6, v5, v7 })
	end

	if fFlagAXPhotoboothMomentsHidePlusBackgroundsWhenUnsubscribed then
		local photoboothMomentsStore = getPhotoboothMomentsStore(false)
		local v19 = useSignalState(photoboothMomentsStore.getActiveBackgroundId)
		local v21 = useSelector((React.useCallback(function(p2)
			if v19 == "" then
				return false
			end

			local assetInfo = p2.AvatarExperience.Common.AssetInfos[v19]
			local v23 = if assetInfo then assetInfo.isPlusExclusive else nil
			return isPlusExclusiveBackground(v19, v23)
		end, { v19 })))

		React.useEffect(function()
			if v11 and v21 then
				photoboothMomentsStore.setActiveBackground(defaultBackgroundAssetId)
			end
		end, { v11, v21, photoboothMomentsStore })

		local v23 = useSelector((React.useCallback(function(p2)
			if not searchUuid then
				return 0
			end

			local ownedItemId = p2.AvatarExperience.AvatarEditor.Character.OwnedItemIdsBySubtype[searchUuid]

			if ownedItemId then
				return #ownedItemId
			end

			return 0
		end, { searchUuid })))
		local v25 = useSelector((React.useCallback(function(p2): boolean
			return searchUuid ~= nil and performFetch.GetStatus(p2, searchUuid) == module10.Fetching
		end, { searchUuid })))
		local count = #v16
		local ref = React.useRef({ owned = v23, visible = count })
		React.useEffect(function()
			if v25 or not v17 then
				return
			end

			local current = ref.current
			ref.current = { owned = v23, visible = count }

			if v23 > current.owned and count == current.visible then
				v18()
			end
		end, { v23, count, v17, v25, v18 })
	end

	return { backgrounds = v16, hasMore = v17, loadMore = v18 }
end

return usePhotoboothMomentsBackgrounds
