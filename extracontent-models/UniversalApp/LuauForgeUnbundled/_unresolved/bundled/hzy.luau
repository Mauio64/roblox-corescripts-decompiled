local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local RoactGamepad = require(CorePackages.Packages.RoactGamepad)
local focusable = RoactGamepad.Focusable
local deviceOrientationMode = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").DeviceOrientationMode
local Cryo = require(CorePackages.Packages.Cryo)
local RoactNavigation = require(CorePackages.Packages.RoactNavigation)
local Foundation = require(CorePackages.Packages.Foundation)
local AvatarExperienceNavigation = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation")
local module2 = require("@luauforge/bundled/hkh")
local module3 = require("@luauforge/bundled/hbv")
local module4 = require("@luauforge/bundled/fRd")
local module5 = require("@luauforge/bundled/egQ")
local AvatarExperienceCommon = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")
local module7 = require("@luauforge/bundled/eho")
local appUserLayers = require("@luauforge/bundled/ehn").AppUserLayers
local module8 = require("@luauforge/bundled/fSE")
local ReactFocusNavigation = require(CorePackages.Packages.ReactFocusNavigation)
local useFocusOnMount = require("@luauforge/bundled/eAm").useFocusOnMount

require("@luauforge/bundled/eaM")

local fullView = AvatarExperienceCommon.Enums.FullView
local module9 = require("@luauforge/bundled/hju")
local module10 = require("@luauforge/bundled/fQU")
local module11 = require("@luauforge/bundled/eiW")
local module12 = require("@luauforge/bundled/haV")
local module13 = require("@luauforge/bundled/ejC")
local module14 = require("@luauforge/bundled/hwK")
local module15 = require("@luauforge/bundled/ejp")
local module16 = require("@luauforge/bundled/hjp")
local avatarExperienceAnalyticsService = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics").AvatarExperienceAnalyticsService
local module17 = require("@luauforge/bundled/haw")

local module18 = require("@luauforge/bundled/hzz")
local createSortAndFiltersStore = module4.Stores.createSortAndFiltersStore
local sendAXCounterV2 = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics").sendAXCounterV2

local useNavigation = require("@game/CorePackages/Workspace/Packages/Navigation").useNavigation
local useSelector = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useSelector
local useLocalization = require("@game/CorePackages/Workspace/Packages/Localization").Hooks.useLocalization
local useAvatarRoute = AvatarExperienceNavigation.AvatarRoute.Hooks.useAvatarRoute
local module19 = require("@luauforge/bundled/eAF")
local useDispatch = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useDispatch

local module20 = require("@luauforge/bundled/him")
local useTokens = Foundation.Hooks.useTokens
local module21 = require("@luauforge/bundled/hzA")
local module22 = require("@luauforge/bundled/hzD")
local module23 = require("@luauforge/bundled/hzE")

local module24 = require("@luauforge/bundled/hxt")
local module25 = require("@luauforge/bundled/hkg")
local module26 = require("@luauforge/bundled/hrj")
local module27 = require("@luauforge/bundled/hxe")
local undoRedoBar = module2.UndoRedoBar
local saveButton = module3.Components.SaveButton

local module28 = require("@luauforge/bundled/hlv")

local slotBasedEditorContext = module4.Context.SlotBasedEditorContext
local screenLayout = module4.Enums.ScreenLayout
local itemView = module4.Enums.ItemView
local avatarEditorCategories = module5.Enums.AvatarEditorCategories
local navigationParams = module4.Enums.NavigationParams
local avatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local module29 = require("@luauforge/bundled/ehk")
local module30 = require("@luauforge/bundled/ehr")

local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")

local module32 = require("@luauforge/bundled/eiO")

local module33 = require("@luauforge/bundled/hsp")

local module34 = require("@luauforge/bundled/hxG")
local module35 = require("@luauforge/bundled/hzF")

local module36 = require("@luauforge/bundled/hxI")

local module37 = require("@luauforge/bundled/hxH")

local fFlagAXAvatarEditorStoresContext = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXAvatarEditorStoresContext
local module38 = require("@luauforge/bundled/hzC")
local fFlagAXResetAvatarButton = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXResetAvatarButton

local fFlagAXSlotsDesktopRedesign = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXSlotsDesktopRedesign

local defineFastString = game:DefineFastString(
	"AXModerationFeatureLayer",
	"AvatarExperience.UA.CustomizeView"
)

