local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local Cryo = require(CorePackages.Packages.Cryo)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local module = require("@luauforge/bundled/ezz")
local useLocalization = require("@game/CorePackages/Workspace/Packages/Localization").Hooks.useLocalization
local module2 = require("@luauforge/bundled/ejo")
local module3 = require("@luauforge/bundled/ejp")
local useDispatch = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useDispatch
local Foundation = require(CorePackages.Packages.Foundation)
local useTokens = Foundation.Hooks.useTokens
local module4 = require("@luauforge/bundled/fRd")
local useSlotBasedEditorContext = module4.Context.useSlotBasedEditorContext
local constants = module4.Constants
local module5 = require("@luauforge/bundled/eiD")
local buildSlots = module4.Utils.buildSlots
local buildBodySlotViewportProps = module4.Utils.buildBodySlotViewportProps
local avatarEditorSubcategories = require("@luauforge/bundled/egQ").Enums.AvatarEditorSubcategories
local slotCircularGradientFrame = module4.Components.SlotCircularGradientFrame
local categories = module4.Enums.Categories
local clearAllButton = module4.Components.ClearAllButton
local AvatarExperienceNavigation = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation")
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")

local slotItemCardThumbnail = module4.Components.SlotItemCardThumbnail
local useSelector = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useSelector
local useNavigation = require("@game/CorePackages/Workspace/Packages/Navigation").useNavigation

local module8 = require("@luauforge/bundled/haw")
local module9 = require("@luauforge/bundled/hxg")
local module10 = require("@luauforge/bundled/eAF")
local module11 = require("@luauforge/bundled/haV")
local module12 = require("@luauforge/bundled/eiW")
local getAssetTypesByCategory = module4.Utils.getAssetTypesByCategory
local useSlotItemCardBreakpoints = module4.Hooks.useSlotItemCardBreakpoints

require("@luauforge/bundled/hxh")
require("@luauforge/bundled/hxl")
require("@luauforge/bundled/hxn")
local itemView = module4.Enums.ItemView
local navigationParams = module4.Enums.NavigationParams
local avatarScreen = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Enums.AvatarScreen
local useAvatarRoute = AvatarExperienceNavigation.AvatarRoute.Hooks.useAvatarRoute
local deviceOrientationMode = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").DeviceOrientationMode

local module13 = require("@luauforge/bundled/hjE")
local useInventorySearchQuery = module4.Hooks.useInventorySearchQuery
local slotType = module4.Enums.SlotType

local module14 = require("@luauforge/bundled/hdX")
local fFlagAXEditorSubcategoryFilters = AvatarExperienceFlags.FFlagAXEditorSubcategoryFilters
local module15 = require("@luauforge/bundled/hxp")

local fFlagAXSlotBasedEditorCategoryTooltip = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXSlotBasedEditorCategoryTooltip

local fFlagAXSlotsDesktopRedesign = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXSlotsDesktopRedesign
local fFlagAXMigrateSlotsSignals = AvatarExperienceFlags.FFlagAXMigrateSlotsSignals
local fFlagAXSlotsDisableScrollAwayOnLandscape = AvatarExperienceFlags.FFlagAXSlotsDisableScrollAwayOnLandscape
local defineFastFlag = game:DefineFastFlag("AXSlotCategoriesNilCheck", false)
local fFlagAXSlotEditorCategoryMenu = AvatarExperienceFlags.FFlagAXSlotEditorCategoryMenu
local fFlagAXEnableInventorySearch = AvatarExperienceFlags.FFlagAXEnableInventorySearch
local fFlagAXInventorySearchRestoreSelection = AvatarExperienceFlags.FFlagAXInventorySearchRestoreSelection
local fFlagAXAvatarEditorStoresContext = AvatarExperienceFlags.FFlagAXAvatarEditorStoresContext

