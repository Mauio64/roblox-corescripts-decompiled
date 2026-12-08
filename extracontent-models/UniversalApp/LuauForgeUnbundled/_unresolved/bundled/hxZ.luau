local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local RoactGamepad = require(CorePackages.Packages.RoactGamepad)
local useNavigation = require("@game/CorePackages/Workspace/Packages/Navigation").useNavigation
local useSelector = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useSelector
local useDispatch = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useDispatch
local getUseSelectorDeepEquals = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon").Utils.getUseSelectorDeepEquals
local module = require("@luauforge/bundled/hgg")
local widgetHeader = module.WidgetComponents.WidgetHeader
local widgetLayout = module.WidgetComponents.WidgetLayout
local widgetListItem = module.WidgetComponents.WidgetListItem
local grid = module.GridComponents.Grid
local Foundation = require(CorePackages.Packages.Foundation)
local useTokens = Foundation.Hooks.useTokens
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local fFlagAXCatalogCategoriesStoreImprovePerf = AvatarExperienceFlags.FFlagAXCatalogCategoriesStoreImprovePerf
local fFlagAXSubscriptionRefetchEvictStores = AvatarExperienceFlags.FFlagAXSubscriptionRefetchEvictStores
local fFlagAXGridKeepPlaceholderTileOnLoad = AvatarExperienceFlags.FFlagAXGridKeepPlaceholderTileOnLoad

local module3 = require("@luauforge/bundled/eho")

local module4 = require("@luauforge/bundled/fQU")
local module5 = require("@luauforge/bundled/dJH")
local module6 = require("@luauforge/bundled/ehr")
local module7 = require("@luauforge/bundled/hsV")
require("@luauforge/bundled/hxU")
local getFooterVisibilityFromItemFooters = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCatalog").Utils.getFooterVisibilityFromItemFooters

local module8 = require("@luauforge/bundled/htG")

local module9 = require("@luauforge/bundled/eoh")
local module10 = require("@luauforge/bundled/eoi")
local module11 = require("@luauforge/bundled/hya")

local function getPlaceholderTileId(p2)
	if p2.id == nil then
		return nil
	end

	return `{p2.type}-{p2.id}`
end

