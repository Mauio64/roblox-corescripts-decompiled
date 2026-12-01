local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
require("@game/CorePackages/Workspace/Packages/AppCommonLib")
local fullView = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon").Enums.FullView
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local avatarScreen = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Enums.AvatarScreen
local useNavigation = require("@game/CorePackages/Workspace/Packages/Navigation").useNavigation
local RoactUtils = require("@game/CorePackages/Workspace/Packages/RoactUtils")
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useStore = RoactUtils.Hooks.RoactRodux.useStore
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState

local module3 = require("@luauforge/bundled/dXd")
local module4 = require("@luauforge/bundled/eam")
local module5 = require("@luauforge/bundled/eau")
local module6 = require("@luauforge/deferred/hou")
local module7 = require("@luauforge/bundled/dXi")

local module8 = require("@luauforge/bundled/hiE")

local module9 = require("@luauforge/deferred/hqu")

require("@luauforge/bundled/eav")

local fFlagAXCatalogSupportDisableFilters = AvatarExperienceFlags.FFlagAXCatalogSupportDisableFilters
local fFlagAXMoveCatalogFilterToL1Navigation = AvatarExperienceFlags.FFlagAXMoveCatalogFilterToL1Navigation
local fFlagAXCatalogSearchSupportDisableFilters = AvatarExperienceFlags.FFlagAXCatalogSearchSupportDisableFilters
local fFlagAXCatalogCategoriesSDUI = AvatarExperienceFlags.FFlagAXCatalogCategoriesSDUI
local fFlagAXMigrateAllTabToSduiDev = AvatarExperienceFlags.FFlagAXMigrateAllTabToSduiDev
local fFlagAXCatalogSduiSingleRetryButtonOnError = AvatarExperienceFlags.FFlagAXCatalogSduiSingleRetryButtonOnError
local fFlagAXSduiProcessCatalogDeepLink = AvatarExperienceFlags.FFlagAXSduiProcessCatalogDeepLink
local fFlagAXPersonalizedRecommendationsMenu = AvatarExperienceFlags.FFlagAXPersonalizedRecommendationsMenu
local module10 = require("@luauforge/deferred/hjq")

local useShowFilterButtonForPersonalizedRecommendations = module10.useShowFilterButtonForPersonalizedRecommendations

require("@luauforge/deferred/hqh")