local function buildStringsToLocalize(items, nameTranslationKey)
	local stringsToLocalize = {}

	for k, item in items do
		if item.slotType == slotType.LayeredSlot then
			for i = 1, item.layerLimit do
				stringsToLocalize[item.nameTranslationKey .. "_" .. i] = {
					item.nameTranslationKey,
					layerIndex = i
				}
			end
		else
			stringsToLocalize[item.nameTranslationKey] = item.nameTranslationKey
		end
	end

	stringsToLocalize[nameTranslationKey] = nameTranslationKey
	return stringsToLocalize
end

local function getCategoryIndices(editorSubcategory)
	local v5 = module12()

	for k, v6 in v5 do
		if not v6.Subcategories then
			continue
		end

		for k2, subcategory in v6.Subcategories do
			if subcategory.NavigationKey == editorSubcategory then
				return k, k2, nil
			end

			if not (fFlagAXEditorSubcategoryFilters and subcategory.SubcategoryFilters) then
				continue
			end

			for k3, subcategoryFilter in subcategory.SubcategoryFilters do
				if subcategoryFilter.NavigationKey == editorSubcategory then
					return k, k2, k3
				end
			end
		end
	end

	return nil, nil, nil
end

local function shallowEqual(items, current): boolean
	if items == current then
		return true
	end

	if type(items) ~= "table" or type(current) ~= "table" then
		return false
	end

	for k, item in items do
		if current[k] ~= item then
			return false
		end
	end

	for k, item in current do
		if items[k] == nil then
			return false
		end
	end

	return true
end

local function fn(p2)
	return p2.AvatarExperience.AvatarEditor.Categories.category
end

local function fn2(p2)
	return p2.AvatarExperience.AvatarEditor.Categories.subcategory
end

