local CorePackages = game:GetService("CorePackages")

local Roact = require(CorePackages.Packages.Roact)
local React = require(CorePackages.Packages.React)
local t = require(CorePackages.Packages.t)

local RoactNavigation = require(CorePackages.Packages.RoactNavigation)
local withNavigation = RoactNavigation.withNavigation
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local UIBlox = require(CorePackages.Packages.UIBlox)

local AvatarExperienceDeps = require(CorePackages.Packages.AvatarExperienceDeps)
require("@luauforge/bundled/eaM")

local roactFitComponents = AvatarExperienceDeps.RoactFitComponents
local fitFrameVertical = roactFitComponents.FitFrameVertical

local button = UIBlox.App.Button.Button
local buttonType = UIBlox.App.Button.Enum.ButtonType
local withStyle = UIBlox.Style.withStyle
local withLocalization = require("@game/CorePackages/Workspace/Packages/Localization").withLocalization

local roactServices = require("@game/CorePackages/Workspace/Packages/RoactServices").RoactServices
local module = require("@luauforge/bundled/eyY")

local module2 = require("@luauforge/bundled/fQU")
local recommendationsType = require("@luauforge/bundled/egQ").Enums.RecommendationsType
local module3 = require("@luauforge/bundled/hgg")
local widgetHeader = module3.WidgetComponents.WidgetHeader
local widgetLayout = module3.WidgetComponents.WidgetLayout
local module4 = require("@luauforge/bundled/hrE")

local widgetPanelContainer = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCatalog").Components.WidgetPanelContainer

local module5 = require("@luauforge/bundled/hsS")

local AvatarExperienceNavigation = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation")
local avatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local avatarRoute = AvatarExperienceNavigation.AvatarRoute.AvatarRoute
local module7 = require("@luauforge/bundled/fRU")
local module8 = require("@luauforge/bundled/fOV")
local module9 = require("@luauforge/bundled/hug")
local navigateWithLock = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Thunks.NavigateWithLock

local performFetch = require("@game/CorePackages/Workspace/Packages/Http").PerformFetch
local module10 = require("@luauforge/bundled/fRT")

local DefaultMetricsGridView = require("@game/CorePackages/Packages/_Index/UIBlox/UIBlox/App/Grid/DefaultMetricsGridView")
local scrollingAppCarousel = require("@luauforge/bundled/euj").ScrollingAppCarousel
local module12 = require("@luauforge/bundled/hui")
local module13 = require("@luauforge/bundled/ehk")
local module14 = require("@luauforge/bundled/fRL")
local module15 = require("@luauforge/bundled/eho")
local reducerUtils = require("@luauforge/bundled/eaN").Utils.ReducerUtils

local module16 = require("@luauforge/bundled/huh")

local module17 = require("@luauforge/bundled/ejf")
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local module19 = require("@luauforge/bundled/eiP")
local fFlagAXCatalogCategoriesSDUI = AvatarExperienceFlags.FFlagAXCatalogCategoriesSDUI
local fFlagAXMigrateAllTabToSduiDev = AvatarExperienceFlags.FFlagAXMigrateAllTabToSduiDev
local fFlagAXLogNilCategoryAndSubcategorySelection = AvatarExperienceFlags.FFlagAXLogNilCategoryAndSubcategorySelection
local fFlagAXAvatarTabWidgetRecommendation = AvatarExperienceFlags.FFlagAXAvatarTabWidgetRecommendation
local fFlagAXPersonalizedRecommendationsMenu = AvatarExperienceFlags.FFlagAXPersonalizedRecommendationsMenu
local fFlagAXEnableInventorySearch = AvatarExperienceFlags.FFlagAXEnableInventorySearch

local v5 = if fFlagAXEnableInventorySearch then require("@luauforge/bundled/fSE") else nil

local v6 = if fFlagAXEnableInventorySearch then require("@luauforge/bundled/ekA") else nil

