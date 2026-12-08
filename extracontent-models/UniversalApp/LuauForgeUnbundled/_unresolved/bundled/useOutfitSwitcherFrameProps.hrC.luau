local CorePackages = game:GetService("CorePackages")
local NotificationService = game:GetService("NotificationService")

local useRoactService = require("@game/CorePackages/Workspace/Packages/RobloxAppHooks").useRoactService
local module = require("@luauforge/bundled/fRU")
local module2 = require("@luauforge/bundled/eyY")
local React = require(CorePackages.Packages.React)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState
local Promise = require(CorePackages.Packages.Promise)
local RoactUtils = require("@game/CorePackages/Workspace/Packages/RoactUtils")
local robloxEventReceiver = require("@luauforge/bundled/eAq").RobloxEventReceiver
local Foundation = require(CorePackages.Packages.Foundation)
local UIBlox = require(CorePackages.Packages.UIBlox)
local gridMetrics = UIBlox.App.Grid.GridMetrics
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local module5 = require("@luauforge/bundled/fRd")
local module6 = require("@luauforge/bundled/egQ")
local AvatarExperienceNavigation = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation")
local AppCommonLib = require("@game/CorePackages/Workspace/Packages/AppCommonLib")
local performFetch = require("@game/CorePackages/Workspace/Packages/Http").PerformFetch
local AvatarExperienceCommon = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")
local getUseSelectorDeepEquals = AvatarExperienceCommon.Utils.getUseSelectorDeepEquals
local getGrantedOutfitIds = AvatarExperienceCommon.Utils.getGrantedOutfitIds
local useSlotBasedEditorContext = module5.Context.useSlotBasedEditorContext
local useAvatarEditorStores = module5.Context.useAvatarEditorStores

local module10 = require("@luauforge/bundled/hrD")
local useInventorySearchQuery = module5.Hooks.useInventorySearchQuery
local getActiveInventoryStore = module5.Utils.getActiveInventoryStore
local getInventorySearchFetchKey = module5.Utils.getInventorySearchFetchKey
local appUserLayers = require("@luauforge/bundled/ehn").AppUserLayers
local module11 = require("@luauforge/bundled/hrE")
local fFlagAXPersonalizedRecommendationsMenu = AvatarExperienceFlags.FFlagAXPersonalizedRecommendationsMenu

local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useStore = RoactUtils.Hooks.RoactRodux.useStore
local useNavigation = require("@game/CorePackages/Workspace/Packages/Navigation").useNavigation
local useAvatarRoute = AvatarExperienceNavigation.AvatarRoute.Hooks.useAvatarRoute
local module12 = require("@luauforge/bundled/fOP")
local useNetworking = AvatarExperienceCommon.Hooks.useNetworking
local useUnifiedImpressionExposer = AvatarExperienceCommon.Hooks.useUnifiedImpressionExposer

local signal = AppCommonLib.Signal
local module13 = require("@luauforge/bundled/fRT")
local module14 = require("@luauforge/bundled/dJH")
local module15 = require("@luauforge/bundled/fRy")
local module16 = require("@luauforge/bundled/ehk")
local fFlagEnableSplitPane = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableSplitPane

local v5 = if fFlagEnableSplitPane then require("@luauforge/bundled/fRe") else nil

local module17 = require("@luauforge/bundled/eiD")
local fullView = AvatarExperienceCommon.Enums.FullView
local module18 = require("@luauforge/bundled/hju")
local module19 = require("@luauforge/bundled/fQU")

local module20 = require("@luauforge/bundled/hcz")
local module21 = require("@luauforge/bundled/hsn")
local module22 = require("@luauforge/bundled/fQT")

local fFlagAXAvatarEditorStoresContext = AvatarExperienceFlags.FFlagAXAvatarEditorStoresContext
local fFlagAXBackgroundsOutfitHighlight = AvatarExperienceFlags.FFlagAXBackgroundsOutfitHighlight
local fFlagAXInventoryDurablesSupport = AvatarExperienceFlags.FFlagAXInventoryDurablesSupport
local fFlagAXFixEmptyMakeupLooks = AvatarExperienceFlags.FFlagAXFixEmptyMakeupLooks