local function useCatalogResultListNavigationViewModel(data)
	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)

	local v5 = useNavigation()
	local theme = useStyle().Theme

	local fromSearch = data.fromSearch
	local items = if data.searchInCatalog then data.searchInCatalog.items or nil else nil
	local v6 = data.focusedWidget and data.focusedWidget.active and true or false

	local flag = true
	local v7, v8

	if data.hidePillBar then
		v7 = false
		v8 = false
	else
		v8 = fromSearch
		v7 = v8
	end

	if data.hideTopBar then
		flag = false
		v7 = false
		v8 = false
	end

	local routeName = v5.state.routeName
	local searchKeyword

	if routeName == avatarScreen.CatalogSearch then
		searchKeyword = (v5.getParam("searchParams") or {}).searchKeyword
	end

	local v9 = if flag then ref else nil
	local v10 = nil

	local disableFilters = nil
	local v11

	if fFlagAXCatalogCategoriesSDUI and not fFlagAXMigrateAllTabToSduiDev then
		v11 = useSignalState(module4.getCatalogCategoriesStore().getCategories)
	end

	local v12

	if fromSearch then
		v12 = module4.getCatalogSearchSelectionStore()
	else
		v12 = module4.getCatalogSelectionStore()
	end

	local v13 = useSignalState(v12.selectedCategoryId)
	local v14 = useSignalState(v12.selectedSubcategoryId)

	if fFlagAXCatalogSupportDisableFilters then
		v10 = useSignalState(v12.selectedCategoryInfo)
		disableFilters = v10.DisableFilters
	end

	local v15

	if fFlagAXMigrateAllTabToSduiDev then
		local v16 = useDispatch()
		local v17 = useStore()
		local axAnalytics = data.axAnalytics
		local ref3 = React.useRef(`{v13}:{v14}`)
		React.useEffect(function()
			if ref3.current == `{v13}:{v14}` then
				return
			end

			ref3.current = `{v13}:{v14}`

			if v17:getState().AvatarExperience.Common.FullView[routeName] == fullView.SceneFullView then
				v16(module6(axAnalytics, routeName))
			end
		end, { v13, v14, v17, axAnalytics, v16 })

		v15 = React.useMemo(function()
			return {
				activeCategoryId = v12.selectedCategoryId,
				activeSubcategoryId = v12.selectedSubcategoryId
			}
		end, { v12 })

		React.useEffect(function()
			local v18 = module5.publishActiveStore(v12)
			return function()
				module5.releaseActiveStore(v18)
			end
		end, { v12 })

		local ref4 = React.useRef(`{v13}:{v14}`)
		local onCategoryOrSubcategoryChangeById = data.onCategoryOrSubcategoryChangeById
		React.useEffect(function()
			local formatted = `{v13}:{v14}`

			if ref4.current == formatted then
				return
			end

			ref4.current = formatted

			if onCategoryOrSubcategoryChangeById and v13 then
				onCategoryOrSubcategoryChangeById(v13, v14)
			end
		end, { v13, v14, onCategoryOrSubcategoryChangeById })
	end

	if fFlagAXSduiProcessCatalogDeepLink then
		module9()
	end

	local v16

	if fFlagAXMigrateAllTabToSduiDev and fFlagAXCatalogSduiSingleRetryButtonOnError then
		v16 = module8()
	end

	local v17

	if module7() or fFlagAXMoveCatalogFilterToL1Navigation then
		v17 = module3.CatalogMainNavHeight
	else
		v17 = module3.MainNavHeight
	end

	local v19 = if fFlagAXCatalogSearchSupportDisableFilters then not disableFilters else nil
	local v20 = if fFlagAXPersonalizedRecommendationsMenu then useShowFilterButtonForPersonalizedRecommendations(
		routeName,
		v10,
		nil
	) else false
	local v22

	if fFlagAXPersonalizedRecommendationsMenu then
		v22 = module10.getMarketplaceSurfaceForRoute(routeName)
	end

	local v23

	if fFlagAXPersonalizedRecommendationsMenu then
		v23 = module10.useVisibleEntryPointSurface(v22)
	end

	local v26 = {}
	v26.backgroundTransparency = theme.BackgroundDefault.Transparency or 1
	v26.backgroundColor = theme.BackgroundDefault.Color
	v26.restorePreviousChildFocus = data.restorePreviousChildFocus
	v26.topPanelRef = data.topPanelRef
	v26.defaultChildRef = if flag then ref else ref2
	local v27 = if data.hasEntries then data.gridRef else nil
	v26.nextSelectionDown = v27
	v26.updateHeightBinding = data.updateHeightBinding

	v26.showNavBar = flag
	v26.showTopics = v8
	v26.showFilterButtonLayout = v7 and not (v8 or fFlagAXMoveCatalogFilterToL1Navigation)
	v26.focusedWidgetActive = v6

	v26.catalogAnalytics = data.catalogAnalytics
	v26.axAnalytics = data.axAnalytics
	v26.navHeightMain = v17
	v26.navBarRef = ref
	v26.navBarNextSelectionDown = if v8 then ref2 else nil
	v26.backToTopSignal = data.backToTopSignal
	v26.fromSearch = fromSearch
	v26.onCategoryOrSubcategoryChange = data.onCategoryOrSubcategoryChange
	v26.onCategoryOrSubcategoryChangeById = data.onCategoryOrSubcategoryChangeById
	v26.selectedCategoryId = v13
	v26.selectedSubcategoryId = v14

	if not fFlagAXCatalogCategoriesSDUI then
		v11 = nil
	end

	v26.categories = v11

	v26.pillBarRef = ref2
	v26.pillBarNextSelectionUp = v9
	v26.topicBarItems = items
	v26.searchKeyword = searchKeyword
	v26.showTopicBarFilterButton = fFlagAXPersonalizedRecommendationsMenu
		and fFlagAXCatalogSearchSupportDisableFilters
		and v20
		and true
		or v19

	v26.filterButtonLayoutShowFilterButton = not fFlagAXCatalogSupportDisableFilters or not disableFilters
	v26.filterButtonLayoutNextSelectionUp = v9

	v26.focusedWidgetTitle = data.focusedWidget.title
	v26.focusedWidgetLocalizedTitle = data.focusedWidget.localizedTitle
	v26.focusedWidgetLocalizedTooltip = data.focusedWidget.localizedTooltip
	v26.focusedWidgetPersonalizedRecommendationsSurface = v23
	v26.showCloseIcon = data.showCloseIcon
	v26.searchUuid = data.searchUuid
	v26.onCloseFocusedWidget = data.onCloseFocusedWidget
	v26.pageIdentifier = if fFlagAXMigrateAllTabToSduiDev then routeName else nil
	v26.context = fFlagAXMigrateAllTabToSduiDev and "catalog-tab:recommended" or nil
	v26.catalogSelectionReader = v15
	local v30 = if fFlagAXMigrateAllTabToSduiDev and fFlagAXCatalogSduiSingleRetryButtonOnError then not v16 else nil
	v26.shouldDisplayCategoryMenuError = v30
	return v26
end

return useCatalogResultListNavigationViewModel