local module20 = require("@luauforge/bundled/ekt")
local module21 = require("@luauforge/bundled/dPk")
local module22 = require("@luauforge/bundled/eAF")
local useNavigateToCatalogCategory = require("@luauforge/bundled/huj").useNavigateToCatalogCategory

local defineFastFlag = game:DefineFastFlag("AXYouMayAlsoLikeExposureLogging", false)
local defineFastFlag2 = game:DefineFastFlag("AXHideEmptyRecommendations", false)
local fFlagAXAvatarTabLooksYouMayAlsoLike = AvatarExperienceFlags.FFlagAXAvatarTabLooksYouMayAlsoLike

local defineFastFlag3 = game:DefineFastFlag("AXRecommendedItemsExposureLogging", false)
local fStringAXRecommendedItemsExposureLayer = AvatarExperienceFlags.FStringAXRecommendedItemsExposureLayer

local fFlagAXRecommendedItemsImpressionExposureLogging = AvatarExperienceFlags.FFlagAXRecommendedItemsImpressionExposureLogging

local fFlagAXEditorRecommendedItemsUnifiedImpressions = AvatarExperienceFlags.FFlagAXEditorRecommendedItemsUnifiedImpressions

local v7 = {
	TILE_WIDTH = 100,
	TILE_HEIGHT = 180,
	CAROUSEL_POSITION = { leftPosition = 28, rightPosition = 15 },
	CAROUSEL_HEIGHT = 240,
	CAROUSEL_ITEM_PADDING = 10,
	WIDGET_LAYOUT_PADDING = 20
}

local extended = Roact.PureComponent:extend("RecommendedItems")

local strictInterface = t.strictInterface
local v8 = {
	categoryInfo = t.table,
	LayoutOrder = t.optional(t.number),
	NextSelectionUp = t.optional(t.table),
	NextSelectionDown = t.optional(t.table),
	baseRef = t.optional(t.table),
	listFrameRef = t.optional(t.table),
	itemDetailsPeekViewRefs = t.table,
	sendShopForMoreAnalytics = t.callback,
	impressionsTag = 0,
	enableUnifiedImpressions = 0,
	personalizedRecommendationsSurface = 0,
	marketplaceSearchKeyword = 0,
	onMarketplaceSearchNavigated = 0,
	screenSize = 0,
	itemType = 0,
	dataStatus = 0,
	items = 0,
	setCatalogIndicies = 0,
	getRecommendedItems = 0,
	navigateWithLock = 0,
	getMarketplaceSearchItems = 0,
	navigateToMarketplaceSearch = 0,
	navigation = 0,
	avatarRoute = 0,
	catalogAnalytics = 0,
	networking = 0,
	doesMatchingCatalogCategoryExist = 0,
	onShopForMore = 0
}
local v9 = if fFlagAXRecommendedItemsImpressionExposureLogging then t.optional(t.string) else nil
v8.impressionsTag = v9
local v10 = if fFlagAXEditorRecommendedItemsUnifiedImpressions then t.optional(t.boolean) else nil
v8.enableUnifiedImpressions = v10

local v11 = if fFlagAXPersonalizedRecommendationsMenu then t.optional(t.string) else nil
v8.personalizedRecommendationsSurface = v11

local v12 = if fFlagAXEnableInventorySearch then t.optional(t.string) else nil
v8.marketplaceSearchKeyword = v12
local v13 = if fFlagAXEnableInventorySearch then t.optional(t.callback) else nil
v8.onMarketplaceSearchNavigated = v13

v8.screenSize = t.Vector2
v8.itemType = t.string
v8.dataStatus = t.string
v8.items = t.table

v8.setCatalogIndicies = t.callback
v8.getRecommendedItems = t.callback
v8.navigateWithLock = t.callback
local v14 = if fFlagAXEnableInventorySearch then t.callback else nil
v8.getMarketplaceSearchItems = v14
local v15 = if fFlagAXEnableInventorySearch then t.callback else nil
v8.navigateToMarketplaceSearch = v15

v8.navigation = t.table