local fFlagAXEnableEditorCategoryDeepLink = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagAXEnableEditorCategoryDeepLink
local fFlagAXCustomizeTabDeepLink = AvatarExperienceFlags.FFlagAXCustomizeTabDeepLink

local fFlagAXFixEditorCategoryRenavigation = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagAXFixEditorCategoryRenavigation

local fFlagAXMigrateSlotsSignals = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXMigrateSlotsSignals
local fFlagAXSlotsDesignUpdatesExposureLogging = AvatarExperienceFlags.FFlagAXSlotsDesignUpdatesExposureLogging
local fFlagAXTimeoutAcknowledgementGating = AvatarExperienceFlags.FFlagAXTimeoutAcknowledgementGating
local fStringAXSlotsDesignUpdatesExposureLayer = AvatarExperienceFlags.FStringAXSlotsDesignUpdatesExposureLayer
local defineFastFlag = game:DefineFastFlag("AXEditorBackendLayerExposure", false)
local defineFastString2 = game:DefineFastString("AXEditorBackendLayerName", "AvatarMarketplace.Editor")
local defineFastFlag2 = game:DefineFastFlag("AXRemoveEnhancedAvatarHeadsFtux", false)
local module39 = require("@luauforge/bundled/hzG")
local fFlagAXEnableInventorySearch = AvatarExperienceFlags.FFlagAXEnableInventorySearch
local fFlagAXInventorySearchRestoreSelection = AvatarExperienceFlags.FFlagAXInventorySearchRestoreSelection

local defineFastFlag3 = game:DefineFastFlag("AXCustomizeViewDefaultExposureLogging", false)

local useEnhancedAvatarHeadsFtux = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon").Hooks.useEnhancedAvatarHeadsFtux

local function getCategoryTitle(p2, p3)
	if p3 ~= itemView.SlotItems then
		return "Feature.Avatar.Label.Title.MyInventory"
	end

	local v5 = module11()

	for k, v6 in v5 do
		if v6.NavigationKey == p2 then
			return v6.Title or "Feature.Avatar.Label.Title.MyInventory"
		end
	end

	return "Feature.Avatar.Label.Title.MyInventory"
end

local function getScreenLayout(p2)
	local isPortrait = p2.isPortrait
	local itemView2 = p2.itemView

	if not isPortrait then
		return screenLayout.LandscapeSplit
	end

	if itemView2 == itemView.Off then
		return screenLayout.PortraitSlots
	end

	return screenLayout.PortraitItems
end

local function fn(p2): boolean
	return not Cryo.isEmpty(p2.AvatarExperience.AvatarScene.OutfitTryOn.TryOnItems)
end

local function getSubcategoryNavKey(p2, p3)
	if p3 and p2.Subcategories and p2.Subcategories[p3] then
		return p2.Subcategories[p3].NavigationKey
	end

	return nil
end

local function getSlotIndexForSubcategoryKey(items, p2)
	for k, item in items do
		if item.editorSubcategory == p2 then
			return k
		end
	end

	return nil
end

local function fn2(p2)
	return p2.AvatarExperience.AvatarEditor.Categories.category
end

