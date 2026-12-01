local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local RoactGamepad = require(CorePackages.Packages.RoactGamepad)
local focusable = RoactGamepad.Focusable
local AvatarExperienceDeps = require(CorePackages.Packages.AvatarExperienceDeps)
local fitFrameVertical = AvatarExperienceDeps.RoactFitComponents.FitFrameVertical

local module = require("@luauforge/deferred/hqp")
require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")
local module2 = require("@luauforge/bundled/ecU")

local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local fFlagAXCategoryPillPositionAnimation = AvatarExperienceFlags.FFlagAXCategoryPillPositionAnimation
local fFlagAXCatalogSupportDisableFilters = AvatarExperienceFlags.FFlagAXCatalogSupportDisableFilters
local fFlagAXPersonalizedRecommendationsMenu = AvatarExperienceFlags.FFlagAXPersonalizedRecommendationsMenu

local useAvatarRoute = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").AvatarRoute.Hooks.useAvatarRoute
local useShowFilterButtonForPersonalizedRecommendations = require("@luauforge/deferred/hjq").useShowFilterButtonForPersonalizedRecommendations

local function PillsNavigationFrame(props)
	local ref = React.useRef(nil)
	local v5 = React.useRef(nil)
	local theme = useStyle().Theme

	local v6 = React.useMemo(function()
		return module2.extractCategoryById(props.selectedCategoryId, props.categoryTable)
	end, { props.selectedCategoryId, props.categoryTable })

	local v7 = if fFlagAXCatalogSupportDisableFilters then v6.DisableFilters else nil

	local v8 = if fFlagAXPersonalizedRecommendationsMenu then useAvatarRoute() else nil
	local v9

	if fFlagAXPersonalizedRecommendationsMenu then
		local v11 = if v8 then v8.opaque.name else nil
		v9 = useShowFilterButtonForPersonalizedRecommendations(v11, v6, nil)
	else
		v9 = false
	end

	if fFlagAXPersonalizedRecommendationsMenu and v9 then
		v7 = false
	end

	local v10 = v6.Subcategories ~= nil

	local v11 = React.useCallback(function(p2)
		if props.absoluteSizeChanged then
			props.absoluteSizeChanged(p2.AbsoluteSize)
		end
	end, { props.absoluteSizeChanged })

	local createElement = React.createElement
	local v12 = focusable[fitFrameVertical]
	local v13 = {
		width = UDim.new(1, 0),
		FillDirection = Enum.FillDirection.Vertical,
		BackgroundColor3 = theme.BackgroundContrast.Color,
		BackgroundTransparency = theme.BackgroundContrast.Transparency,
		BorderSizePixel = 0,
		LayoutOrder = props.layoutOrderMain,
		ZIndex = 3,
		[React.Change.AbsoluteSize] = v11,
		ref = props.navigationFrameRef,
		defaultChild = ref,
		restorePreviousChildFocus = true
	}

	local createElement2 = React.createElement
	local v16 = {
		layoutOrder = props.layoutOrderMain,
		navHeight = props.navHeightMain,
		zIndex = 1,
		categories = props.categoryTable,
		selectedCategoryId = props.selectedCategoryId,
		selectCategoryId = props.selectCategoryId,
		selectedSubcategoryId = props.selectedSubcategoryId,
		selectSubcategoryId = props.selectSubcategoryId,
		subcategorySelected = props.selectedSubcategoryId ~= nil and v10,
		shouldShowSubcategories = if fFlagAXCategoryPillPositionAnimation then v10 else nil,
		hideFilterButton = 0,
		ref = 0,
		NextSelectionDown = 0,
		NextSelectionUp = 0
	}

	if not fFlagAXCatalogSupportDisableFilters then
		v7 = nil
	end

	v16.hideFilterButton = v7

	v16.ref = ref

	if not v10 and props.showingTopics then
		v5 = props.NextSelectionDown
	end

	v16.NextSelectionDown = v5

	v16.NextSelectionUp = props.NextSelectionUp
	return createElement(v12, v13, { PillsNavigation = createElement2(module, v16) })
end

return React.memo(PillsNavigationFrame)