v8.avatarRoute = avatarRoute.Interface

v8.catalogAnalytics = t.table
v8.networking = t.callback

local v16 = if fFlagAXCatalogCategoriesSDUI or fFlagAXMigrateAllTabToSduiDev then t.optional(t.boolean) else nil
v8.doesMatchingCatalogCategoryExist = v16

local v17 = if fFlagAXCatalogCategoriesSDUI or fFlagAXMigrateAllTabToSduiDev then t.optional(t.callback) else nil
v8.onShopForMore = v17
extended.validateProps = strictInterface(v8)

function extended:init()
	self.loadableGridViewRef = Roact.createRef()
	self.shopMoreRef = Roact.createRef()

	function self.onActivated()
		if fFlagAXEnableInventorySearch and self.props.marketplaceSearchKeyword then
			self.props.navigateToMarketplaceSearch(
				self.props.navigation,
				self.props.categoryInfo,
				self.props.marketplaceSearchKeyword
			)

			self.props.sendShopForMoreAnalytics()

			if self.props.onMarketplaceSearchNavigated then
				self.props.onMarketplaceSearchNavigated()
			end
		else
			if fFlagAXMigrateAllTabToSduiDev then
				self.props.onShopForMore()
				return
			end

			local catalogAnalytics = self.props.catalogAnalytics
			local categoryInfo = self.props.categoryInfo

			self.props.setCatalogIndicies(categoryInfo, catalogAnalytics)

			local function fn()
				self.props.navigation.navigate(avatarScreen.Catalog)
				self.props.sendShopForMoreAnalytics()
			end
			self.props.navigateWithLock(fn)
		end
	end

	function self.getRecommendedItems()
		if
			fFlagAXAvatarTabWidgetRecommendation
			and self.props.categoryInfo.RecommendationsType == recommendationsType.Widget
			or (module19() and not self.props.categoryInfo.RecommendationsType or self.props.categoryInfo.RecommendationsType == recommendationsType.None)
		then
			return
		end

		local networking = self.props.networking

		local recommendedAssetTypeIdStringFromCategoryInfo = module2.getRecommendedAssetTypeIdStringFromCategoryInfo(self.props.categoryInfo)

		if fFlagAXEnableInventorySearch and self.props.marketplaceSearchKeyword then
			self.props.getMarketplaceSearchItems(
				networking,
				recommendedAssetTypeIdStringFromCategoryInfo,
				self.props.categoryInfo.RecommendationsType,
				self.props.marketplaceSearchKeyword
			)
		else
			self.props.getRecommendedItems(
				networking,
				recommendedAssetTypeIdStringFromCategoryInfo,
				self.props.categoryInfo.RecommendationsType,
				true
			)
		end
	end
end

function extended:maybeFetchRecommendedItems()
	if self.props.dataStatus ~= module10.Fetching then
		self.getRecommendedItems()
	end
end

function extended:didMount()
	self:maybeFetchRecommendedItems()

	if defineFastFlag then
		module15.logExperimentExposure(module16)
	end

	if
		defineFastFlag3
		and self.props.categoryInfo.RecommendationsType ~= recommendationsType.All
		and self.props.categoryInfo.RecommendationsType ~= recommendationsType.None
		and (not fFlagAXAvatarTabWidgetRecommendation or self.props.categoryInfo.RecommendationsType ~= recommendationsType.Widget)
		and not (fFlagAXEnableInventorySearch and self.props.marketplaceSearchKeyword)
	then
		module15.logLayerExposure(fStringAXRecommendedItemsExposureLayer)
	end
end

function extended:didUpdate(p2)
	if
		self.props.avatarRoute.current.name == avatarScreen.AvatarEditor
		and module2.getRecommendedKey(p2.categoryInfo) ~= module2.getRecommendedKey(self.props.categoryInfo)
	then
		self:maybeFetchRecommendedItems()
	elseif
		fFlagAXEnableInventorySearch
		and p2.marketplaceSearchKeyword ~= self.props.marketplaceSearchKeyword
	then
		self:maybeFetchRecommendedItems()
	end