local function useSlotProps(p2)
	local v5 = useSlotBasedEditorContext()
	local v6 = useDispatch()
	local v7 = module10(module8)
	local v8 = module10(module9)
	local v9 = useTokens()
	local v10 = module10(module)
	local v11 = useNavigation()
	local v12 = useAvatarRoute()
	local ref = React.useRef(nil)
	local v13 = useSelector(function(p3): boolean
		return p3.DeviceOrientation == deviceOrientationMode.Portrait
	end)

	local v14 = useSelector(fn)
	local v15 = useSelector(fn2)

	local v16 = useSlotItemCardBreakpoints(ref.current and ref.current.AbsoluteSize)

	local v17 = useSelector(function(p3)
		if module15 then
			return p3.AvatarExperience.AvatarEditor.Character.EquippedAssets or {}
		end

		return p3.AvatarExperience.AvatarEditor.Character.EquippedAssets
	end)

	local v18 = useSelector(function(p3)
		return p3.AvatarExperience.AvatarEditor.Character.BodyColor3s
	end)

	local v19 = React.useMemo(function()
		return Cryo.Dictionary.values(v18)
	end, { v18 })

	assert(v5 ~= nil, "useSlotProps must be used within a SlotBasedEditorContextProvider")
	local v20

	if fFlagAXMigrateSlotsSignals then
		v20 = SignalsReact.useSignalState(v5.signalStore.getSlotCategory)
	else
		v20 = v5.slotCategory
	end

	local setSlotCategory = if fFlagAXMigrateSlotsSignals then v5.signalStore.setSlotCategory else v5.setSlotCategory
	local v21

	if fFlagAXMigrateSlotsSignals then
		v21 = SignalsReact.useSignalState(v5.signalStore.getSlotIndex)
	else
		v21 = v5.slotIndex
	end

	local setSlotIndex = if fFlagAXMigrateSlotsSignals then v5.signalStore.setSlotIndex else v5.setSlotIndex
	local v22

	if fFlagAXMigrateSlotsSignals then
		v22 = SignalsReact.useSignalState(v5.signalStore.getSlots)
	else
		v22 = React.useMemo(function()
			return buildSlots(constants.SlotEditorCategories[v20].slots, v17)
		end, { v20, v17 })
	end

	local v23 = useLocalization(buildStringsToLocalize(
		v22,
		constants.SlotEditorCategories[v20].nameTranslationKey
	))

	local ref2 = React.useRef(nil)
	local v24 = React.useMemo(function()
		if ref2.current and shallowEqual(v23, ref2.current) then
			return ref2.current
		end

		ref2.current = v23
		return v23
	end, { v23 })

	local v25 = module12()

	local v26 = React.useCallback(function(data)
		local v27 = nil
		local v28 = nil
		local v29 = nil

		if data.eligibleSubcategories ~= nil and (not defineFastFlag or v25[v14].Subcategories ~= nil) then
			if data.currentAssetType == nil then
				if table.find(data.eligibleSubcategories, v25[v14].Subcategories[v15].NavigationKey) then
					v27 = v14
					v28 = v15
				end
			else
				for k, subcategory in v25[v14].Subcategories do
					if
						table.find(data.eligibleSubcategories, subcategory.NavigationKey)
						and subcategory.AssetTypeIdStrings ~= nil
						and table.find(
							subcategory.AssetTypeIdStrings,
							(tostring(data.currentAssetType.Value))
						)
					then
						v27 = v14
						v28 = k
						v29 = nil
						break
					end
				end
			end
		end

		if v27 == nil then
			v27, v28, v29 = getCategoryIndices(data.editorSubcategory)
		end

		if v27 and v28 then
			if not fFlagAXEditorSubcategoryFilters then
				v29 = nil
			end

			v6(module11(v27, v28, v7, v29))
		end
	end, { v14, v15, v6, v7 })

	local function fn3(p3, p4)
		setSlotCategory(p3)
		setSlotIndex(1)
		v6(module11(p4.index + 1, 1, v7))
		v6(module3())
	end

	local v29 = React.useCallback(fn3, {
		setSlotCategory,
		setSlotIndex,
		v6,
		if not fFlagAXSlotsDesktopRedesign then v13 else nil,
		v7
	})

	local v30 = v25 and v25[v14]
	local v31 = v30 and v30.Subcategories and v30.Subcategories[v15]
	local v32

	if fFlagAXEnableInventorySearch and fFlagAXAvatarEditorStoresContext then
		v32 = useInventorySearchQuery() ~= ""
	else
		v32 = nil
	end

	local hideFilter = v30 and v30.hideFilter
	local hideFilter2 = v31 and v31.hideFilter
	local v33 = hideFilter or hideFilter2

	local useMemo = React.useMemo
	local function fn4()
		local v34 = {
			navHeight = v16.navHeight,
			categories = table.clone(constants.SlotEditorCategories),
			onSlotCategorySelected = v29,
			enableSnapToSelectedItem = true,
			LayoutOrder = 2,
			slotCategory = v20,
			isSearchActive = if fFlagAXInventorySearchRestoreSelection then v32 else nil
		}

		if fFlagAXSlotsDesktopRedesign then
			v34.categories[categories.All].hide = v13
		end

		if fFlagAXEnableInventorySearch and v32 then
			v34.categories[categories.All] = Cryo.Dictionary.join(v34.categories[categories.All], {
				hide = false
			})
		end

		v34.categories[categories.Avatars].hide = not (fFlagAXSlotsDesktopRedesign or v13)
		v34.categories[categories.Emotes].hide = not (fFlagAXSlotsDesktopRedesign or v13)

		if fFlagAXSlotEditorCategoryMenu then
			v34.showFilterButton = (fFlagAXSlotsDesktopRedesign or v13) and not v33
		end

		return v34
	end

	local v35 = if fFlagAXSlotEditorCategoryMenu then v33 else nil
	local v37 = useMemo(fn4, {
		v13,
		v20,
		v35,
		v16,
		v29,
		if fFlagAXEnableInventorySearch then v32 else nil
	})
	local v38

	if fFlagAXSlotsDisableScrollAwayOnLandscape then
		v38 = not v13 or constants.SlotEditorCategories[v20].disableScrollAway
	else
		v38 = nil
	end

	local v39

	if fFlagAXSlotBasedEditorCategoryTooltip then
		local v40 = useSelector(function(p3)
			return p3.AvatarExperience.Common.FullView.AvatarEditor
		end)

		local function fn5()
			local v41 = tostring(v40) ~= "FullView.SceneFullView"
			local v42 = p2.slotSubNavigationFill == 1
				or p2.slotSubNavigationFill == nil
				or fFlagAXSlotsDisableScrollAwayOnLandscape and v38

			return v41 and v42
		end

		v39 = React.useMemo(fn5, {
			v40,
			p2.slotSubNavigationFill,
			if fFlagAXSlotsDisableScrollAwayOnLandscape then v38 else nil
		})
	else
		v39 = nil
	end

	React.useEffect(function()
		setSlotCategory(v25[v14].NavigationKey)

		if v25[v14].Subcategories ~= nil then
			if
				v21 ~= nil
				and v22[v21] ~= nil
				and v22[v21].eligibleSubcategories ~= nil
				and table.find(v22[v21].eligibleSubcategories, v25[v14].Subcategories[v15].NavigationKey)
			then
				return
			end

			for k, v40 in v22 do
				local v41

				if v40.eligibleSubcategories == nil then
					v41 = v40.editorSubcategory == v25[v14].Subcategories[v15].NavigationKey
				else
					v41 = table.find(v40.eligibleSubcategories, v25[v14].Subcategories[v15].NavigationKey)
				end

				if v41 then
					setSlotIndex(k)
					return
				end
			end
		end
	end, { v14, v15, setSlotIndex, setSlotCategory, v25, v22, v21 })

	local function fn5()
		local v40 = {
			slotCategory = v20,
			slotIndex = v21,
			index = constants.SlotEditorCategories[v20].index,
			slots = {},
			buttonPadding = v16.scrollingFramePadding.buttonPadding,
			contentPadding = v16.scrollingFramePadding.contentPadding,
			enableSnapToSelectedItem = v16.enableSnapToSelectedSlot,
			enableIntroScroll = true,
			AutomaticSize = Enum.AutomaticSize.Y,
			slotSubNavigationFrameHeight = v16.slotCardTotalHeight,
			canShowTooltip = if fFlagAXSlotBasedEditorCategoryTooltip then v39 else nil
		}

		if v20 ~= categories.Body then
			v40.clearAllButton = {
				onActivated = function()
					if module14 then
						local function fn6()
							local assetTypesByCategory = getAssetTypesByCategory(v20, v22)

							if #assetTypesByCategory > 0 then
								v6(module2(assetTypesByCategory))
							end

							if constants.SlotEditorCategories[v20].resetSlotOnClearAll then
								setSlotIndex(1)
								v26(v22[1])
							end
						end

						v11.navigate(avatarScreen.SlotEditorClearAllConfirmationPrompt, {
							slotCategory = v20,
							clearAll = fn6
						})
					else
						local assetTypesByCategory = getAssetTypesByCategory(v20, v22)

						if #assetTypesByCategory > 0 then
							v6(module2(assetTypesByCategory))
						end
					end
				end,
				renderHeaderSlot = function()
					return React.createElement(clearAllButton)
				end,
				Size = v16.itemCardSize,
				text = v10:Format("Feature.Avatar.Action.Clear")
			}
		end

		for k, v42 in v22 do
			local slots = v40.slots
			local v43 = {
				renderHeaderSlot = function()
					if v42.editorSubcategory == avatarEditorSubcategories.PurchasedCharacters then
						return React.createElement(
							module13,
							buildBodySlotViewportProps(module5.DefaultBodyColor3, v17)
						)
					end

					if v42.editorSubcategory == avatarEditorSubcategories.Skin then
						return React.createElement(slotCircularGradientFrame, {
							Colors = v19
						})
					end

					if v42.editorSubcategory == avatarEditorSubcategories.Build then
						return React.createElement(slotItemCardThumbnail, {
							icon = v42.icon,
							iconFrameStyles = v16.slotItemCardThumbnailStyles.iconFrameStyles,
							ignoredUrl = true
						})
					end

					local v44 = false

					if table.find(v42.assetTypes, Enum.AvatarAssetType.Face) then
						local v45 = v17[tostring(Enum.AvatarAssetType.DynamicHead.Value)]
						v44 = v45 ~= nil and next(v45) and true or false
					end

					return React.createElement(slotItemCardThumbnail, {
						url = v42.thumbnailUrl,
						icon = v42.icon,
						enableThumbnailOverlay = v44,
						iconFrameStyles = v16.slotItemCardThumbnailStyles.iconFrameStyles
					})
				end,
				BackgroundTransparency = not v42.thumbnailUrl and v42.editorSubcategory ~= avatarEditorSubcategories.Skin and v42.editorSubcategory ~= avatarEditorSubcategories.Build and v42.editorSubcategory ~= avatarEditorSubcategories.PurchasedCharacters and 1 or nil,
				title = 0,
				Size = 0,
				isActive = 0,
				editorSubcategory = 0,
				slotType = 0,
				onActivated = 0,
				hide = 0
			}

			local v44 = if v42.slotType == slotType.LayeredSlot then v24[v42.nameTranslationKey .. "_" .. v42.layerIndex + 1] else v24[v42.nameTranslationKey]
			v43.title = v44

			v43.Size = v16.itemCardSize

			local v45 = if fFlagAXMigrateSlotsSignals then v21 else v5.slotIndex
			v43.isActive = k == v45

			v43.editorSubcategory = v42.editorSubcategory
			v43.slotType = v42.slotType or slotType.BaseSlot
			function v43.onActivated()
				v8.slotClick(v42)

				if v42.deselectable and k == v21 then
					setSlotIndex(1)
					v26(v22[1])
					v6(module3())
				else
					v26(v42)

					local v46 = v12.current.name == avatarScreen.LookDetails
					v11.navigate(avatarScreen.AvatarEditor, {
						[navigationParams.itemView] = itemView.SlotItems
					})

					if v46 then
						v11.navigate(avatarScreen.LookDetails)
					end

					if not v22[k].deselectable or k ~= v21 then
						setSlotIndex(k)
					end
				end
			end
			v43.hide = v42.hide
			table.insert(slots, v43)
		end

		return v40
	end

	local v42 = React.useMemo(fn5, {
		v21,
		v20,
		v9,
		v24,
		v6,
		v8,
		v7,
		v11,
		v22,
		v16,
		v17,
		v19,
		v5,
		v12,
		setSlotIndex,
		v10,
		if fFlagAXSlotBasedEditorCategoryTooltip then v39 else nil,
		v25
	})

	local navHeight = v16.navHeight

	if #v42.slots > 0 then
		navHeight += v16.slotCardTotalHeight
	end

	local v43 = {
		slotNavigationProps = v37,
		slotSubNavigationProps = v42,
		ref = ref,
		navigationFrameHeight = navHeight,
		slotSubNavigationFill = fFlagAXSlotsDisableScrollAwayOnLandscape and p2.slotSubNavigationFill or 1,
		slotCardTotalHeight = v16.slotCardTotalHeight,
		navHeight = v16.navHeight,
		disableScrollAway = if fFlagAXSlotsDisableScrollAwayOnLandscape then v38 else nil,
		absoluteSizeChanged = 0,
		hideFilter = 0
	}

	local v45 = if fFlagAXSlotsDisableScrollAwayOnLandscape then p2.absoluteSizeChanged else nil
	v43.absoluteSizeChanged = v45
	v43.hideFilter = v33
	return v43
end

return useSlotProps
