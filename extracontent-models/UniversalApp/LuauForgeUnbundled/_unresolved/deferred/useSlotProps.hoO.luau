local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local Cryo = require(CorePackages.Packages.Cryo)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local module = require("@luauforge/bundled/epq")
local useLocalization = require("@game/CorePackages/Workspace/Packages/Localization").Hooks.useLocalization
local module2 = require("@luauforge/bundled/dZh")
local module3 = require("@luauforge/bundled/dZi")
local useDispatch = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useDispatch
local Foundation = require(CorePackages.Packages.Foundation)
local useTokens = Foundation.Hooks.useTokens
local module4 = require("@luauforge/bundled/fLv")
local useSlotBasedEditorContext = module4.Context.useSlotBasedEditorContext
local constants = module4.Constants
local module5 = require("@luauforge/bundled/dYw")
local buildSlots = module4.Utils.buildSlots
local buildBodySlotViewportProps = module4.Utils.buildBodySlotViewportProps
local avatarEditorSubcategories = require("@luauforge/bundled/dWJ").Enums.AvatarEditorSubcategories
local slotCircularGradientFrame = module4.Components.SlotCircularGradientFrame
local categories = module4.Enums.Categories
local clearAllButton = module4.Components.ClearAllButton
local AvatarExperienceNavigation = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation")
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")

local slotItemCardThumbnail = module4.Components.SlotItemCardThumbnail
local useSelector = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useSelector
local useNavigation = require("@game/CorePackages/Workspace/Packages/Navigation").useNavigation

local module8 = require("@luauforge/bundled/gSl")
local module9 = require("@luauforge/deferred/hoP")
local module10 = require("@luauforge/bundled/eqw")
local module11 = require("@luauforge/deferred/gSK")
local module12 = require("@luauforge/bundled/dYP")
local getAssetTypesByCategory = module4.Utils.getAssetTypesByCategory
local useSlotItemCardBreakpoints = module4.Hooks.useSlotItemCardBreakpoints

require("@luauforge/deferred/hoQ")
require("@luauforge/deferred/hoU")
require("@luauforge/deferred/hoW")
local itemView = module4.Enums.ItemView
local navigationParams = module4.Enums.NavigationParams
local avatarScreen = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Enums.AvatarScreen
local useAvatarRoute = AvatarExperienceNavigation.AvatarRoute.Hooks.useAvatarRoute
local deviceOrientationMode = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").DeviceOrientationMode

local module13 = require("@luauforge/deferred/hbu")
local slotType = module4.Enums.SlotType

local module14 = require("@luauforge/deferred/gVM")
local fFlagAXEditorSubcategoryFilters = AvatarExperienceFlags.FFlagAXEditorSubcategoryFilters
local module15 = require("@luauforge/deferred/hoY")

local fFlagAXSlotBasedEditorCategoryTooltip = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXSlotBasedEditorCategoryTooltip

local fFlagAXSlotsDesktopRedesign = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXSlotsDesktopRedesign
local fFlagAXMigrateSlotsSignals = AvatarExperienceFlags.FFlagAXMigrateSlotsSignals
local fFlagAXSlotsDisableScrollAwayOnLandscape = AvatarExperienceFlags.FFlagAXSlotsDisableScrollAwayOnLandscape
local defineFastFlag = game:DefineFastFlag("AXSlotCategoriesNilCheck", false)
local fFlagAXSlotEditorCategoryMenu = AvatarExperienceFlags.FFlagAXSlotEditorCategoryMenu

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

	local hideFilter = v30 and v30.hideFilter
	local hideFilter2 = v31 and v31.hideFilter
	local v32 = hideFilter or hideFilter2

	local function fn4()
		local v33 = {
			navHeight = v16.navHeight,
			categories = table.clone(constants.SlotEditorCategories),
			onSlotCategorySelected = v29,
			enableSnapToSelectedItem = true,
			LayoutOrder = 2,
			slotCategory = v20
		}

		if fFlagAXSlotsDesktopRedesign then
			v33.categories[categories.All].hide = v13
		end

		v33.categories[categories.Avatars].hide = not (fFlagAXSlotsDesktopRedesign or v13)
		v33.categories[categories.Emotes].hide = not (fFlagAXSlotsDesktopRedesign or v13)

		if fFlagAXSlotEditorCategoryMenu then
			v33.showFilterButton = (fFlagAXSlotsDesktopRedesign or v13) and not v32
		end

		return v33
	end

	local v35 = React.useMemo(fn4, {
		v13,
		v20,
		if fFlagAXSlotEditorCategoryMenu then v32 else nil,
		v16,
		v29
	})
	local v36

	if fFlagAXSlotsDisableScrollAwayOnLandscape then
		v36 = not v13 or constants.SlotEditorCategories[v20].disableScrollAway
	else
		v36 = nil
	end

	local v37

	if fFlagAXSlotBasedEditorCategoryTooltip then
		local v38 = useSelector(function(p3)
			return p3.AvatarExperience.Common.FullView.AvatarEditor
		end)

		local function fn5()
			local v39 = tostring(v38) ~= "FullView.SceneFullView"
			local v40 = p2.slotSubNavigationFill == 1
				or p2.slotSubNavigationFill == nil
				or fFlagAXSlotsDisableScrollAwayOnLandscape and v36

			return v39 and v40
		end

		v37 = React.useMemo(fn5, {
			v38,
			p2.slotSubNavigationFill,
			if fFlagAXSlotsDisableScrollAwayOnLandscape then v36 else nil
		})
	else
		v37 = nil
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

			for k, v38 in v22 do
				local v39

				if v38.eligibleSubcategories == nil then
					v39 = v38.editorSubcategory == v25[v14].Subcategories[v15].NavigationKey
				else
					v39 = table.find(v38.eligibleSubcategories, v25[v14].Subcategories[v15].NavigationKey)
				end

				if v39 then
					setSlotIndex(k)
					return
				end
			end
		end
	end, { v14, v15, setSlotIndex, setSlotCategory, v25, v22, v21 })

	local function fn5()
		local v38 = {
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
			canShowTooltip = if fFlagAXSlotBasedEditorCategoryTooltip then v37 else nil
		}

		if v20 ~= categories.Body then
			v38.clearAllButton = {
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

		for k, v40 in v22 do
			local slots = v38.slots
			local v41 = {
				renderHeaderSlot = function()
					if v40.editorSubcategory == avatarEditorSubcategories.PurchasedCharacters then
						return React.createElement(
							module13,
							buildBodySlotViewportProps(module5.DefaultBodyColor3, v17)
						)
					end

					if v40.editorSubcategory == avatarEditorSubcategories.Skin then
						return React.createElement(slotCircularGradientFrame, {
							Colors = v19
						})
					end

					if v40.editorSubcategory == avatarEditorSubcategories.Build then
						return React.createElement(slotItemCardThumbnail, {
							icon = v40.icon,
							iconFrameStyles = v16.slotItemCardThumbnailStyles.iconFrameStyles,
							ignoredUrl = true
						})
					end

					local v42 = false

					if table.find(v40.assetTypes, Enum.AvatarAssetType.Face) then
						local v43 = v17[tostring(Enum.AvatarAssetType.DynamicHead.Value)]
						v42 = v43 ~= nil and next(v43) and true or false
					end

					return React.createElement(slotItemCardThumbnail, {
						url = v40.thumbnailUrl,
						icon = v40.icon,
						enableThumbnailOverlay = v42,
						iconFrameStyles = v16.slotItemCardThumbnailStyles.iconFrameStyles
					})
				end,
				BackgroundTransparency = not v40.thumbnailUrl and v40.editorSubcategory ~= avatarEditorSubcategories.Skin and v40.editorSubcategory ~= avatarEditorSubcategories.Build and v40.editorSubcategory ~= avatarEditorSubcategories.PurchasedCharacters and 1 or nil,
				title = 0,
				Size = 0,
				isActive = 0,
				editorSubcategory = 0,
				slotType = 0,
				onActivated = 0,
				hide = 0
			}

			local v42 = if v40.slotType == slotType.LayeredSlot then v24[v40.nameTranslationKey .. "_" .. v40.layerIndex + 1] else v24[v40.nameTranslationKey]
			v41.title = v42

			v41.Size = v16.itemCardSize

			local v43 = if fFlagAXMigrateSlotsSignals then v21 else v5.slotIndex
			v41.isActive = k == v43

			v41.editorSubcategory = v40.editorSubcategory
			v41.slotType = v40.slotType or slotType.BaseSlot
			function v41.onActivated()
				v8.slotClick(v40)

				if v40.deselectable and k == v21 then
					setSlotIndex(1)
					v26(v22[1])
					v6(module3())
				else
					v26(v40)

					local v44 = v12.current.name == avatarScreen.LookDetails
					v11.navigate(avatarScreen.AvatarEditor, {
						[navigationParams.itemView] = itemView.SlotItems
					})

					if v44 then
						v11.navigate(avatarScreen.LookDetails)
					end

					if not v22[k].deselectable or k ~= v21 then
						setSlotIndex(k)
					end
				end
			end
			v41.hide = v40.hide
			table.insert(slots, v41)
		end

		return v38
	end

	local v40 = React.useMemo(fn5, {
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
		if fFlagAXSlotBasedEditorCategoryTooltip then v37 else nil,
		v25
	})

	local navHeight = v16.navHeight

	if #v40.slots > 0 then
		navHeight += v16.slotCardTotalHeight
	end

	local v41 = {
		slotNavigationProps = v35,
		slotSubNavigationProps = v40,
		ref = ref,
		navigationFrameHeight = navHeight,
		slotSubNavigationFill = fFlagAXSlotsDisableScrollAwayOnLandscape and p2.slotSubNavigationFill or 1,
		slotCardTotalHeight = v16.slotCardTotalHeight,
		navHeight = v16.navHeight,
		disableScrollAway = if fFlagAXSlotsDisableScrollAwayOnLandscape then v36 else nil,
		absoluteSizeChanged = 0,
		hideFilter = 0
	}

	local v43 = if fFlagAXSlotsDisableScrollAwayOnLandscape then p2.absoluteSizeChanged else nil
	v41.absoluteSizeChanged = v43
	v41.hideFilter = v32
	return v41
end

return useSlotProps