end

function extended:renderWithProviders(props2, p2)
	local items = self.props.items
	local itemType = self.props.itemType
	local key = self.props.avatarRoute.current.key
	local v18 = #items == 0
	local v19

	if fFlagAXAvatarTabWidgetRecommendation then
		v19 = self.props.categoryInfo.RecommendationsType == recommendationsType.Widget
	end

	local layoutOrder = self.props.LayoutOrder
	local screenSize = self.props.screenSize
	local font = props2.Font
	local theme = props2.Theme

	local font2 = font.HeadingSmall.Font
	local v20 = font.BaseSize * font.HeadingSmall.RelativeSize
	local v21

	if fFlagAXAvatarTabLooksYouMayAlsoLike then
		v21 = self.props.categoryInfo.RecommendationsType == recommendationsType.AvatarLooks
	end

	local v22 = if v21 then module13.ItemTileType.LookItemTile else module13.ItemTileType.AvatarEditorTile
	local v23

	if fFlagAXAvatarTabLooksYouMayAlsoLike then
		v23 = module2.GridItemHeightGetterWithOptions({
			itemTileType = v22,
			fontHeight = v20 + props2.Tokens.Size.Size_300,
			itemPriceEnabled = v21
		})
	else
		v23 = module2.GridItemHeightGetter(v22, v20 + props2.Tokens.Size.Size_300)
	end

	local element = Roact.createElement(button, {
		buttonType = buttonType.Secondary,
		layoutOrder = 3,
		size = UDim2.new(1, 0, 0, 48),
		text = p2.shopForMore,
		onActivated = self.onActivated,
		[Roact.Ref] = self.shopMoreRef
	})
	local doesMatchingCatalogCategoryExist

	if fFlagAXCatalogCategoriesSDUI or fFlagAXMigrateAllTabToSduiDev then
		doesMatchingCatalogCategoryExist = self.props.doesMatchingCatalogCategoryExist
	end

	local impressionsTag

	if fFlagAXRecommendedItemsImpressionExposureLogging then
		impressionsTag = self.props.impressionsTag
	else
		impressionsTag = nil
	end

	local enableUnifiedImpressions

	if fFlagAXEditorRecommendedItemsUnifiedImpressions then
		enableUnifiedImpressions = self.props.enableUnifiedImpressions
	else
		enableUnifiedImpressions = nil
	end

	local name

	if
		fFlagAXRecommendedItemsImpressionExposureLogging
		or fFlagAXEditorRecommendedItemsUnifiedImpressions and enableUnifiedImpressions
	then
		name = self.props.categoryInfo.Name
	else
		name = nil
	end

	local fn

	if module17() then
		fn = function(p3, p4, p5)
			local createElement2 = Roact.createElement
			local v26 = {
				itemId = p3.itemId,
				index = p4,
				itemType = p3.itemType,
				getRecommendedItems = self.getRecommendedItems,
				itemDetailsPeekViewRefs = self.props.itemDetailsPeekViewRefs,
				resultsListRef = self.props.listFrameRef,
				impressionsTag = if fFlagAXRecommendedItemsImpressionExposureLogging then impressionsTag else nil,
				impressionsCategory = 0,
				enableUnifiedImpressions = 0,
				gridInformation = 0
			}
			local v28 = if fFlagAXRecommendedItemsImpressionExposureLogging or fFlagAXEditorRecommendedItemsUnifiedImpressions then name else nil
			v26.impressionsCategory = v28

			v26.enableUnifiedImpressions = if fFlagAXEditorRecommendedItemsUnifiedImpressions then enableUnifiedImpressions else nil

			v26.gridInformation = p5 and {
				gridPositionRow = p5.row,
				gridPositionColumn = p5.column
			} or nil
			return createElement2(module12, v26)
		end
	else
		fn = function(p3, p4, p5)
			local createElement2 = Roact.createElement
			local v26 = {
				itemId = p3,
				index = p4,
				itemType = itemType,
				getRecommendedItems = self.getRecommendedItems,
				itemDetailsPeekViewRefs = self.props.itemDetailsPeekViewRefs,
				resultsListRef = self.props.listFrameRef,
				impressionsTag = if fFlagAXRecommendedItemsImpressionExposureLogging then impressionsTag else nil,
				impressionsCategory = 0,
				enableUnifiedImpressions = 0,
				gridInformation = 0
			}
			local v28 = if fFlagAXRecommendedItemsImpressionExposureLogging or fFlagAXEditorRecommendedItemsUnifiedImpressions then name else nil
			v26.impressionsCategory = v28

			v26.enableUnifiedImpressions = if fFlagAXEditorRecommendedItemsUnifiedImpressions then enableUnifiedImpressions else nil

			v26.gridInformation = p5 and {
				gridPositionRow = p5.row,
				gridPositionColumn = p5.column
			} or nil
			return createElement2(module12, v26)
		end
	end

	local numRecommendedItems = module13.NumRecommendedItems

	local createElement2 = Roact.createElement
	local baseRefsByRef = {
		width = UDim.new(1, 0),
		contentPadding = UDim.new(0, 10),
		margin = roactFitComponents.Rect.quad(24, 0, 15, 0),
		FillDirection = Enum.FillDirection.Vertical,
		HorizontalAlignment = Enum.HorizontalAlignment.Left,
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 0),
		BackgroundTransparency = theme.BackgroundUIContrast.Transparency,
		BackgroundColor3 = theme.BackgroundUIContrast.Color,
		BorderSizePixel = 0,
		LayoutOrder = layoutOrder,
		[Roact.Ref] = self.props.baseRef
	}
	local v27

	if not (defineFastFlag2 and v18) then
		if fFlagAXPersonalizedRecommendationsMenu and self.props.personalizedRecommendationsSurface then
			v27 = Roact.createElement(module4.PersonalizedRecommendationsHeader, {
				title = p2.youMayAlsoLike,
				surface = self.props.personalizedRecommendationsSurface,
				LayoutOrder = 1
			})
		else
			v27 = Roact.createElement("TextLabel", {
				Size = UDim2.new(1, 0, 0, 24),
				BackgroundTransparency = 1,
				Font = font2,
				TextColor3 = theme.TextEmphasis.Color,
				Text = p2.youMayAlsoLike,
				TextSize = v20,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Center,
				LayoutOrder = 1
			})
		end
	end

	local v28

	if fFlagAXAvatarTabWidgetRecommendation and v19 then
		v28 = Roact.createElement(module5, {}, {
			WidgetPanel = Roact.createElement(widgetPanelContainer, {
				LayoutOrder = 2,
				context = self.props.categoryInfo.RecommendationWidgetContext,
				itemDetailsPeekViewRefs = self.props.itemDetailsPeekViewRefs
			})
		})
	elseif not (defineFastFlag2 and v18) then
		v28 = Roact.createElement(DefaultMetricsGridView, {
			LayoutOrder = 2,
			items = items,
			totalNumItems = numRecommendedItems,
			getItemHeight = v23,
			windowHeight = screenSize.Y,
			renderItem = fn,
			[Roact.Ref] = self.loadableGridViewRef,
			NextSelectionUp = self.props.NextSelectionUp,
			NextSelectionDown = self.shopMoreRef,
			NextSelectionRight = key and self.props.itemDetailsPeekViewRefs[key]
		})
	end

	if
		not (fFlagAXEnableInventorySearch and self.props.marketplaceSearchKeyword)
		and (fFlagAXCatalogCategoriesSDUI or fFlagAXMigrateAllTabToSduiDev)
		and not doesMatchingCatalogCategoryExist
	then
		element = nil
	end

	return createElement2(fitFrameVertical, baseRefsByRef, {
		YouMayAlsoLikeTextLabel = v27,
		GridView = v28,
		ShopForMoreButton = element
	})