local function SlotBasedEditorPage()
	local v5 = useTokens()
	local ref = React.useRef(nil)

	local v6 = useAvatarRoute()
	local v7 = useNavigation()
	local v8 = useDispatch()

	if fFlagAXTimeoutAcknowledgementGating then
		AvatarExperienceCommon.Hooks.useAvatarChangeAcknowledgementPrompt(v6.isVisible and module10.isRouteInAvatarEditor(v6))
	end

	local v9 = if not fFlagAXMigrateSlotsSignals then module19(avatarExperienceAnalyticsService) else nil
	local v10 = module19(module17)
	local v11

	if not (fFlagAXMigrateSlotsSignals or not module32()) then
		v11 = React.useMemo(module18, {})
	end

	local v12

	if not (fFlagAXMigrateSlotsSignals or not module33()) then
		v12 = React.useMemo(createSortAndFiltersStore, {})
	end

	local v13, v14 = React.useBinding(false)

	local v15 = useSelector(fn)

	local v16 = useSelector(function(p2)
		return module9(p2, v6.opaque.name)
	end)

	local v17 = useSelector(function(p2): boolean
		return p2.DeviceOrientation == deviceOrientationMode.Portrait
	end)

	local v18 = v16 == fullView.SceneFullView
	local v19 = v16 == fullView.UIFullView

	local v20 = if module39 then module22() else nil

	local v21 = v7.getParam(navigationParams.itemView)
		or v17 and itemView.SlotItems
		or not v17 and itemView.Off

	local v22 = if not fFlagAXMigrateSlotsSignals then v7.getParam(navigationParams.fromScreen) else nil
	local v23

	if fFlagAXMigrateSlotsSignals or not module38 then
		v23 = nil
	else
		v23 = v7.getParam(navigationParams.params)
	end

	local state = nil

	local v24 = if fFlagAXMigrateSlotsSignals then module21() else nil
	local state2, setState, setState2

	if fFlagAXMigrateSlotsSignals then
		state2 = SignalsReact.useSignalState(v24.signalStore.getSlotCategory)
		setState = v24.signalStore.setSlotCategory
		setState2 = v24.signalStore.setSlotIndex
	else
		local useState = React.useState
		local v25

		if fFlagAXSlotsDesktopRedesign then
			v25 = if v17 then module4.Enums.Categories.Avatars else module4.Enums.Categories.All
		else
			v25 = if v17 then module4.Enums.Categories.Avatars else module4.Enums.Categories.Body
		end

		state2, setState = useState(v25)

		state, setState2 = React.useState(1)
	end

	local v26 = { itemScreenTitle = 0 }
	local v27 = state2
	local v28

	if v21 == itemView.SlotItems then
		local v29 = module11()
		local flag = true

		for k, v30 in v29 do
			if v30.NavigationKey == v27 then
				v28 = v30.Title or "Feature.Avatar.Label.Title.MyInventory"
				flag = false
				break
			end
		end

		if flag then
			v28 = "Feature.Avatar.Label.Title.MyInventory"
		end
	else
		v28 = "Feature.Avatar.Label.Title.MyInventory"
	end

	v26.itemScreenTitle = v28
	local v29 = useLocalization(v26)
	local v30

	if fFlagAXMigrateSlotsSignals then
		v30 = v24.screenLayout
	else
		local v31 = { isPortrait = v17, itemView = v21 }
		local isPortrait = v31.isPortrait
		local itemView2 = v31.itemView

		if isPortrait then
			if itemView2 == itemView.Off then
				v30 = screenLayout.PortraitSlots
			else
				v30 = screenLayout.PortraitItems
			end
		else
			v30 = screenLayout.LandscapeSplit
		end
	end

	local v31 = useSelector(fn2)

	local v32 = nil

	local ref2 = if fFlagAXInventorySearchRestoreSelection then React.useRef(false) else nil

	if fFlagAXEnableInventorySearch and fFlagAXAvatarEditorStoresContext then
		local v33

		if fFlagAXInventorySearchRestoreSelection then
			local v34 = { slotCategory = state2, slotIndex = state }
			local ref3 = React.useRef(v34)
			ref3.current = v34
			v33 = React.useCallback(function()
				if not fFlagAXMigrateSlotsSignals then
					return ref3.current.slotCategory, ref3.current.slotIndex
				end

				local signalStore = v24.signalStore
				return signalStore.getSlotCategory(false), signalStore.getSlotIndex(false)
			end, { v24 })
		end

		v32 = module23({
			setSlotCategory = setState,
			setSlotIndex = setState2,
			getSlotSelection = v33
		})
	end

	React.useEffect(function()
		local v33

		if fFlagAXInventorySearchRestoreSelection then
			v33 = ref2.current and not v32
			ref2.current = v32 == true
		else
			v33 = false
		end

		if
			fFlagAXEnableEditorCategoryDeepLink and v7.getParam(navigationParams.category) ~= nil
			or fFlagAXEnableInventorySearch and v32
			or fFlagAXInventorySearchRestoreSelection and v33
		then
			return
		end

		if
			fFlagAXCustomizeTabDeepLink
			and v7.getParam(navigationParams.customizeTab) ~= nil
			and v7.getParam(navigationParams.category) ~= nil
		then
			return
		end

		if v17 and (state2 == module4.Enums.Categories.All or v31 == 1) then
			setState(module4.Enums.Categories.Avatars)

			v8(module13(2, nil))
		end
	end, { v17, state2, v31, v32 })

	if fFlagAXEnableEditorCategoryDeepLink or fFlagAXCustomizeTabDeepLink then
		local v33 = React.useCallback(function(p2, p3)
			local v34 = p2 and module11()[p2]

			if not (v34 and v34.NavigationKey) then
				return
			end

			setState(v34.NavigationKey)
			v8(module12(p2, p3, v10))
			local navigationKey

			if p3 and v34.Subcategories and v34.Subcategories[p3] then
				navigationKey = v34.Subcategories[p3].NavigationKey
			end

			if navigationKey then
				local slotEditorCategory = module4.Constants.SlotEditorCategories[v34.NavigationKey]

				if slotEditorCategory and slotEditorCategory.slots then
					local v35 = nil

					for k, slot in slotEditorCategory.slots do
						if slot.editorSubcategory == navigationKey then
							v35 = k
							break
						end
					end

					if v35 then
						setState2(v35)
					end
				end
			end
		end, { v8, v10 })

		local param = v7.getParam(navigationParams.category)
		local param2 = v7.getParam(navigationParams.subcategory)

		React.useEffect(function()
			if param == nil then
				return
			end

			v33(param, param2)

			if fFlagAXFixEditorCategoryRenavigation then
				if fFlagAXCustomizeTabDeepLink then
					v7.setParams({
						[navigationParams.category] = RoactNavigation.None,
						[navigationParams.subcategory] = RoactNavigation.None,
						[navigationParams.customizeTab] = RoactNavigation.None
					})
				else
					v7.setParams({
						[navigationParams.category] = RoactNavigation.None,
						[navigationParams.subcategory] = RoactNavigation.None
					})
				end
			end
		end, { param, param2, v33 })
	end

	local v33

	if fFlagAXMigrateSlotsSignals then
		v33 = nil
	else
		v33 = React.useCallback(function()
			local v34 = module11()

			for k, v35 in v34 do
				if v35.NavigationKey == avatarEditorCategories.All then
					v8(module12(v35.Category, nil, v10))
					break
				end
			end

			v8(module14(v9, v7.state.routeName))
		end, { v8, v9, v7.state.routeName, v10 })
	end

	local v34

	if not fFlagAXMigrateSlotsSignals then
		v34 = React.useCallback(function()
			local v35 = v6.current.name == avatarScreen.LookDetails
			v7.navigate(avatarScreen.AvatarEditor, {
				[navigationParams.itemView] = itemView.Off
			})

			if v35 then
				v7.navigate(avatarScreen.LookDetails)
			end

			v33()

			if module38 and v22 == avatarScreen.CatalogSearch and v22 ~= v6.opaque.name then
				if v23 and v23.searchParams then
					v8(module8(v7, {
						searchKeyword = v23.searchParams.searchKeyword,
						isKeywordSuggestionEnabled = true
					}))
				end
			elseif v22 and v22 ~= v6.opaque.name then
				v7.navigate(v22)
			end

			v8(module16(v9, v7.state.routeName, fullView.None))
		end, { v33, v7, v22 })
	end

	local v35 = React.useMemo(function()
		return React.createElement(module24, {
			navigation = v7,
			avatarRoute = v6,
			showInventorySearchButton = fFlagAXEnableInventorySearch and fFlagAXAvatarEditorStoresContext and true or nil,
			isInventorySearchActive = if fFlagAXEnableInventorySearch then v32 else nil
		})
	end, { v7, v6, v30, state2, v29, v21, v32 })

	local v36 = React.useCallback(function(p2)
		local v37 = not fFlagAXResetAvatarButton and (p2.showUndoRedo == nil or p2.showUndoRedo)
		local v38 = not (p2.showSaveButton == nil) and p2.showSaveButton

		local v39 = not v15 and 0
			or module30.ActionBar.ActionBarHeight + module30.ActionBar.ActionBarPadding

		return React.createElement(Foundation.View, {
			tag = "col anchor-bottom-left auto-xy size-full-0",
			Position = UDim2.new(0, 0, 1, v5.Radius.Medium),
			padding = { bottom = UDim.new(0, v39) },
			ZIndex = 2
		}, {
			SceneButtons = React.createElement(Foundation.View, {
				tag = "auto-xy size-full-0",
				padding = {
					left = UDim.new(0, v5.Size.Size_500),
					bottom = UDim.new(0, v5.Size.Size_400),
					right = UDim.new(0, v5.Size.Size_500)
				}
			}, {
				BottomLeftButtons = React.createElement(
					Foundation.View,
					{ tag = "auto-xy", Position = UDim2.fromScale(0, 0) },
					{
						UndoRedoBar = v37 and React.createElement(undoRedoBar)
					}
				),
				BottomRightButtons = React.createElement(
					Foundation.View,
					{
						tag = "auto-xy anchor-top-right",
						Position = UDim2.fromScale(1, 0)
					},
					{
						SaveButton = v38 and React.createElement(saveButton)
					}
				)
			}),
			SlotsContainer = React.createElement(module27)
		})
	end, { v15 })

	React.useEffect(function()
		sendAXCounterV2(module29.Counter.TopLevelPageInitialView.SlotBasedEditor)
	end, {})

	if not defineFastFlag2 then
		useEnhancedAvatarHeadsFtux()
	end

	if module34 then
		React.useEffect(function()
			local logLayerExposure = module7.logLayerExposure

			local v37 = if module37 then module36() else appUserLayers.AvatarExperienceUAAllViews
			logLayerExposure(v37)
		end, {})
	end

	if module35 then
		React.useEffect(function()
			module7.logLayerExposure(defineFastString)
		end, {})
	end

	if defineFastFlag then
		React.useEffect(function()
			module7.logLayerExposure(defineFastString2)
		end, {})
	end

	React.useEffect(function()
		if v6.opaque.name == avatarScreen.AvatarEditor then
			v8(module15())
		end
	end, { v6.opaque.name })

	local v37, v38 = ReactFocusNavigation.useMostRecentOrDefaultFocusBehavior()
	local v39 = useFocusOnMount(v37)

	local createElement = React.createElement
	local frame = focusable.Frame
	local v40 = { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ref = v38 }

	local createElement2 = React.createElement
	local provider = slotBasedEditorContext.Provider
	local v43

	if fFlagAXMigrateSlotsSignals then
		v43 = v24
	else
		v43 = {
			handleExitPortraitItems = v34,
			itemView = v21,
			slotCategory = state2,
			setSlotCategory = setState,
			screenLayout = v30,
			slotIndex = state,
			setSlotIndex = setState2,
			categoryInventoryStores = 0,
			sortAndFiltersStore = 0
		}

		if not module32() or fFlagAXAvatarEditorStoresContext then
			v11 = nil
		end

		v43.categoryInventoryStores = v11

		if not module33() or fFlagAXAvatarEditorStoresContext then
			v12 = nil
		end

		v43.sortAndFiltersStore = v12
	end

	local createElement3 = React.createElement
	local v46 = {
		bottomBarEnabled = false,
		showControlBar = true,
		showRobuxBalance = true,
		showUndoRedo = v30 == screenLayout.PortraitItems or v30 == screenLayout.LandscapeSplit,
		showSaveButton = v30 == screenLayout.PortraitItems,
		allowAdaptiveScrolling = v30 ~= screenLayout.PortraitSlots,
		isSceneFullView = v18,
		isUIFullView = v19,
		changeViewFunction = v20,
		topBar = v35,
		multiTryOnBottomBarRef = ref,
		disableScrollViewBindings = v13,
		sceneUi = 0
	}

	local v47 = if not fFlagAXSlotsDesktopRedesign and v30 == screenLayout.LandscapeSplit and not v18 then v36({
		showUndoRedo = false
	}) else nil
	v46.sceneUi = v47

	local v48 = {
		Inventory = (v30 == screenLayout.LandscapeSplit or v30 == screenLayout.PortraitItems) and React.createElement(module26, {
			updateDisableScrollView = v14,
			defaultFocusRef = v39
		}),
		SlotsContainer = 0
	}

	local v50 = if v30 == screenLayout.PortraitSlots and not v18 then v36({}) else nil
	v48.SlotsContainer = v50
	local v41 = {
		SlotBasedEditorContext = createElement2(provider, { value = v43 }, {
			AvatarExperienceView = createElement3(module25, v46, v48)
		}),
		OnFocusExperimentExposureLogger = 0
	}
	local v51

	if defineFastFlag3 or fFlagAXSlotsDesignUpdatesExposureLogging then
		local createElement4 = React.createElement

		local avatarExperienceUACustomizeView = if defineFastFlag3 then appUserLayers.AvatarExperienceUACustomizeView else nil
		v51 = createElement4(module28, {
			ixpTests = {},
			flagIXPTestLayers = {
				avatarExperienceUACustomizeView,
				if fFlagAXSlotsDesignUpdatesExposureLogging then fStringAXSlotsDesignUpdatesExposureLayer else nil
			}
		})
	end

	v41.OnFocusExperimentExposureLogger = v51
	return createElement(frame, v40, v41)
end

return (module20(SlotBasedEditorPage))