local fFlagAXRecommendedItemsImpressionExposureLogging = AvatarExperienceFlags.FFlagAXRecommendedItemsImpressionExposureLogging
local fFlagAXTTIEditorEnableMilestones = AvatarExperienceFlags.FFlagAXTTIEditorEnableMilestones
local fFlagAXEditorEnableThumbnailLatencyStore = AvatarExperienceFlags.FFlagAXEditorEnableThumbnailLatencyStore

local editorInventoryTTIMilestoneManager = require("@luauforge/bundled/hcB").EditorInventoryTTIMilestoneManager

local module23 = require("@luauforge/bundled/hsq")
local avatarEditorCategories = module6.Enums.AvatarEditorCategories
local fFlagAXEnableExpiredUserLookCheckout = AvatarExperienceFlags.FFlagAXEnableExpiredUserLookCheckout
local fFlagAXAvatarFoldersEnabled = AvatarExperienceFlags.FFlagAXAvatarFoldersEnabled
local fFlagAXMigrateOutfitsToUserInventory = AvatarExperienceFlags.FFlagAXMigrateOutfitsToUserInventory
local fFlagAXRefetchInventoryOnUpdate = AvatarExperienceFlags.FFlagAXRefetchInventoryOnUpdate
local fFlagAXEnableInventorySearch = AvatarExperienceFlags.FFlagAXEnableInventorySearch

local v6 = fFlagAXRecommendedItemsImpressionExposureLogging
	and game:DefineFastFlag("AXYouMayAlsoLikeLooksExposureLogging", false)

local defineFastString = game:DefineFastString(
	"AXYouMayAlsoLikeLooksExposureLayer",
	appUserLayers.AvatarExperienceUACustomizeView
)

require("@luauforge/bundled/egP")
require("@luauforge/bundled/fRd")
local fFlagAXOutfitPageRevamp = AvatarExperienceFlags.FFlagAXOutfitPageRevamp

local function selectPageFinished(p2)
	return p2.AvatarExperience.AvatarEditor.PageFinished
end

local function selectScreenSize(p2)
	return p2.ScreenSize
end

local function selectAnalyticsMetadata(p2)
	return p2.AvatarExperience.AnalyticsMetadata
end

local function useResetScrollOnKeyChange(p2, p3, p4)
	React.useEffect(function()
		if not p4 or p2 == nil then
			return
		end

		local current = p2.current

		if current == nil then
			return
		end

		current.CanvasPosition = Vector2.zero

		local v7 = false
		task.defer(function()
			if not v7 then
				current.CanvasPosition = Vector2.zero
			end
		end)

		return function()
			v7 = true
		end
	end, { p3, p4, p2 })
end

local function shouldRenderSettingsTile(p2): boolean
	return p2 == "OUTFIT_SWITCHER_SETTINGS_TILE"
end