end

function extended:renderCarouselWithProviders(p2, p3)
	local items = self.props.items
	local itemType = self.props.itemType
	local v18 = #items == 0
	local impressionsTag

	if fFlagAXRecommendedItemsImpressionExposureLogging then
		impressionsTag = self.props.impressionsTag
	else
		impressionsTag = nil
	end

	local enableUnifiedImpressions

	if fFlagAXEditorRecommendedItemsUnifiedImpressions then
		enableUnifiedImpressions = self.props.enableUnifiedImpressions
	else
		enableUnifiedImpressions = nil
	end

	local name

	if fFlagAXEditorRecommendedItemsUnifiedImpressions and enableUnifiedImpressions then
		name = self.props.categoryInfo.Name
	else
		name = nil
	end

	local fn

	if module17() then
		fn = function(p4, p5)
			return Roact.createElement(module12, {
				itemId = p4.itemId,
				index = p5,
				itemType = p4.itemType,
				getRecommendedItems = self.getRecommendedItems,
				itemDetailsPeekViewRefs = self.props.itemDetailsPeekViewRefs,
				resultsListRef = self.props.listFrameRef,
				impressionsTag = if fFlagAXRecommendedItemsImpressionExposureLogging then impressionsTag else nil,
				impressionsCategory = if fFlagAXEditorRecommendedItemsUnifiedImpressions then name else nil,
				enableUnifiedImpressions = if fFlagAXEditorRecommendedItemsUnifiedImpressions then enableUnifiedImpressions else nil
			})
		end
	else
		fn = function(p4, p5)
			return Roact.createElement(module12, {
				itemId = p4,
				index = p5,
				itemType = itemType,
				getRecommendedItems = self.getRecommendedItems,
				itemDetailsPeekViewRefs = self.props.itemDetailsPeekViewRefs,
				resultsListRef = self.props.listFrameRef,
				impressionsTag = if fFlagAXRecommendedItemsImpressionExposureLogging then impressionsTag else nil,
				impressionsCategory = if fFlagAXEditorRecommendedItemsUnifiedImpressions then name else nil,
				enableUnifiedImpressions = if fFlagAXEditorRecommendedItemsUnifiedImpressions then enableUnifiedImpressions else nil
			})
		end
	end

	local children = {
		Layout = Roact.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, v7.CAROUSEL_ITEM_PADDING),
			SortOrder = Enum.SortOrder.LayoutOrder,
			VerticalAlignment = Enum.VerticalAlignment.Center
		})
	}

	for i = 1, #items do
		local item = items[i]
		table.insert(
			children,
			Roact.createElement(
				"Frame",
				{
					LayoutOrder = i,
					Size = UDim2.new(0, v7.TILE_WIDTH, 0, v7.TILE_HEIGHT),
					BackgroundTransparency = 1
				},
				fn(item, i)
			)
		)
	end

	local v19

	if not (defineFastFlag2 and v18) then
		if fFlagAXPersonalizedRecommendationsMenu and self.props.personalizedRecommendationsSurface then
			v19 = Roact.createElement(module4.PersonalizedRecommendationsHeader, {
				title = p3.youMayAlsoLike,
				surface = self.props.personalizedRecommendationsSurface,
				LayoutOrder = 1
			})
		else
			v19 = Roact.createElement(widgetHeader, {
				LayoutOrder = 1,
				titleText = p3.youMayAlsoLike
			})
		end
	end

	local children2 = {
		Layout = Roact.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder,
			VerticalAlignment = Enum.VerticalAlignment.Top
		})
	}

	if not (defineFastFlag2 and v18) then
		children2.carousel = Roact.createElement(scrollingAppCarousel, {
			items = children,
			index = 1,
			styleProps = v7.CAROUSEL_POSITION,
			itemCount = #children,
			itemWidth = v7.TILE_WIDTH,
			itemPadding = v7.CAROUSEL_ITEM_PADDING,
			carouselMargin = 0,
			carouselHeight = v7.CAROUSEL_HEIGHT,
			canvasWidth = (v7.TILE_WIDTH + v7.CAROUSEL_ITEM_PADDING) * #children - v7.CAROUSEL_ITEM_PADDING,
			onChangeCanvasPosition = function() end
		})
	end

	children2.shopMore = Roact.createElement(button, {
		layoutOrder = 3,
		buttonType = buttonType.Secondary,
		size = UDim2.new(1, 0, 0, 48),
		text = p3.shopForMore,
		onActivated = self.onActivated,
		[Roact.Ref] = self.shopMoreRef,
		NextSelectionUp = v18 and self.props.NextSelectionUp or self.loadableGridViewRef
	})

	return Roact.createElement(widgetLayout, {
		LayoutOrder = self.props.LayoutOrder,
		padding = {
			left = UDim.new(0, v7.WIDGET_LAYOUT_PADDING),
			right = UDim.new(0, v7.WIDGET_LAYOUT_PADDING)
		},
		headerSlot = v19,
		contentSlot = children2
	})