return (React.forwardRef(function(props, p2)
	local v5 = RoactGamepad.useRefCache()
	local v6 = useNavigation()
	local v7 = useSelector(function(p3)
		return p3.Search.SearchesInCatalog[props.searchUuid]
	end, getUseSelectorDeepEquals())
	local v8 = useDispatch()
	local entryRowIndex = props.entryRowIndex

	local v9 = useSelector(function(p3)
		return p3.AvatarExperience.Common.Widgets.HydratedWidgetData.Look
	end, getUseSelectorDeepEquals())

	local row = props.row
	local itemsPerRow = props.itemsPerRow

	local v10 = if fFlagAXGridKeepPlaceholderTileOnLoad then module11(row, getPlaceholderTileId) else nil

	local key = v6.state.key
	local v11 = module5.ImpressionsEvents.AvatarItems .. (not key and "" or string.gsub(key, "[-{}]", ""))

	local keyword = v7 and v7.keyword
	local v12

	if fFlagAXCatalogCategoriesStoreImprovePerf then
		v12 = module8(
			props.fromSearch,
			props.selectedCategory,
			props.selectedSubcategory,
			props.selectedCategoryInfo
		)
	else
		v12 = module8(props.fromSearch)
	end

	local impressionsCategory = v12.impressionsCategory
	local impressionsSubcategory = v12.impressionsSubcategory
	local impressionsTaxonomyId = v12.impressionsTaxonomyId

	local v13 = module6.AnalyticsContext.Catalog

	if props.fromSearch then
		v13 = module6.AnalyticsContext.CatalogSearch
	end

	local v14 = if module10.isEnabled() then module3.readTestVariable(module10.EnabledForUser) else nil

	local useCallback = React.useCallback
	local function fn(p3)
		if p3 then
			if v14 and props.onThumbnailLoaded then
				props.onThumbnailLoaded(props.searchUuid, p3)
			else
				v8(module9.AppendThumbnail(props.searchUuid, p3))
			end
		end
	end

	local searchUuid = props.searchUuid
	local v16 = if v14 then props.onThumbnailLoaded else nil
	local v17 = useCallback(fn, { searchUuid, v16 })

	local creatorNameTileFooterEnabled = module4.getCreatorNameTileFooterEnabled(props.widgetConfiguration)

	local v19 = if props.template then props.template.itemFooters else nil
	local v20 = getFooterVisibilityFromItemFooters(v19)

	local v21 = useTokens()
	local v22 = React.useCallback(function(p3)
		if props.gamepadNavigationFocusPos:getValue().Y ~= props.entryRowIndex then
			return
		end

		props.setGamepadNavigationFocusPos(Vector2.new(p3, props.entryRowIndex))

		if props.onFocusGained then
			props.onFocusGained()
		end
	end, {
		props.gamepadNavigationFocusPos,
		props.setGamepadNavigationFocusPos,
		props.entryRowIndex,
		props.onFocusGained
	})

	local v23 = React.useCallback(function(p3)
		local index = p3.index
		local item = p3.item
		local createElement = React.createElement
		local frame = RoactGamepad.Focusable.Frame
		local v24 = {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.fromScale(1, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			ref = v5[index],
			NextSelectionRight = 0,
			NextSelectionLeft = 0,
			onFocusGained = 0
		}
		local v25 = if index < itemsPerRow then v5[index + 1] else nil
		v24.NextSelectionRight = v25
		local v26 = if index > 1 then v5[index - 1] else nil
		v24.NextSelectionLeft = v26
		function v24.onFocusGained()
			v22(index)
		end

		local createElement2 = React.createElement
		local v29 = {
			analyticsContext = v13,
			analyticsItemCountPerPage = module6.PageFetchLimit,
			index = (entryRowIndex - 1) * itemsPerRow + index,
			itemType = item.type,
			itemId = item.id,
			adTrackingData = item.encryptedAdTrackingData,
			isSponsoredItem = false,
			cardStyle = props.cardStyle,
			itemDetailsPeekViewRefs = props.itemDetailsPeekViewRefs,
			resultsListRef = props.gridRef,
			impressionsTag = v11,
			impressionsSchema = "defaultItem",
			impressionsGroup = nil,
			impressionsSearch = keyword,
			impressionsCategory = impressionsCategory,
			impressionsSubcategory = impressionsSubcategory,
			impressionsTaxonomyId = impressionsTaxonomyId,
			impressionsId = item.id,
			gridInformation = {
				gridPositionRow = props.catalogRowIndex,
				gridPositionColumn = index
			},
			thumbailAspectRatio = props.thumbnailAspectRatio,
			thumbnailScaleType = props.thumbnailScaleType,
			thumbnailSize = item.type == "Look" and "w=300&h=450" or props.thumbnailSize,
			creatorNameTileFooterEnabled = creatorNameTileFooterEnabled,
			onThumbnailLoaded = v17,
			isCreatorNameVisible = v20.isCreatorNameVisible,
			isTitleVisible = v20.isTitleVisible,
			isPriceVisible = v20.isPriceVisible,
			lookData = 0,
			isOrganic = true
		}
		local v30

		if item.type == "Look" then
			if fFlagAXSubscriptionRefetchEvictStores then
				if v9 then
					v30 = v9[tostring(item.id)]
				end
			else
				v30 = v9[tostring(item.id)]
			end
		end

		v29.lookData = v30
		return createElement(frame, v24, {
			CatalogItemCard = createElement2(module7, v29)
		})
	end, {
		itemsPerRow,
		v22,
		v13,
		entryRowIndex,
		props.cardStyle,
		props.itemDetailsPeekViewRefs,
		props.gridRef,
		v11,
		keyword,
		impressionsCategory,
		impressionsSubcategory,
		"defaultItem",
		nil,
		props.thumbnailAspectRatio,
		props.thumbnailScaleType,
		props.thumbnailSize,
		creatorNameTileFooterEnabled,
		v17,
		v9
	})

	local element = React.createElement(grid, {
		itemsPerRow = itemsPerRow,
		getItemId = function(p3)
			return p3.id
		end,
		getItemKey = fFlagAXGridKeepPlaceholderTileOnLoad and v10 and function(p3, p4)
			return v10[p4]
		end or nil,
		gapHorizontal = v21.Gap.Medium,
		gapVertical = v21.Gap.Large,
		Size = UDim2.fromScale(1, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		items = row,
		renderItem = v23
	})

	local createElement = React.createElement
	local v25 = {
		ref = p2,
		NextSelectionUp = props.NextSelectionUp,
		NextSelectionDown = props.NextSelectionDown,
		NextSelectionRight = props.NextSelectionRight,
		padding = props.padding,
		horizontalMargin = 0
	}

	local createElement2 = React.createElement
	local v29 = if props.descriptionKey or props.titleKey then React.createElement(widgetHeader, {
		descriptionText = props.descriptionText,
		descriptionKey = props.descriptionKey,
		titleKey = props.titleKey,
		titleText = props.titleText,
		LayoutOrder = 1
	}) else nil
	return createElement(widgetListItem, v25, {
		Widget = createElement2(widgetLayout, {
			headerSlot = v29,
			contentSlot = element
		})
	})
end))