local function useOutfitSwitcherFrameProps(data)
	local v7

	if fFlagAXMigrateOutfitsToUserInventory then
		v7 = data.categoryInfo
	elseif fFlagAXInventoryDurablesSupport then
		v7 = useSelector(module19.getAvatarEditorCategoryInfoFromState)
	else
		v7 = nil
	end

	local v8 = nil
	local v9 = nil

	if fFlagAXMigrateOutfitsToUserInventory or fFlagAXInventoryDurablesSupport then
		if fFlagAXAvatarEditorStoresContext then
			v8 = useAvatarEditorStores()
		else
			v9 = useSlotBasedEditorContext()
		end
	end

	local v10

	if (fFlagAXMigrateOutfitsToUserInventory or fFlagAXInventoryDurablesSupport) and v7 then
		if fFlagAXAvatarEditorStoresContext then
			v10 = v8.categoryInventoryStores[v7.NavigationKey]
		else
			v10 = v9.categoryInventoryStores[v7.NavigationKey]
		end
	else
		v10 = nil
	end

	local v11 = nil

	local v12 = v10
	local v13

	if
		fFlagAXEnableInventorySearch
		and fFlagAXMigrateOutfitsToUserInventory
		and fFlagAXAvatarEditorStoresContext
	then
		local v14 = useInventorySearchQuery()

		if v14 ~= "" and v7 and v8 then
			v10 = getActiveInventoryStore(v8, v7.NavigationKey, true)
			v11 = v14
		end

		v13 = useSignalState(v10.getSearchUuid)
	end

	local v14 = if fFlagAXMigrateOutfitsToUserInventory then useSignalState(v10.getItems) else nil

	local useCallback = React.useCallback
	local function fn(p2)
		local outfitInfos = p2.AvatarExperience.AvatarEditor.OutfitInfos
		local equippedAssets = p2.AvatarExperience.AvatarEditor.Character.EquippedAssets
		local avatarType = p2.AvatarExperience.AvatarEditor.Character.AvatarType
		local bodyColor3s = p2.AvatarExperience.AvatarEditor.Character.BodyColor3s
		local avatarScales = p2.AvatarExperience.AvatarEditor.Character.AvatarScales
		local ownedItemIdsBySubtype

		if not fFlagAXMigrateOutfitsToUserInventory then
			ownedItemIdsBySubtype = p2.AvatarExperience.AvatarEditor.Character.OwnedItemIdsBySubtype
		end

		local v15

		if fFlagAXBackgroundsOutfitHighlight then
			v15 = AvatarExperienceCommon.Backgrounds.selectActiveBackground(p2)
		end

		local wearingOutfitNoStates = {}
		local v16 = false
		local v17 = {}

		if fFlagAXMigrateOutfitsToUserInventory then
			local set = {}

			if not fFlagAXRefetchInventoryOnUpdate and v11 == nil then
				local grantedOutfitIds = getGrantedOutfitIds(
					p2.AvatarExperience.AvatarEditor.GrantedItems,
					data.outfitType,
					true
				)

				for k, grantedOutfitId in grantedOutfitIds do
					if set[grantedOutfitId] then
						continue
					end

					set[grantedOutfitId] = true
					table.insert(v17, grantedOutfitId)
				end
			end

			if v14 then
				for k, v18 in v14 do
					local itemId = tostring(v18.itemId)

					if set[itemId] then
						continue
					end

					set[itemId] = true
					table.insert(v17, itemId)
				end
			end
		elseif ownedItemIdsBySubtype then
			local v18 = ownedItemIdsBySubtype[data.outfitKey] or {}

			v17 = table.clone(v18)
		end

		local v18 = not fFlagAXMigrateOutfitsToUserInventory and {} or nil

		for k, v19 in v17 do
			local outfitInfo = outfitInfos[v19]

			if not outfitInfo then
				continue
			end

			if
				not fFlagAXMigrateOutfitsToUserInventory
				and data.outfitType == module16.OutfitTypes.Makeup
				and outfitInfo.outfitType == module16.OutfitTypes.Makeup
			then
				table.insert(v18, v19)
			end

			local wearingOutfitNoState = module15.isWearingOutfitNoState(
				outfitInfo,
				avatarType,
				bodyColor3s,
				equippedAssets,
				avatarScales,
				nil,
				nil,
				v15
			)

			wearingOutfitNoStates[v19] = wearingOutfitNoState

			if wearingOutfitNoState then
				v16 = true
			end
		end

		if not fFlagAXMigrateOutfitsToUserInventory and data.outfitType == module16.OutfitTypes.Makeup then
			v17 = v18
		end

		return {
			ownedItemIds = v17,
			itemIdsToIsWearing = wearingOutfitNoStates,
			hasItemEquipped = v16
		}
	end

	local outfitKey = data.outfitKey
	local outfitType = if fFlagAXMigrateOutfitsToUserInventory then data.outfitType else nil
	local v16 = if fFlagAXMigrateOutfitsToUserInventory then v14 else nil
	local v18 = useCallback(fn, {
		outfitKey,
		outfitType,
		v16,
		if fFlagAXEnableInventorySearch then v11 else nil
	})

	local v19 = data.outfitKey

	if fFlagAXEnableInventorySearch and v11 ~= nil and v13 then
		v19 = getInventorySearchFetchKey(data.outfitKey, v13)
	end

	local v20 = React.useCallback(function(p2)
		return performFetch.GetStatus(p2, v19)
	end, { v19 })

	local v21 = useDispatch()
	local v22 = useNavigation()
	local v23 = useAvatarRoute()
	local v24 = useStore()
	local v25 = useRoactService(module2)
	local v26 = useRoactService(module)
	local v27 = Foundation.Hooks.useTokens()

	local v28 = nil

	if fFlagAXAvatarEditorStoresContext and fFlagAXEditorEnableThumbnailLatencyStore and v8 then
		local thumbnailLatencyStores = v8.thumbnailLatencyStores

		if thumbnailLatencyStores then
			v28 = thumbnailLatencyStores[avatarEditorCategories.Avatars]
		end
	elseif fFlagAXEditorEnableThumbnailLatencyStore and not fFlagAXAvatarEditorStoresContext and v9 then
		local thumbnailLatencyStores = v9.thumbnailLatencyStores

		if thumbnailLatencyStores then
			v28 = thumbnailLatencyStores[avatarEditorCategories.Avatars]
		end
	end

	if fFlagAXEditorEnableThumbnailLatencyStore then
		module23(v28)
	end

	local v29 = useNetworking()
	local v30

	if fFlagAXRefetchInventoryOnUpdate then
		v30 = React.useCallback(function()
			if v29 and v7 and v10 then
				v21(module21(v29, v7, nil, v10, nil, nil, if fFlagAXEnableInventorySearch then v11 else nil))
			end
		end, { v21, v29, v7, v10, v11 })
	end

	if fFlagAXRefetchInventoryOnUpdate then
		local outfitKey2 = data.outfitKey

		if not fFlagAXEnableInventorySearch or v11 == nil then
			v12 = nil
		end

		module10(outfitKey2, v10, v30, v12)
	end

	local v31 = module12(function(p2)
		return p2.getEnableContinuousLoad()
	end)

	local v32 = useSelector(selectScreenSize, getUseSelectorDeepEquals())
	local v33 = useSelector(selectPageFinished, getUseSelectorDeepEquals())
	local v34 = useSelector(function(p2)
		return module18(p2, v23.opaque.name)
	end, getUseSelectorDeepEquals())
	local v35 = useSelector(v18, getUseSelectorDeepEquals())
	local v36 = useSelector(v20, getUseSelectorDeepEquals())
	local itemIdsToIsWearing = v35.itemIdsToIsWearing
	local hasItemEquipped = v35.hasItemEquipped
	local v37

	if fFlagAXMigrateOutfitsToUserInventory then
		v37 = not (v10 == nil) and not useSignalState(v10.getHasReachedLastPage)
	else
		v37 = not v33[data.outfitKey]
	end

	local v38 = not v31 and v37 and (fFlagAXMigrateOutfitsToUserInventory or v36 ~= module13.Fetching)

	local useState = React.useState
	local x = v32.X
	local v39 = if fFlagEnableSplitPane then v5.getLandscapeNavWidth() else module16.LandscapeNavWidth
	local state, setState = useState(x * v39)

	local v40 = math.max(0, state - v27.Gap.Small * 2)

	local v41 = v34 == fullView.SceneFullView
	local v42 = v34 == fullView.UIFullView

	local xLarge = v27.Gap.XLarge

	local v43 = React.useMemo(function()
		local metricsForFixedColumns = gridMetrics.getMetricsForFixedColumns(math.max(v40, 0), xLarge, 4)
		local v44 = gridMetrics.getMediumMetrics(math.max(v40, 0), xLarge)

		if metricsForFixedColumns.itemsPerRow > v44.itemsPerRow then
			v44 = metricsForFixedColumns
		end

		return v44
	end, { state })

	local v44 = React.useCallback(function(p2)
		setState(p2.AbsoluteSize.X)
	end, { setState })

	local folderFilter = if fFlagAXAvatarFoldersEnabled then data.folderFilter else nil
	local itemIdsFilter = if fFlagAXAvatarFoldersEnabled and folderFilter then folderFilter.itemIdsFilter else nil

	if fFlagAXEnableInventorySearch and v11 ~= nil then
		itemIdsFilter = nil
	end

	local selectedFolderId

	if fFlagAXAvatarFoldersEnabled and folderFilter then
		selectedFolderId = folderFilter.selectedFolderId
	end

	local ref = if fFlagAXAvatarFoldersEnabled then React.useRef(nil) else nil

	if fFlagAXAvatarFoldersEnabled then
		local showFolders = data.showFolders == true
		React.useEffect(function()
			if not showFolders or ref == nil then
				return
			end

			local current = ref.current

			if current == nil then
				return
			end

			current.CanvasPosition = Vector2.zero

			local v45 = false
			task.defer(function()
				if not v45 then
					current.CanvasPosition = Vector2.zero
				end
			end)

			return function()
				v45 = true
			end
		end, { selectedFolderId, showFolders, ref })
	end

	local useMemo = React.useMemo
	local function fn2()
		if not v35.ownedItemIds then
			return {}
		end

		local clone = table.clone(v35.ownedItemIds)

		if fFlagAXAvatarFoldersEnabled and itemIdsFilter then
			clone = itemIdsFilter(clone)
		end

		if data.showSettingsTile and v11 == nil then
			table.insert(clone, 1, "OUTFIT_SWITCHER_SETTINGS_TILE")
		end

		return clone
	end

	local ownedItemIds = v35.ownedItemIds
	local showSettingsTile = data.showSettingsTile
	local v46 = if fFlagAXAvatarFoldersEnabled then itemIdsFilter else nil
	local v48 = useMemo(fn2, {
		ownedItemIds,
		showSettingsTile,
		v46,
		if fFlagAXEnableInventorySearch then v11 else nil
	})

	local ref2 = if fFlagAXTTIEditorEnableMilestones then React.useRef(false) else nil

	local useCallback2 = React.useCallback
	local function fn3()
		if fFlagAXTTIEditorEnableMilestones then
			if v37 and v36 ~= module13.Fetching then
				if
					fFlagAXMigrateOutfitsToUserInventory and v29 and v7 and v10
					or fFlagAXInventoryDurablesSupport and v29 and v10
				then
					v21(module21(
						v29,
						v7,
						nil,
						v10,
						nil,
						fFlagAXTTIEditorEnableMilestones and true or nil,
						if fFlagAXEnableInventorySearch then v11 else nil
					))
				end

				if not fFlagAXMigrateOutfitsToUserInventory then
					v21(module20(
						data.outfitKey,
						true,
						data.outfitKey,
						data.outfitType,
						v29,
						nil,
						nil,
						fFlagAXTTIEditorEnableMilestones and true or nil
					))
				end
			end
		elseif v37 and v36 ~= module13.Fetching then
			if not fFlagAXMigrateOutfitsToUserInventory then
				v21(module20(data.outfitKey, true, data.outfitKey, data.outfitType, v29))
			end

			if
				fFlagAXMigrateOutfitsToUserInventory and v7 and v29 and v10
				or fFlagAXInventoryDurablesSupport and v29 and v10
			then
				v21(module21(v29, v7, nil, v10, nil, nil, if fFlagAXEnableInventorySearch then v11 else nil))
			end
		end
	end

	local v50

	if fFlagAXMigrateOutfitsToUserInventory or fFlagAXInventoryDurablesSupport then
		v50 = v29
	end

	local v51

	if fFlagAXMigrateOutfitsToUserInventory or fFlagAXInventoryDurablesSupport then
		v51 = v7
	end

	local v52

	if fFlagAXMigrateOutfitsToUserInventory or fFlagAXInventoryDurablesSupport then
		v52 = v10
	end

	local v54 = useCallback2(fn3, {
		v21,
		v37,
		v36,
		v50,
		v51,
		v52,
		if fFlagAXEnableInventorySearch then v11 else nil
	})

	local v55 = React.useCallback(function()
		if v31 then
			v54()
		end
	end, { v31, v54 })

	React.useEffect(function()
		v54()
	end, { v54 })

	if fFlagAXTTIEditorEnableMilestones then
		React.useEffect(function()
			if editorInventoryTTIMilestoneManager then
				local v56

				if data.outfitType == module16.OutfitTypes.Makeup then
					v56 = avatarEditorCategories.Makeup
				elseif
					data.outfitType == module16.OutfitTypes.Avatar
					or data.outfitType == module16.OutfitTypes.EditableAvatar
				then
					v56 = avatarEditorCategories.Avatars
				elseif data.outfitType == module16.OutfitTypes.Animations then
					v56 = avatarEditorCategories.Animations
				end

				editorInventoryTTIMilestoneManager.ensureSessionActive({
					category = v56,
					page = v23.current.name,
					opaquePage = v23.opaque.name
				})
			end

			if fFlagAXEditorEnableThumbnailLatencyStore and v28 then
				v28.startTracking()
			end
		end, { v28, data.outfitType })

		local ownedItemIds2 = v35.ownedItemIds
		React.useEffect(function()
			if
				editorInventoryTTIMilestoneManager
				and ref2
				and not ref2.current
				and ownedItemIds2 ~= nil
				and #ownedItemIds2 > 0
			then
				ref2.current = true

				editorInventoryTTIMilestoneManager.L2.functionallyReady()
				editorInventoryTTIMilestoneManager.endTilesTracking()
			end
		end, { ownedItemIds2 })
	end

	local v56 = useSelector(selectAnalyticsMetadata)

	local key = v23.current.key
	local v57 = module14.ImpressionsEvents.AvatarItems .. (not key and "" or string.gsub(key, "[-{}]", ""))

	local v58 = React.useMemo(function()
		return signal.new()
	end, {})

	local v59 = React.useCallback(function(): boolean
		return key == v22.state.key
	end, { key, v22.state.key })

	local v60 = React.useCallback(function()
		v58:fire()
	end, { v58 })
	local ref3, v61

	if v6 then
		ref3 = React.useRef(nil)

		local v62 = useUnifiedImpressionExposer(ref3, defineFastString)

		v61 = React.useMemo(function()
			return { v62 }
		end, { v62 })
	end

	if fFlagAXEnableExpiredUserLookCheckout then
		local v62 = React.useMemo(function()
			return robloxEventReceiver.new(NotificationService)
		end, {})
		local ref4 = React.useRef(nil)

		if v62 ~= nil then
			ref4.current = v62:observeEvent("AvatarAssetOwnershipNotifications", function()
				local v63 = v25

				local v64 = v21(module20(
					module17.EditableCharacterKey,
					true,
					module17.EditableCharacterKey,
					module16.OutfitTypes.Avatar,
					v63,
					true,
					true
				))
				local v65

				if module16.OutfitTypes.Makeup ~= nil then
					v65 = v21(module20(
						module17.MakeupOutfitKey,
						true,
						module17.MakeupOutfitKey,
						module16.OutfitTypes.Makeup,
						v63,
						true,
						true
					))
				end

				local v66

				if v65 and typeof(v65.andThen) == "function" then
					v66 = v65:andThen(function()
						local state2 = v24:getState()

						local ownedItemId = state2.AvatarExperience.AvatarEditor.Character.OwnedItemIdsBySubtype[module17.MakeupOutfitKey]

						if ownedItemId == nil then
							return
						end

						local outfitInfos = state2.AvatarExperience.AvatarEditor.OutfitInfos
						local set = {}

						for k, v67 in ownedItemId do
							local outfitInfo = outfitInfos[v67]

							if not (outfitInfo ~= nil and outfitInfo.assets ~= nil) then
								continue
							end

							for k2, asset in outfitInfo.assets do
								for k3 in asset do
									if set[k3] then
										continue
									end

									set[k3] = true
									v21(module22(v25, v26, k3, module16.ItemType.Asset, true))
								end
							end
						end
					end)
				end

				local v67 = {}

				if v64 and typeof(v64.andThen) == "function" then
					table.insert(v67, v64)
				end

				if v66 and typeof(v66.andThen) == "function" then
					table.insert(v67, v66)
				elseif v65 and typeof(v65.andThen) == "function" then
					table.insert(v67, v65)
				end

				if #v67 > 0 then
					Promise.all(v67)
				end
			end)
		end

		React.useEffect(function()
			return function()
				if ref4.current ~= nil then
					ref4.current:disconnect()
					ref4.current = nil
				end
			end
		end, {})
	end

	local v62

	if fFlagAXEditorEnableThumbnailLatencyStore then
		local ref4 = React.useRef({})
		v62 = React.useCallback(function(p2)
			if v28 == nil then
				return nil
			end

			local current = ref4.current
			local v63 = current[p2]

			if v63 then
				return v63
			end

			local v64 = v28
			local function fn4(p3)
				v64.setThumbnailLoaded(p2)
			end
			current[p2] = fn4
			return fn4
		end, { v28 })
	end

	local v63

	if fFlagAXPersonalizedRecommendationsMenu then
		v63 = module11.useVisibleEntryPointSurface(module11.EntryPointSurface.AvatarCustomize)
	end

	local v64

	if fFlagAXEnableInventorySearch then
		v64 = React.useCallback(function()
			if v8 and v8.inventorySearchStore then
				v8.inventorySearchStore.clearQuery()
			end
		end, { v8 })
	end

	local v65 = {
		fetchMoreOutfits = v54,
		gridMetrics = v43,
		hasItemFromCurrentPageEquipped = hasItemEquipped,
		isSceneFullView = v41,
		isUIFullView = v42,
		itemIds = v48,
		itemIdsToIsWearing = itemIdsToIsWearing,
		onAbsoluteSizeChanged = v44,
		onScrollingFrameThresholdReached = v55,
		shouldRenderSettingsTile = shouldRenderSettingsTile,
		impressionsTag = v57,
		analyticsMetadata = v56,
		requestImpressionsSignal = v58,
		impressionsPageFilter = v59,
		onCanvasPositionChanged = v60,
		searchUuid = data.outfitKey,
		showLoadMoreButton = v38,
		outfitType = 0,
		recommendedItemsRef = 0,
		tagBasedImpressionsDetectorExtensions = 0,
		showFolders = 0,
		scrollResetKey = 0,
		getOnThumbnailLoaded = 0,
		scrollingFrameRef = 0,
		scrollPerformanceIntervalName = 0,
		personalizedRecommendationsSurface = 0,
		isSearchActive = 0,
		searchQuery = 0,
		isSearchLoading = 0,
		showMarketplaceSearchResults = 0,
		onMarketplaceSearchNavigated = 0
	}

	local v66 = if fFlagAXFixEmptyMakeupLooks or fFlagAXOutfitPageRevamp then data.outfitType else nil
	v65.outfitType = v66

	if not fFlagAXRecommendedItemsImpressionExposureLogging then
		ref3 = nil
	end

	v65.recommendedItemsRef = ref3

	if not fFlagAXRecommendedItemsImpressionExposureLogging then
		v61 = nil
	end

	v65.tagBasedImpressionsDetectorExtensions = v61

	local v67 = if fFlagAXAvatarFoldersEnabled then data.showFolders else nil
	v65.showFolders = v67

	if not fFlagAXAvatarFoldersEnabled then
		selectedFolderId = nil
	end

	v65.scrollResetKey = selectedFolderId

	if not fFlagAXEditorEnableThumbnailLatencyStore then
		v62 = nil
	end

	v65.getOnThumbnailLoaded = v62
	v65.scrollingFrameRef = if fFlagAXAvatarFoldersEnabled then ref else nil
	v65.scrollPerformanceIntervalName = data.scrollPerformanceIntervalName
	v65.personalizedRecommendationsSurface = v63
	local v69 = if fFlagAXEnableInventorySearch then v11 ~= nil else nil
	v65.isSearchActive = v69
	v65.searchQuery = if fFlagAXEnableInventorySearch then v11 else nil

	local v71 = if fFlagAXEnableInventorySearch then not (v11 == nil) and v14 == nil else nil
	v65.isSearchLoading = v71

	local v72 = if fFlagAXEnableInventorySearch then not (v11 == nil) and not v37 else nil
	v65.showMarketplaceSearchResults = v72

	v65.onMarketplaceSearchNavigated = v64
	return v65
end

return useOutfitSwitcherFrameProps