end

function extended:render()
	if fFlagAXEnableInventorySearch and self.props.marketplaceSearchKeyword and #self.props.items == 0 then
		return nil
	end

	local v18

	if module16.isEnabled() then
		v18 = module15.readTestVariable(module16.EnableAvatarEditorRecommendationCarousel)
	else
		v18 = nil
	end

	return withStyle(function(p2)
		return withLocalization({
			shopForMore = "Feature.Avatar.Action.ShopForMore",
			youMayAlsoLike = fFlagAXEnableInventorySearch and self.props.marketplaceSearchKeyword and "Feature.Avatar.Label.FromMarketplace" or "Feature.Catalog.Label.Recommendations"
		})(function(p3)
			if v18 then
				return self:renderCarouselWithProviders(p2, p3)
			end

			return self:renderWithProviders(p2, p3)
		end)
	end)
end

local function mapStateToProps(p2, p3)
	local recommendedKey = module2.getRecommendedKey(p3.categoryInfo)
	local v18

	if fFlagAXAvatarTabLooksYouMayAlsoLike and recommendedKey == recommendationsType.AvatarLooks then
		v18 = module13.ItemType.Look
	elseif
		recommendedKey == recommendationsType.BodyParts
		or recommendedKey == recommendationsType.AvatarAnimations
		or recommendedKey == recommendationsType.Shoes
		or recommendedKey == recommendationsType.DynamicHeads
	then
		v18 = module13.ItemType.Bundle
	else
		v18 = module13.ItemType.Asset
	end

	if fFlagAXEnableInventorySearch and p3.marketplaceSearchKeyword then
		recommendedKey = module2.getMarketplaceSearchRecommendedKey(
			recommendedKey,
			p3.marketplaceSearchKeyword
		)
	end

	if module17() then
		recommendedKey = reducerUtils.generateRecommendedItemsKey(
			recommendedKey,
			p3.categoryInfo.RecommendationsType
		)
	end

	local v19 = p2.AvatarExperience.AvatarEditor.RecommendedItems[recommendedKey] or {}

	return {
		dataStatus = performFetch.GetStatus(p2, module13.RecommendedItemsKey .. tostring(recommendedKey)),
		screenSize = p2.ScreenSize,
		itemType = v18,
		items = v19
	}
end

local function mapDispatchToProps(callback)
	return {
		getRecommendedItems = function(p2, p3, p4)
			callback(module9(p2, p3, p4))
		end,
		getMarketplaceSearchItems = fFlagAXEnableInventorySearch and function(p2, p3, p4, p5)
			callback(module9(p2, p3, p4, p5))
		end or nil,
		navigateToMarketplaceSearch = fFlagAXEnableInventorySearch and function(p2, p3, p4)
			local v18 = nil
			local v19 = nil

			if fFlagAXCatalogCategoriesSDUI or fFlagAXMigrateAllTabToSduiDev then
				local matchingCatalogPageIds = p3.MatchingCatalogPageIds
				v18 = matchingCatalogPageIds and matchingCatalogPageIds.CategoryId
				v19 = matchingCatalogPageIds and matchingCatalogPageIds.SubcategoryId
			elseif p3.MatchingCatalogPage then
				local subcategoryKey = p3.MatchingCatalogPage.SubcategoryKey
				v18 = p3.MatchingCatalogPage.CategoryKey:rawValue()

				if subcategoryKey then
					v19 = subcategoryKey:rawValue()
				end
			end

			local getCatalogSearchSelectionStore = module20.getCatalogSearchSelectionStore
			local v21 = v18 or module13.DefaultCatalogCategoryId

			if not v18 then
				v19 = nil
			end

			v6(getCatalogSearchSelectionStore, v21, v19, {
				source = "EditorShopForMore"
			})

			callback(v5(p2, { searchKeyword = p4 }))
		end or nil,
		setCatalogIndicies = function(data, p2)
			if fFlagAXCatalogCategoriesSDUI or fFlagAXMigrateAllTabToSduiDev then
				local categoryId = data.MatchingCatalogPageIds.CategoryId
				local subcategoryId = data.MatchingCatalogPageIds.SubcategoryId

				if fFlagAXLogNilCategoryAndSubcategorySelection then
					module21("Navigating to missing catalog category for", data.Name)
				end

				callback(module14(categoryId, subcategoryId, p2))
			else
				local categoryKey = data.MatchingCatalogPage.CategoryKey
				local subcategoryKey = data.MatchingCatalogPage.SubcategoryKey
				local rawValue = categoryKey:rawValue()
				local v18 = if subcategoryKey then subcategoryKey:rawValue() else nil

				if fFlagAXLogNilCategoryAndSubcategorySelection then
					module21("Navigating to missing catalog category for", data.Name)
				end

				callback(module14(rawValue, v18, p2))
			end
		end,
		navigateWithLock = function(p2)
			callback(navigateWithLock(p2))
		end
	}
end

local v18 = module8((withNavigation((roactServices.connect({
	catalogAnalytics = module7,
	networking = module
})(extended)))))

if fFlagAXCatalogCategoriesSDUI or fFlagAXMigrateAllTabToSduiDev then
	local v19 = RoactRodux.connect(mapStateToProps, mapDispatchToProps)(v18)

	local function RecommendedItemsWrapper(p2)
		local catalogCategoriesStore = module20.getCatalogCategoriesStore()

		local matchingCatalogPageIds = p2.categoryInfo and p2.categoryInfo.MatchingCatalogPageIds
		local categoryId = matchingCatalogPageIds and matchingCatalogPageIds.CategoryId
		local subcategoryId = matchingCatalogPageIds and matchingCatalogPageIds.SubcategoryId

		local useDoesCatalogCategoryExist = module20.useDoesCatalogCategoryExist
		assert(
			useDoesCatalogCategoryExist,
			"useDoesCatalogCategoryExist should be defined when FFlagAXCatalogCategoriesSDUI or FFlagAXMigrateAllTabToSduiDev is enabled"
		)

		local v20 = useDoesCatalogCategoryExist(catalogCategoriesStore, categoryId, subcategoryId)
		local v21

		if fFlagAXMigrateAllTabToSduiDev then
			local v22 = module22(module7)
			local v23 = useNavigateToCatalogCategory()
			local sendShopForMoreAnalytics = p2.sendShopForMoreAnalytics
			v21 = React.useCallback(function()
				v23(matchingCatalogPageIds, {
					analytics = v22,
					onAfterNavigate = sendShopForMoreAnalytics
				})
			end, { v23, matchingCatalogPageIds, v22, sendShopForMoreAnalytics })
		end

		local clone = table.clone(p2)
		clone.doesMatchingCatalogCategoryExist = v20
		clone.onShopForMore = v21

		return React.createElement(v19, clone)
	end

	return RecommendedItemsWrapper
end

return RoactRodux.connect(mapStateToProps, mapDispatchToProps)(v18)
