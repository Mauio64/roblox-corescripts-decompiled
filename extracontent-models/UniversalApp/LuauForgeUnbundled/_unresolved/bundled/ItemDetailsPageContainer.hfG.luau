local CorePackages = game:GetService("CorePackages")

local tutils = require(CorePackages.Packages.tutils)
local Roact = require(CorePackages.Packages.Roact)
local React = require(CorePackages.Packages.React)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Foundation = require(CorePackages.Packages.Foundation)
local skeleton = Foundation.Skeleton
local normalizeFontFace = Foundation.Utility.normalizeFontFace

local Cryo = require(CorePackages.Packages.Cryo)
local roactAppPolicy = require("@game/CorePackages/Workspace/Packages/UniversalAppPolicy").RoactAppPolicy
local useSelector = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useSelector
local useDispatch = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useDispatch
local module = require("@luauforge/bundled/eAF")
local getSafeAreaSize = require("@luauforge/bundled/fQV").getSafeAreaSize
local module2 = require("@luauforge/bundled/gOB")
local module3 = require("@luauforge/bundled/eyY")
local roactAnalytics = require("@game/CorePackages/Workspace/Packages/RoactServiceTags").RoactAnalytics

local memoize = require("@game/CorePackages/Workspace/Packages/AppCommonLib").memoize
local performFetch = require("@game/CorePackages/Workspace/Packages/Http").PerformFetch
local t = require(CorePackages.Packages.t)

local module4 = require("@luauforge/bundled/dJI")

local peekViewState = require("@luauforge/bundled/dMC").PeekViewState
local withStyle = UIBlox.Style.withStyle

local module5 = require("@luauforge/bundled/eAm")
require(CorePackages.Packages.ReactFocusNavigation)
local focusNavigationEventNameEnum = module5.FocusNavigationEventNameEnum

local module6 = require("@luauforge/bundled/dPe")
local formFactor = require("@luauforge/bundled/dQF").Enums.FormFactor
local withSelectionCursorProvider = UIBlox.App.SelectionImage.withSelectionCursorProvider
local isVRAppBuild = require("@game/CorePackages/Workspace/Packages/AppCommonLib").IsVRAppBuild
local useNavigation = require("@game/CorePackages/Workspace/Packages/Navigation").useNavigation
local module7 = require("@luauforge/bundled/epp")
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState

local module8 = require("@luauforge/bundled/hfH")
require("@luauforge/bundled/eaM")
local module9 = require("@luauforge/bundled/haG")
local module10 = require("@luauforge/bundled/ehk")
local fFlagEnableSplitPane = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagEnableSplitPane
local v5 = if fFlagEnableSplitPane then require("@luauforge/bundled/fRe") else nil
local module11 = require("@luauforge/bundled/fQU")
local module12 = require("@luauforge/bundled/hfI")

local module13 = require("@luauforge/bundled/hhm")
local module14 = require("@luauforge/bundled/hhq")
local module15 = require("@luauforge/bundled/hhr")
local module16 = require("@luauforge/bundled/hht")
local module17 = require("@luauforge/bundled/eoY")
local AvatarExperienceCatalog = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCatalog")
local setSelectedTimedOption = AvatarExperienceCatalog.State.Actions.SetSelectedTimedOption

local useShouldFetchCartPricingForPurchasePrompt = AvatarExperienceCatalog.Hooks.useShouldFetchCartPricingForPurchasePrompt
local AvatarExperienceNavigation = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation")
local useAvatarRoute = AvatarExperienceNavigation.AvatarRoute.Hooks.useAvatarRoute
local avatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local avatarRoute = AvatarExperienceNavigation.AvatarRoute.AvatarRoute
local module20 = require("@luauforge/bundled/haD")
local module21 = require("@luauforge/bundled/hca")
local module22 = require("@luauforge/bundled/haO")
local module23 = require("@luauforge/bundled/hhu")
local module24 = require("@luauforge/bundled/fRu")
local module25 = require("@luauforge/bundled/fSo")
local module26 = require("@luauforge/bundled/fRv")
local itemData = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon").State.Selectors.ItemData
local module27 = require("@luauforge/bundled/ein")
local module28 = require("@luauforge/bundled/eaN")
local setItemDetailsPeekViewState = module28.Actions.SetItemDetailsPeekViewState
local setItemTryOnPeekViewState = module28.Actions.SetItemTryOnPeekViewState
local module29 = require("@luauforge/bundled/hhv")
local module30 = require("@luauforge/bundled/hhw")
local module31 = require("@luauforge/bundled/hhy")
local module32 = require("@luauforge/bundled/hhz")
local module33 = require("@luauforge/bundled/fRk")
local module34 = require("@luauforge/bundled/hhA")
local module35 = require("@luauforge/bundled/hhD")
local useTableWrappedCallbackRef = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.useTableWrappedCallbackRef

local getTryOnItemReducerKey = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon").Utils.getTryOnItemReducerKey

local module36 = require("@luauforge/bundled/hhE")
local module37 = require("@luauforge/bundled/hhF")
local module38 = require("@luauforge/bundled/hhH")
local module39 = require("@luauforge/bundled/hhG")

local module40 = require("@luauforge/bundled/fRU")
local module41 = require("@luauforge/bundled/enb")
local module42 = require("@luauforge/bundled/hhI")
local module43 = require("@luauforge/bundled/ehr")
local module44 = require("@luauforge/bundled/hhS")
local module45 = require("@luauforge/bundled/fQT")
local module46 = require("@luauforge/bundled/hgk")
local module47 = require("@luauforge/bundled/hgj")
local module48 = require("@luauforge/bundled/hhT")

local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local module51 = require("@luauforge/bundled/hhU")
local module52 = require("@luauforge/bundled/enf")

local module53 = require("@luauforge/bundled/hhX")

local module54 = require("@luauforge/bundled/hgC")
local module55 = require("@luauforge/bundled/ehm")
local fFlagAXEnableHomeTryOnComplexView = SharedFlags.FFlagAXEnableHomeTryOnComplexView
local defineFastFlag = game:DefineFastFlag("AXExternalItemDetailsOverlay", false)

local defineFastFlag2 = game:DefineFastFlag("AXItemDetailsShouldNotHaveQuickMenuButton", false)
local defineFastFlag3 = game:DefineFastFlag("AXItemDetailsSduiScrollSuppression", false)
local fFlagAXDurablesForMIS = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXDurablesForMIS

local fFlagAXDurablesSupportWithPostPurchaseFix = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXDurablesSupportWithPostPurchaseFix

local fFlagAXFixHomeAvatarsUnifiedPurchase = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagAXFixHomeAvatarsUnifiedPurchase
local fFlagAXDurables2Option = AvatarExperienceFlags.FFlagAXDurables2Option
local fFlagAXBackgroundsEquipTryOnCounters = AvatarExperienceFlags.FFlagAXBackgroundsEquipTryOnCounters
local fFlagAXItemDetailsSdui = AvatarExperienceFlags.FFlagAXItemDetailsSdui
local fFlagAXItemDetailsSduiActions = AvatarExperienceFlags.FFlagAXItemDetailsSduiActions
local fFlagAXItemDetailsSduiFillView = AvatarExperienceFlags.FFlagAXItemDetailsSduiFillView
local fFlagAXItemDetailsSduiBodyActions = AvatarExperienceFlags.FFlagAXItemDetailsSduiBodyActions
local fFlagAXItemDetailsSduiDockedTitleCoversFade = AvatarExperienceFlags.FFlagAXItemDetailsSduiDockedTitleCoversFade
local fFlagAXItemDetailsSduiImpressionsAndExposure = AvatarExperienceFlags.FFlagAXItemDetailsSduiImpressionsAndExposure
local fFlagAXItemDetailsSduiTryOnSimpleView = AvatarExperienceFlags.FFlagAXItemDetailsSduiTryOnSimpleView
local fFlagAXItemDetailsDescriptionLinks = AvatarExperienceFlags.FFlagAXItemDetailsDescriptionLinks
local module56 = require("@luauforge/bundled/hfJ")
local itemDetailsSduiEntryPoint = module56.ItemDetailsSduiEntryPoint

local module57 = require("@luauforge/bundled/hhY")

local module58 = require("@luauforge/bundled/hih")
local getItemDetailsEntryContext = module56.getItemDetailsEntryContext
local fFlagEnableMarketplacePurchaseDeepLinkAttribution = SharedFlags.FFlagEnableMarketplacePurchaseDeepLinkAttribution
local fFlagAppIaHomeShowCampaignTab = SharedFlags.FFlagAppIaHomeShowCampaignTab
local fFlagAppIaHomeCampaignSubTab = SharedFlags.FFlagAppIaHomeCampaignSubTab
local campaignEligibility = require("@luauforge/bundled/fYT").CampaignEligibility

local robloxSubscriptionSignals = require("@luauforge/bundled/fWC").RobloxSubscriptionSignals

local reportBackgroundUserActionCounter = require("@game/CorePackages/Workspace/Packages/AvatarExperienceAnalytics").reportBackgroundUserActionCounter

local v6 = {
	toastMessage = "Feature.Avatar.Message.InvalidItem",
	isLocalized = false,
	toastType = module4.InformationMessage
}

local function fn(p2)
	return p2.AvatarExperience.Common.ItemDetailsExpanded
end

local function fn2(p2): boolean
	return p2.FormFactor == formFactor.WIDE
end

local extended = Roact.PureComponent:extend("ItemDetails")

local strictInterface = t.strictInterface
local v7 = {}
v7.itemId = t.string
v7.itemType = t.string
v7.itemSubType = t.optional(t.string)
v7.isFirstItemDetails = t.optional(t.boolean)
v7.fromContentFeed = t.optional(t.boolean)
v7.fromProfile = t.optional(t.boolean)
local v8 = if fFlagAXItemDetailsSduiBodyActions then t.optional(t.boolean) else nil
v7.isInAvatarExperience = v8
v7.showDropDownTopBar = t.optional(t.boolean)
v7.showRobuxBalance = t.optional(t.boolean)
v7.simpleView = t.optional(t.boolean)
v7.hideTab = t.optional(t.boolean)
v7.shouldNavigateDown = t.optional(t.boolean)
v7.fromSurface = t.optional(t.number)
local v9 = if fFlagAppIaHomeCampaignSubTab then t.optional(t.string) else nil
v7.fromCategory = v9
local v10 = if fFlagAXFixHomeAvatarsUnifiedPurchase then t.optional(t.table) else nil
v7.avatarUnifiedAttribution = v10
v7.itemSubTypeName = t.optional(t.string)
v7.mountAsFullView = t.optional(t.boolean)
v7.assetType = t.optional(t.string)
v7.mountAnimation = t.optional(t.boolean)

local v11 = if fFlagEnableMarketplacePurchaseDeepLinkAttribution then t.optional(t.string) else nil
v7.deepLinkId = v11
v7.itemDetailsPeekViewRefs = t.optional(t.table)
v7.resultsListRef = t.optional(t.table)
v7.detail = t.optional(t.string)
v7.prevNavPage = t.optional(t.string)
v7.prevNavHistory = t.optional(t.table)
v7.showFullWithNoPeekView = t.optional(t.boolean)
v7.widgetInfo = t.optional(t.table)
v7.onItemDetailsClosed = t.optional(t.callback)
v7.itemDetailsExpanded = t.boolean
v7.actionBarContainerRef = t.table
v7.contentFrameRef = t.table
local v12 = if fFlagAXItemDetailsSduiBodyActions then t.table else nil
v7.sduiAttributionPlayRef = v12

v7.navigation = t.table
v7.avatarRoute = avatarRoute.Interface

v7.isSceneFullView = t.boolean
v7.itemData = t.optional(module21)
local v13 = if fFlagAXItemDetailsSdui then t.string else nil
v7.fetchingState = v13
v7.peekViewShowing = t.boolean
v7.topBarHeight = t.number
v7.playerMembership = t.optional(t.enum(Enum.MembershipType))
v7.lastInputGroup = t.string
v7.itemDetailsTryOnViewState = t.any
v7.itemDetailsViewState = t.any
v7.screenSize = t.Vector2
v7.globalGuiInset = t.table
v7.wideMode = t.boolean
local v14 = if fFlagAXDurablesForMIS then t.number else nil
v7.numberOfTryOnItems = v14
local v15 = if fFlagAXDurablesForMIS then t.boolean else nil
v7.isCurrentItemInTryOns = v15
local v16 = if fFlagAXDurablesForMIS then t.boolean else nil
v7.isAvatarEditorOpaqueRoute = v16

v7.closeAllPeekViews = t.callback
v7.closeFiltersAndItemDetails = t.callback
v7.closeFocusedScreen = t.callback
v7.setItemDetailsExpanded = t.callback
v7.setCurrentToastMessage = t.callback
v7.openItemPrompt = t.callback
v7.redeemQRCodeItemPrompt = t.callback
v7.setItemDetailsPeekViewState = t.callback
v7.setItemTryOnPeekViewState = t.callback
v7.isPortrait = t.optional(t.boolean)
local v17 = if fFlagAXDurablesForMIS then t.callback else nil
v7.setSelectedTimedOption = v17
local v18 = if fFlagAXDurablesForMIS then t.callback else nil
v7.toggleTryOnThunk = v18
local v19 = if fFlagAXDurablesForMIS or fFlagAXItemDetailsSduiBodyActions then t.callback else nil
v7.closeMatchingScreens = v19
local v20 = if fFlagAXItemDetailsSduiBodyActions then t.callback else nil
v7.toggleItemTryOn = v20
local v21 = if fFlagAXItemDetailsSdui then t.callback else nil
v7.fetchAssetOrBundleInfo = v21
local v22 = if fFlagAXItemDetailsSduiActions then t.callback else nil
v7.maybePromptForR15Upgrade = v22
local v23 = if fFlagAXItemDetailsSduiActions then t.callback else nil
v7.sendDetailedCatalogAnalytics = v23

v7.networking = t.callback
v7.analytics = t.table
local v24 = if fFlagAXItemDetailsSdui then t.table else nil
v7.appAnalytics = v24

v7.peekViewFullViewEnabled = t.boolean
v7.showPremiumContent = t.boolean

v7.overlayClosedCallback = t.callback
local v25 = if fFlagAXDurablesForMIS then t.table else nil
v7.localization = v25
v7.deviceSafePadding = t.table
local v26 = if fFlagAppIaHomeShowCampaignTab then t.optional(t.boolean) else nil
v7.shouldShowNewPlusBanner = v26
local v27 = if fFlagAppIaHomeShowCampaignTab then t.optional(t.table) else nil
v7.newPlusBannerLocalizations = v27
extended.validateProps = strictInterface(v7)

function extended:init()
	self.actionBarHeaderRef = Roact.createRef()
	self.backButtonRef = Roact.createRef()

	if fFlagAXItemDetailsSdui then
		self.sduiScrollingFrameRef = Roact.createRef()
	end

	local v28 = module54() and { scrollingEnabled = true } or nil

	if self.props.itemData and self.props.itemData.timedOptions then
		for k, timedOption in self.props.itemData.timedOptions do
			if timedOption.selected then
				local days = timedOption.days

				if days == 0 then
					days = nil
				end

				v28.selectedTimedOptionDays = days
				break
			end
		end
	end

	self.state = v28

	if self.props.showRobuxBalance then
		self.robuxBalanceRef = Roact.createRef()
	end

	self.timedOptionDeeplinkUpdated = false
	function self.onTimedOptionSelected(p2)
		local v29 = self.props.itemData.timedOptions[p2] and self.props.itemData.timedOptions[p2].days or 0

		if v29 == 0 then
			v29 = Roact.None
		end

		self:setState({ selectedTimedOptionDays = v29 })

		if fFlagAXDurablesForMIS then
			self.timedOptionDeeplinkUpdated = true
		end
	end

	if fFlagAppIaHomeShowCampaignTab then
		function self.onNewPlusBannerHeightChanged(p2)
			if (self.state == nil and 0 or self.state.newPlusBannerHeight or 0) ~= p2 then
				self:setState({ newPlusBannerHeight = p2 })
			end
		end
	end

	if fFlagAXDurablesForMIS then
		function self.updateTimedOptionSelection()
			local v29 = Cryo.List.findWhere(self.props.itemData.timedOptions, function(p2): boolean
				return p2.days == self.state.selectedTimedOptionDays
			end) or #self.props.itemData.timedOptions

			self.props.setSelectedTimedOption(self.props.itemId, self.props.itemType, v29)

			module17.closeFocusedScreen(self.props.navigation)
		end
	end

	function self.closeBriefView()
		local analytics = self.props.analytics

		local itemId = self.props.itemId
		local itemType = self.props.itemType

		analytics.closeItemDetailPage(itemId, itemType)

		self.props.closeFiltersAndItemDetails(self.props.navigation)
	end

	function self.onItemInvalid()
		if self.isMounted then
			self.closeBriefView()
			self.props.setCurrentToastMessage(v6)
		end
	end

	if fFlagAXItemDetailsSduiActions then
		self.sduiActionHandlers = module37({
			getAttributionPlay = fFlagAXItemDetailsSduiBodyActions and function()
				return self.props.sduiAttributionPlayRef.current
			end or nil,
			tryOn = fFlagAXItemDetailsSduiBodyActions and {
				toggleTryOn = function(p2, p3, p4)
					self.props.toggleItemTryOn(
						self.props.networking,
						self.props.analytics,
						p3,
						p4,
						p2,
						true,
						self.props.avatarRoute,
						self.props.navigation
					)
				end,
				getShownItemSubType = function()
					return module41.GetItemSubType(self.props.itemType, self.props.itemData)
				end,
				closeMatchingScreens = function(p2, p3)
					self.props.closeMatchingScreens(p2, p3)
				end
			} or nil,
			getNavigation = function()
				return self.props.navigation
			end,
			isInAvatarExperience = fFlagAXItemDetailsSduiBodyActions and function(): boolean
				return self.props.isInAvatarExperience ~= false
			end or nil,
			getScreenItem = function()
				local itemData2 = self.props.itemData
				local screenItem = {
					itemId = self.props.itemId,
					itemType = self.props.itemType,
					collectibleItemId = 0
				}
				local v29 = if itemData2 then itemData2.collectibleItemId else nil
				screenItem.collectibleItemId = v29
				return screenItem
			end,
			getScreenSize = function()
				return self.props.screenSize
			end,
			getResultsListRef = function()
				return self.props.resultsListRef
			end,
			maybePromptForR15Upgrade = function(p2, p3, p4, p5, p6, p7)
				return self.props.maybePromptForR15Upgrade(p2, p3, p4, p5, p6, p7)
			end,
			sendRecommendedItemClickAnalytics = function(p2, p3, p4, p5)
				self.props.sendDetailedCatalogAnalytics(
					module43.AnalyticsContext.ItemDetailsRecommendedItem,
					self.props.analytics.clickCatalogItem,
					p2,
					p3,
					p4,
					module10.NumRecommendedItems,
					p5
				)
			end
		})
	end

	if fFlagAXItemDetailsDescriptionLinks then
		self.openDescriptionLinkItem = module39({
			getNavigation = function()
				return self.props.navigation
			end,
			getResultsListRef = function()
				return self.props.resultsListRef
			end
		})
	end

	function self.renderContentCallback(p2, p3)
		return self:renderContent(p2, p3)
	end

	self.getRenderTopBarCallback = memoize(function(p2)
		return function()
			return self:renderTopBar(p2)
		end
	end)

	if fFlagAXItemDetailsSduiDockedTitleCoversFade and fFlagAXItemDetailsSdui then
		function self.onActionBarFadeShownChanged(p2)
			local v29 = not (self.state == nil) and self.state.actionBarFadeShown == true

			if p2 ~= v29 then
				self:setState({ actionBarFadeShown = p2 })
			end
		end
	end

	self.getRenderActionBarCallback = memoize(function(p2, p3, p4, p5, p6, p7)
		return function()
			return self:renderActionBar(p2, p3, p4, p5, p6)
		end
	end)

	function self.setPeekViewState(p2)
		if self:getIsTryOnPage() then
			self.props.setItemTryOnPeekViewState(p2)
		else
			self.props.setItemDetailsPeekViewState(p2)
		end
	end

	function self.closePeekView()
		self.setPeekViewState(peekViewState.Brief)
	end

	if fFlagAXDurablesForMIS then
		function self.getShouldShowSecondaryButton(): boolean
			if
				fFlagAXDurables2Option
				or fFlagAppIaHomeShowCampaignTab and self:getIsTryOnPage()
				or (self.props.fromProfile or self.props.isAvatarEditorOpaqueRoute)
			then
				return false
			end

			if
				self.props.itemData
				and self.props.itemData.timedOptions
				and self.props.numberOfTryOnItems > 1
			then
				return true
			end

			if self.props.isCurrentItemInTryOns then
				return false
			end

			return true
		end

		function self.onTryOnSecondaryButtonActivated()
			local itemSubType = module41.GetItemSubType(self.props.itemType, self.props.itemData)

			local v29 = self.props.itemData
				and self.props.itemData.timedOptions
				and (Cryo.List.findWhere(self.props.itemData.timedOptions, function(p2): boolean
					return p2.days == self.state.selectedTimedOptionDays
				end) or #self.props.itemData.timedOptions)
				or nil

			if fFlagAXBackgroundsEquipTryOnCounters then
				reportBackgroundUserActionCounter.reportIfAvatarBackgroundAsset(
					"TryOn",
					self.props.itemType,
					itemSubType
				)
			end

			self.props.toggleTryOnThunk(
				self.props.networking,
				self.props.analytics,
				self.props.itemType,
				itemSubType,
				self.props.itemId,
				true,
				self.props.avatarRoute,
				self.props.navigation,
				v29
			)

			self.props.closeMatchingScreens(self.props.navigation, {
				avatarScreen.Checkout,
				avatarScreen.ItemDetails
			})
		end
	end

	if module54() then
		function self.setItemDetailsScrollingEnabled(p2)
			self:setState({ scrollingEnabled = p2 })
		end
	end
end

function extended:getBriefViewHeight()
	local v28 = module43.ActionBar.ActionBarHeight + module43.ActionBar.ActionBarGradientHeight

	if fFlagAppIaHomeShowCampaignTab and self:getIsTryOnPage() and self.state ~= nil then
		v28 += self.state.newPlusBannerHeight or 0
	end

	return v28 + 20
end

function extended:renderTopBar(p2)
	local theme = p2.Theme
	local fromProfile = self.props.fromProfile
	local topBarHeight = self.props.topBarHeight

	local name = if self.props.itemData then self.props.itemData.name else nil

	local isTryOnPage = self:getIsTryOnPage()
	local v28

	if isTryOnPage then
		v28 = self.props.itemDetailsTryOnViewState
	else
		v28 = self.props.itemDetailsViewState
	end

	local v29 = fromProfile and 0
		or (self.props.showDropDownTopBar and (v28 == peekViewState.Full or fFlagAXEnableHomeTryOnComplexView and v28 == peekViewState.Extended) or not self.props.isPortrait)
		and 0
		or 1

	local createElement = Roact.createElement
	local v31 = {
		BackgroundTransparency = v29,
		BackgroundColor3 = theme.BackgroundDefault.Color,
		BorderSizePixel = 0,
		Position = 0,
		Size = 0,
		ZIndex = 2,
		Visible = 0
	}

	local v32 = if self.props.isPortrait then UDim2.fromScale(0, 0) else UDim2.new(0, 0, 0, -self.props.deviceSafePadding.top)
	v31.Position = v32

	v31.Size = UDim2.new(
		1,
		(self.props.isPortrait or self.props.fromProfile or isTryOnPage) and 0 or self.props.deviceSafePadding.right,
		0,
		topBarHeight + (self.props.isPortrait and 0 or self.props.deviceSafePadding.top)
	)

	v31.Visible = self.topBarNavVisible

	local v34 = if not self.props.isPortrait then Roact.createElement("UIPadding", {
		PaddingTop = UDim.new(0, self.props.deviceSafePadding.top)
	}) else nil
	local v35

	if isVRAppBuild() then
		v35 = Roact.createElement(module16, {
			topBarHeight = topBarHeight,
			title = name,
			closeFocusedScreen = self.props.closeFocusedScreen,
			navigation = self.props.navigation
		})
	else
		v35 = Roact.createElement(module15, {
			[Roact.Ref] = self.backButtonRef,
			itemId = self.props.itemId,
			itemType = self.props.itemType,
			itemData = self.props.itemData,
			dropDownTopBar = self.props.showDropDownTopBar,
			peekViewState = v28,
			closePeekView = self.closePeekView,
			showRobuxBalance = self.props.showRobuxBalance
		})
	end

	return createElement("Frame", v31, { UIPadding = v34, TopBar = v35 })
end

function extended:renderActionBar(p2, props2, p3, p4, selectedTimedOptionDays)
	local itemId = self.props.itemId
	local itemType = self.props.itemType

	local theme = props2.Theme
	local font = props2.Font
	local v28 = font.BaseSize * font.Header1.RelativeSize

	local name = p4 and p4.name

	if fFlagAXDurablesSupportWithPostPurchaseFix then
		selectedTimedOptionDays = self.state.selectedTimedOptionDays
	end

	local createElement = Roact.createElement
	local v30 = {
		["BackgroundTransparency"] = nil,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, -48, 0, v28),
		Position = UDim2.new(0, 24, 0, 5),
		ZIndex = 2
	}

	local ref = Roact.Ref

	local v31 = if not (fFlagAXItemDetailsSduiDockedTitleCoversFade and fFlagAXItemDetailsSdui) then self.actionBarHeaderRef else nil
	v30[ref] = v31
	local v32 = createElement("Frame", v30, {
		NameLabel = name and Roact.createElement("TextLabel", {
			Position = UDim2.fromOffset(0, 0),
			BackgroundTransparency = 1,
			FontFace = normalizeFontFace(props2.Tokens.Typography.HeadingSmall.Font),
			Size = UDim2.new(1, 0, 0, v28),
			Text = name,
			TextSize = v28,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = theme.TextEmphasis.Color,
			TextTruncate = Enum.TextTruncate.AtEnd
		}) or Roact.createElement(skeleton, { Size = UDim2.new(1, 0, 0, v28) })
	})

	if fFlagAXItemDetailsSduiDockedTitleCoversFade and fFlagAXItemDetailsSdui then
		v32 = Roact.createElement("Frame", {
			BackgroundColor3 = theme.BackgroundDefault.Color,
			BackgroundTransparency = (self.state == nil or self.state.actionBarFadeShown ~= true) and 1 or 0,
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 0, module43.ActionBar.ActionBarGradientHeight),
			ZIndex = 2,
			[Roact.Ref] = self.actionBarHeaderRef
		}, { NameRow = v32 })
	end

	local createElement2 = Roact.createElement
	local actionBarContainerRefsByRef = {
		BackgroundTransparency = 1,
		Size = UDim2.new(
			1,
			(self.props.isPortrait or self.props.fromProfile or self:getIsTryOnPage()) and 0 or self.props.deviceSafePadding.right,
			0,
			p3
		),
		Position = UDim2.fromScale(0, 1),
		AnchorPoint = Vector2.new(0, 1),
		ZIndex = 3,
		[Roact.Ref] = self.props.actionBarContainerRef
	}

	local createElement3 = Roact.createElement
	local v36 = {
		itemId = itemId,
		itemType = itemType,
		showTimedOptionInBuyButton = p4 and p4.timedOptions and true or nil,
		hidePrice = p4 and p4.timedOptions and true or nil,
		timedOptions = 0,
		selectedTimedOptionDays = 0,
		setSelectedTimedOptionDays = 0,
		showSecondaryButton = 0,
		secondaryButtonText = 0,
		onSecondaryButtonActivated = 0,
		headerPadding = 24,
		leftPadding = 20,
		bottomPadding = 20,
		rightPadding = 20,
		topPadding = 4,
		ZIndex = 1,
		shouldShowNewPlusBanner = 0,
		newPlusBannerLocalizations = 0,
		onNewPlusBannerHeightChanged = 0,
		onActionBarFadeShownChanged = 0
	}
	local v37 = if fFlagAXDurables2Option and p4 then p4.timedOptions else nil
	v36.timedOptions = v37

	if not self.state then
		selectedTimedOptionDays = nil
	end

	v36.selectedTimedOptionDays = selectedTimedOptionDays
	v36.setSelectedTimedOptionDays = self.onTimedOptionSelected

	local v38 = if fFlagAXDurablesForMIS then self:getShouldShowSecondaryButton() else nil
	v36.showSecondaryButton = v38
	local v39

	if fFlagAXDurablesForMIS then
		if self.props.isCurrentItemInTryOns then
			v39 = self.props.localization.updateSecondaryButtonText
		else
			v39 = self.props.localization.tryOnSecondaryButtonText
		end
	end

	v36.secondaryButtonText = v39
	local v40

	if fFlagAXDurablesForMIS then
		if self.props.isCurrentItemInTryOns then
			v40 = self.updateTimedOptionSelection
		else
			v40 = self.onTryOnSecondaryButtonActivated
		end
	end

	v36.onSecondaryButtonActivated = v40

	local v41 = if fFlagAppIaHomeShowCampaignTab and self:getIsTryOnPage() then self.props.shouldShowNewPlusBanner else nil
	v36.shouldShowNewPlusBanner = v41

	local v42 = if fFlagAppIaHomeShowCampaignTab and self:getIsTryOnPage() then self.props.newPlusBannerLocalizations else nil
	v36.newPlusBannerLocalizations = v42

	local v43 = if fFlagAppIaHomeShowCampaignTab and self:getIsTryOnPage() then self.onNewPlusBannerHeightChanged else nil
	v36.onNewPlusBannerHeightChanged = v43

	local v44 = if fFlagAXItemDetailsSduiDockedTitleCoversFade and fFlagAXItemDetailsSdui then self.onActionBarFadeShownChanged else nil
	v36.onActionBarFadeShownChanged = v44
	return createElement2("Frame", actionBarContainerRefsByRef, {
		BuyActionBar = createElement3(module42, v36),
		ActionBarHeader = v32
	})
end

function extended:renderContent(bottomPadding, loadingHeight)
	local itemId = self.props.itemId
	local itemType = self.props.itemType
	local itemSubType = self.props.itemSubType
	local itemDetailsPeekViewRefs = self.props.itemDetailsPeekViewRefs
	local resultsListRef = self.props.resultsListRef
	local peekViewFullViewEnabled = self.props.peekViewFullViewEnabled
	local assetType = self.props.assetType

	if not itemId then
		return nil
	end

	if fFlagAXItemDetailsSdui then
		local v28

		if fFlagAXItemDetailsSduiBodyActions then
			local navigation = self.props.navigation
			local isInAvatarExperience = self.props.isInAvatarExperience ~= false
			local v30 = if fFlagAXItemDetailsSduiTryOnSimpleView then self.props.simpleView == true else nil
			v28 = getItemDetailsEntryContext(navigation, isInAvatarExperience, v30)
		end

		local v29 = fFlagAXItemDetailsSduiFillView and bottomPadding ~= nil
		local createElement = Roact.createElement

		local v32 = if v29 then UDim2.fromScale(1, 1) else UDim2.new(1, 0, 0, 0)
		local v31 = {
			itemId = itemId,
			itemType = itemType,
			entryContext = v28,
			Size = v32,
			AutomaticSize = Enum.AutomaticSize.Y,
			scrollingFrameRef = 0,
			ref = 0,
			actionHandlers = 0,
			actionBarHeaderRef = 0,
			bottomPadding = 0,
			loadingHeight = 0,
			setParentScrollingEnabled = 0
		}
		local v33 = if fFlagAXItemDetailsSdui then self.sduiScrollingFrameRef else nil
		v31.scrollingFrameRef = v33
		local v34 = if self.props.showFullWithNoPeekView then self.props.contentFrameRef else nil
		v31.ref = v34
		local v35 = if fFlagAXItemDetailsSduiActions then self.sduiActionHandlers else nil
		v31.actionHandlers = v35
		v31.actionBarHeaderRef = self.actionBarHeaderRef
		v31.bottomPadding = bottomPadding
		v31.loadingHeight = loadingHeight

		local v36 = if defineFastFlag3 and module54() then self.setItemDetailsScrollingEnabled else nil
		v31.setParentScrollingEnabled = v36
		local element = createElement(itemDetailsSduiEntryPoint, v31)

		if not fFlagAXItemDetailsSduiImpressionsAndExposure then
			return element
		end

		local createElement2 = Roact.createElement
		local v38 = {
			navigation = self.props.navigation,
			simpleView = self.props.simpleView,
			Size = 0
		}
		local v39 = if v29 then UDim2.fromScale(1, 1) else nil
		v38.Size = v39
		return createElement2(module13, v38, { SduiBody = element })
	else
		local createElement = Roact.createElement
		local v29 = {
			actionBarHeaderRef = self.actionBarHeaderRef,
			clipDetails = not peekViewFullViewEnabled,
			itemId = itemId,
			itemType = itemType,
			itemSubType = itemSubType,
			assetType = assetType,
			onItemInvalid = self.onItemInvalid,
			showFullWithNoPeekView = self.props.showFullWithNoPeekView,
			bottomDockedContainerHeight = self:getBriefViewHeight(),
			resultsListRef = resultsListRef,
			itemDetailsPeekViewRefs = itemDetailsPeekViewRefs,
			ref = 0,
			setItemDetailsScrollingEnabled = 0,
			simpleView = 0,
			onWearTimeSelection = 0,
			openDescriptionLinkItem = 0
		}

		local v30 = if self.props.showFullWithNoPeekView then self.props.contentFrameRef else nil
		v29.ref = v30
		local v31 = if module54() then self.setItemDetailsScrollingEnabled else nil
		v29.setItemDetailsScrollingEnabled = v31

		v29.simpleView = self.props.simpleView
		v29.onWearTimeSelection = self.onTimedOptionSelected
		local v32 = if fFlagAXItemDetailsDescriptionLinks then self.openDescriptionLinkItem else nil
		v29.openDescriptionLinkItem = v32
		return createElement(module12, v29)
	end
end

function extended:getIsTryOnPage(): boolean
	return self.props.navigation.state.routeName == avatarScreen.TryOnItem
end

function extended:getItemDetailsComponent(p3)
	if isVRAppBuild() then
		return module31
	end

	if p3 then
		return module30
	end

	if self.props.showFullWithNoPeekView then
		return module31
	end

	return module29
end

function extended:render()
	return withSelectionCursorProvider(function(p2)
		return withStyle(function(p3)
			return self:renderWithProviders(p2, p3)
		end)
	end)
end

function extended:renderWithProviders(p2, p3)
	local isSceneFullView = self.props.isSceneFullView
	local itemId = self.props.itemId
	local key = self.props.navigation.state.key

	local itemDetailsPeekViewRefs = self.props.itemDetailsPeekViewRefs

	local isTryOnPage = self:getIsTryOnPage()
	local wideMode = self.props.wideMode
	local v28

	if isTryOnPage then
		v28 = self.props.itemDetailsTryOnViewState
	else
		v28 = self.props.itemDetailsViewState
	end

	if not itemId then
		return
	end

	local fromProfile = self.props.fromProfile

	local isPortrait = self.props.isPortrait

	local v30 = true

	local v31 = UDim2.fromScale(0, 0)
	local v32 = UDim2.fromScale(1, 1)

	if not isPortrait then
		if fromProfile or isTryOnPage then
			local offset = getSafeAreaSize(self.props.screenSize, self.props.globalGuiInset).X.Offset

			local v33 = math.min(offset, 640)

			if isTryOnPage and v33 < offset then
				v30 = false
			end

			v31 = UDim2.fromOffset((offset - v33) / 2, 0)
			v32 = UDim2.new(0, v33, 1, 0)
		else
			local fromScale = UDim2.fromScale
			local v33 = if fFlagEnableSplitPane then v5.getLandscapeNavWidth() else module10.LandscapeNavWidth
			v31 = fromScale(v33, 0)

			local fromScale2 = UDim2.fromScale

			local v34 = if fFlagEnableSplitPane then v5.getLandscapeSceneWidth() else module10.LandscapeSceneWidth
			v32 = fromScale2(v34, 1)
		end
	end

	local briefViewHeight = self:getBriefViewHeight()

	local v33 = self:getItemDetailsComponent(wideMode and fromProfile and not isTryOnPage)

	if fFlagEnableSplitPane and fromProfile and not isTryOnPage and v5.isSupportPaneLayoutActive() then
		if not isPortrait then
			v31, v32 = v5.getOverlayLayoutOverSupportPane()
		end

		v33 = module31
	end

	local v34

	if fFlagAXItemDetailsSdui and fFlagAXItemDetailsSduiFillView and v33 == module29 then
		v34 = getSafeAreaSize(self.props.screenSize, self.props.globalGuiInset).Y.Offset - briefViewHeight
	end

	local createElement = Roact.createElement
	local v36 = {
		["BackgroundTransparency"] = nil,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 1, 0),
		Visible = not isSceneFullView
	}

	local ref = Roact.Ref
	local v37 = if itemDetailsPeekViewRefs then itemDetailsPeekViewRefs[key] or nil else nil
	v36[ref] = v37

	local v38 = if not module53() then Roact.createElement(module48, {
		ixpTest = module51.ItemDetailsPage
	}) else nil

	local v39 = if module55.isEnabled() then Roact.createElement(module48, {
		ixpTest = module55
	}) else nil
	local children = {
		ItemDetailsExposure = v38,
		ItemDetails3DPreviewExposure = v39,
		NavigationEventsLogger = Roact.createElement(module9, {
			pageName = "ItemDetails:" .. key
		}),
		ItemDetailsContent = 0
	}

	local createElement2 = Roact.createElement
	local getRenderActionBarCallback = self.getRenderActionBarCallback

	local itemData2 = self.props.itemData
	local selectedTimedOptionDays = if self.state then self.state.selectedTimedOptionDays else nil
	local v41

	if fFlagAXItemDetailsSduiDockedTitleCoversFade and fFlagAXItemDetailsSdui and self.state then
		v41 = self.state.actionBarFadeShown
	end

	local v40 = {}
	v40.renderBottomBar = getRenderActionBarCallback(
		p2,
		p3,
		briefViewHeight,
		itemData2,
		selectedTimedOptionDays,
		v41
	)

	v40.renderContent = self.renderContentCallback
	v40.renderTopBar = self.getRenderTopBarCallback(p3)
	v40.isTryOnPage = isTryOnPage
	v40.peekViewState = v28
	v40.setPeekViewState = self.setPeekViewState
	v40.actionBarContainerRef = self.props.actionBarContainerRef
	v40.contentFrameRef = self.props.contentFrameRef
	v40.closeBriefView = self.closeBriefView
	v40.viewPosition = v31
	v40.viewSize = v32
	v40.briefViewHeight = briefViewHeight

	if not fFlagAXItemDetailsSdui or v33 == module29 then
		briefViewHeight = nil
	end

	v40.bottomPadding = briefViewHeight

	v40.loadingHeight = v34
	v40.showDropShadow = v30

	v40.analytics = self.props.analytics
	v40.avatarRoute = self.props.avatarRoute
	v40.closeAllPeekViews = self.props.closeAllPeekViews
	v40.closeFocusedScreen = self.props.closeFocusedScreen
	v40.fromProfile = self.props.fromProfile
	v40.itemDetailsExpanded = self.props.itemDetailsExpanded
	v40.itemId = self.props.itemId
	v40.itemType = self.props.itemType
	v40.lastInputGroup = self.props.lastInputGroup
	v40.mountAnimation = self.props.mountAnimation
	v40.mountAsFullView = self.props.mountAsFullView
	v40.navigation = self.props.navigation
	v40.peekViewFullViewEnabled = self.props.peekViewFullViewEnabled
	v40.peekViewShowing = self.props.peekViewShowing
	v40.setItemDetailsExpanded = self.props.setItemDetailsExpanded
	v40.topBarHeight = self.props.topBarHeight
	local v42 = if module54() then self.state.scrollingEnabled else nil
	v40.scrollingEnabled = v42

	local v43 = if fFlagAXItemDetailsSdui then self.sduiScrollingFrameRef else nil
	v40.scrollingFrameRef = v43
	children.ItemDetailsContent = createElement2(v33, v40)
	return createElement("Frame", v36, children)
end

function extended:fetchAssetOrBundleInfoIfNeeded()
	local itemId = self.props.itemId
	local itemType = self.props.itemType

	if itemId and itemType then
		self.props.fetchAssetOrBundleInfo(
			self.props.networking,
			self.props.appAnalytics,
			tostring(itemId),
			itemType
		)
	end
end

function extended:reportItemInvalidIfNeeded()
	local itemDetailsKey = module41.GetItemDetailsKey(self.props.itemId, self.props.itemType)

	if not module14(
		self.props.fetchingState,
		self.props.itemData,
		itemDetailsKey,
		self.reportedInvalidItemKey
	) then
		return
	end

	self.reportedInvalidItemKey = itemDetailsKey
	self.onItemInvalid()
end

function extended:didUpdate(data, p2)
	if
		fFlagAXItemDetailsSdui
		and (data.itemId ~= self.props.itemId or data.itemType ~= self.props.itemType)
	then
		self:fetchAssetOrBundleInfoIfNeeded()
	end

	if fFlagAXItemDetailsSdui then
		self:reportItemInvalidIfNeeded()
	end

	if not self.timedOptionDeeplinkUpdated and self.props.itemData and self.props.itemData.timedOptions then
		for k, timedOption in self.props.itemData.timedOptions do
			if timedOption.selected then
				local v29 = timedOption.days == 0

				self.onTimedOptionSelected(k)

				if not fFlagAXDurablesForMIS then
					self.timedOptionDeeplinkUpdated = true
				end

				break
			end
		end
	end

	if
		fFlagAXDurablesSupportWithPostPurchaseFix
		and self.props.itemData
		and self.props.itemData.timedOptions
		and self.props.itemData.isOwned
		and not (data.itemData and data.itemData.isOwned)
	then
		for k, timedOption in self.props.itemData.timedOptions do
			if timedOption.selected then
				self.onTimedOptionSelected(k)
				return
			end
		end
	end
end

function extended:didMount()
	if fFlagAXItemDetailsSdui then
		self:fetchAssetOrBundleInfoIfNeeded()
	end

	if self.props.redeemQRCodeItem and module52 then
		self.props.redeemQRCodeItemPrompt(
			self.props.networking,
			self.props.analytics,
			self.props.itemId,
			self.props.itemType
		)
	end

	if self.props.showFullWithNoPeekView then
		self.setPeekViewState(peekViewState.Full)
	end

	self.isMounted = true
end

function extended:willUnmount()
	self.isMounted = false

	local v28 = self.props.avatarRoute.current.name == avatarScreen.ItemDetails
	local v29 = self.props.navigation.state.routeName == avatarScreen.ItemDetails

	if module17.isFirstItemDetailsPage(self.props.navigation) and not (v28 and v29) then
		self.props.setItemDetailsPeekViewState(peekViewState.Closed)

		if self.props.onItemDetailsClosed ~= nil then
			self.props.onItemDetailsClosed()
		end
	end
end

local function mapStateToProps(data, data2)
	local itemId = data2.itemId
	local itemType = data2.itemType
	local v28 = itemData(data.AvatarExperience.Common, itemId, itemType)
	local tryOnItems

	if fFlagAXDurablesForMIS then
		tryOnItems = data.AvatarExperience.AvatarScene.OutfitTryOn.TryOnItems
	end

	local v29

	if fFlagAXDurablesForMIS then
		v29 = tryOnItems and tryOnItems[getTryOnItemReducerKey(itemId, itemType)] ~= nil
	end

	local key = data2.navigation.state.key

	local avatarRoute2 = data2.avatarRoute
	local key2 = avatarRoute2.current.key

	local v30 = fFlagAXDurablesForMIS
		and data2.avatarRoute.opaque
		and data2.avatarRoute.opaque.name == avatarScreen.AvatarEditor

	if v28 ~= nil and v28.name == nil then
		v28 = nil
	end

	local v31 = {
		isSceneFullView = module11.getIsSceneFullViewFromState(data, avatarRoute2),
		itemData = v28,
		fetchingState = 0,
		wideMode = 0,
		peekViewShowing = 0,
		topBarHeight = 0,
		itemDetailsExpanded = 0,
		playerMembership = 0,
		itemDetailsTryOnViewState = 0,
		itemDetailsViewState = 0,
		screenSize = 0,
		globalGuiInset = 0,
		isPortrait = 0,
		numberOfTryOnItems = 0,
		isCurrentItemInTryOns = 0,
		isAvatarEditorOpaqueRoute = 0
	}

	local v32 = if fFlagAXItemDetailsSdui then performFetch.GetStatus(
		data,
		module41.GetItemDetailsKey(itemId, itemType)
	) else nil
	v31.fetchingState = v32

	v31.wideMode = data.FormFactor == formFactor.WIDE
	v31.peekViewShowing = key2 == key
	v31.topBarHeight = module11.getTopBarHeightAvatarScene(data)
	v31.itemDetailsExpanded = data.AvatarExperience.Common.ItemDetailsExpanded
	v31.playerMembership = data.Users[data.LocalUserId] and data.Users[data.LocalUserId].membership
		or Enum.MembershipType.None

	v31.itemDetailsTryOnViewState = data.AvatarExperience.Common.ItemDetailsPeekView.tryOnViewState
	v31.itemDetailsViewState = data.AvatarExperience.Common.ItemDetailsPeekView.viewState
	v31.screenSize = data.ScreenSize
	v31.globalGuiInset = data.GlobalGuiInset
	v31.isPortrait = module22(data)
	local v33 = if fFlagAXDurablesForMIS then tutils.fieldCount(tryOnItems) else nil
	v31.numberOfTryOnItems = v33

	if not fFlagAXDurablesForMIS then
		v29 = nil
	end

	v31.isCurrentItemInTryOns = v29

	if not fFlagAXDurablesForMIS then
		v30 = nil
	end

	v31.isAvatarEditorOpaqueRoute = v30
	return v31
end

local function mapDispatchToProps(callback)
	return {
		closeAllPeekViews = function(p2)
			callback(module23(p2))
		end,
		closeFiltersAndItemDetails = function(p2)
			callback(module24(p2))
		end,
		closeFocusedScreen = function(p2)
			callback(module8(p2))
		end,
		setItemDetailsExpanded = function(p2)
			callback(module27(p2))
		end,
		setCurrentToastMessage = function(p2)
			callback(module6(p2))
		end,
		openItemPrompt = function(p2, p3, p4, p5, p6)
			callback(module33(p2, p3, p4, p5, p6))
		end,
		redeemQRCodeItemPrompt = function(p2, p3, p4, p5)
			callback(module44(p2, p3, p4, p5))
		end,
		fetchAssetOrBundleInfo = fFlagAXItemDetailsSdui and function(p2, p3, p4, p5)
			return callback(module45(p2, p3, p4, p5))
		end or nil,
		maybePromptForR15Upgrade = fFlagAXItemDetailsSduiActions and function(p2, p3, p4, p5, p6, p7)
			return callback(module46(p2, p3, p4, p5, p6, false, p7))
		end or nil,
		sendDetailedCatalogAnalytics = fFlagAXItemDetailsSduiActions and function(p2, p3, p4, p5, p6, p7, p8)
			callback(module47(p2, p3, p4, p5, p6, p7, p8))
		end or nil,
		setItemDetailsPeekViewState = function(p2)
			callback(setItemDetailsPeekViewState(p2))
		end,
		setItemTryOnPeekViewState = function(p2)
			callback(setItemTryOnPeekViewState(p2))
		end,
		setSelectedTimedOption = fFlagAXDurablesForMIS and function(p2, p3, p4)
			callback(setSelectedTimedOption({
				itemId = p2,
				itemType = p3,
				selectedTimedOptionIndex = p4
			}))
		end or nil,
		closeMatchingScreens = (fFlagAXDurablesForMIS or fFlagAXItemDetailsSduiBodyActions) and function(p2, p3)
			callback(module26(p2, p3))
		end or nil,
		toggleItemTryOn = fFlagAXItemDetailsSduiBodyActions and function(p2, p3, p4, p5, p6, p7, p8, p9)
			callback(module25(p2, p3, p4, p5, p6, p7, p8, p9))
		end or nil,
		toggleTryOnThunk = fFlagAXDurablesForMIS and function(p2, p3, p4, p5, p6, p7, p8, p9, p10)
			callback(module25(p2, p3, p4, p5, p6, p7, p8, p9, nil, false, false, p10))
		end or nil
	}
end

local v28 = module32(extended)

local v29 = module20((RoactRodux.connect(mapStateToProps, mapDispatchToProps)(v28)))

local v30 = roactAppPolicy.connect(function(p2, p3)
	return {
		peekViewFullViewEnabled = p2.getItemDetailsFullView(),
		showPremiumContent = p2.getShowCatalogPremiumContent()
	}
end)(v29)

local function ItemDetailsPageContainer(p2)
	local v31 = useSelector(fn)
	local v32 = useSelector(fn2)
	local fromProfile = p2.navigation.state.params.fromProfile
	local v33 = p2.navigation.state.routeName == avatarScreen.TryOnItem
	local v34

	if fFlagEnableSplitPane and fromProfile and not v33 and v5.isSupportPaneLayoutActive() then
		v34 = false
	else
		v34 = v32 and fromProfile and not v33
	end

	local showFullWithNoPeekView = p2.navigation.state.params.showFullWithNoPeekView
	local itemId = p2.navigation.state.params.itemId
	local itemType = p2.navigation.state.params.itemType

	local v35 = module(module3)
	local v36 = module(module40)
	local v37 = if fFlagAXItemDetailsSdui then module(roactAnalytics) else nil
	local v38 = if fFlagAXItemDetailsSduiBodyActions then module38() else nil
	local v39 = useDispatch()
	local v40

	if fFlagAXDurablesForMIS then
		v40 = module2({
			updateSecondaryButtonText = "Feature.Avatar.Action.Update",
			tryOnSecondaryButtonText = "Feature.Avatar.Action.TryOn"
		})
	end

	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)

	local v41 = module35()
	local v42 = module34({ overlayClosedCallback = v41 })

	local v44 = useSelector((React.useCallback(function(p3)
		return itemData(p3.AvatarExperience.Common, itemId, itemType)
	end, { itemId, itemType })))
	local v45 = useShouldFetchCartPricingForPurchasePrompt(v44)

	local ref3 = if fFlagAXItemDetailsSduiBodyActions then React.useRef(nil) else nil
	local v46

	if fFlagAXItemDetailsSdui and fFlagAXItemDetailsSduiBodyActions then
		v46 = module58(itemId, itemType)
	end

	local v47 = React.useMemo(function()
		local v48 = {
			[Enum.KeyCode.ButtonB] = focusNavigationEventNameEnum.NavigateBack,
			[Enum.KeyCode.ButtonX] = focusNavigationEventNameEnum.OpenItemDetailsPrompt
		}
		local buttonY = Enum.KeyCode.ButtonY
		local v49 = if v31 then focusNavigationEventNameEnum.CloseItemDetailsPeekView else focusNavigationEventNameEnum.OpenItemDetailsPeekView
		v48[buttonY] = v49

		v48[Enum.KeyCode.ButtonL3] = focusNavigationEventNameEnum.OpenCatalogContextMenu
		v48[Enum.KeyCode.ButtonL2] = focusNavigationEventNameEnum.MoveToItemDetails
		return v48
	end, { v31 })

	local v48 = React.useCallback(function(p3)
		if v33 then
			v39(setItemTryOnPeekViewState(p3))
		else
			v39(setItemDetailsPeekViewState(p3))
		end
	end, { v39, v33 })

	local v49 = React.useCallback(function()
		module17.closeFocusedScreen(p2.navigation)
	end, { p2.navigation })

	local v50 = React.useCallback(function()
		v39(module33(v35, v36, v41, p2.navigation, p2.avatarRoute, nil, nil, false, nil, nil, nil, v45))
	end, { v39, v35, v36, v41, p2.navigation, p2.avatarRoute, v45 })

	local v51 = React.useCallback(function()
		v48(peekViewState.Full)
	end, { v48 })

	local v52 = React.useCallback(function()
		v48(peekViewState.Brief)
	end, { v48 })

	local v53 = React.useCallback(function()
		local v54 = fromProfile or v33

		if fFlagEnableSplitPane and fromProfile and not v33 and v5.isSupportPaneLayoutActive() then
			v54 = false
		end

		p2.navigation.navigate(avatarScreen.CatalogContextMenu, {
			itemId = itemId,
			itemType = itemType,
			onOverlayClosed = v41,
			centered = v54
		})
	end, { p2.navigation, itemId, itemType, v41, fromProfile, v33 })

	if v34 or showFullWithNoPeekView or v31 then
		v51 = nil
	end

	if v34 or showFullWithNoPeekView or not v31 then
		v52 = nil
	end

	if showFullWithNoPeekView then
		v53 = nil
	end

	local v54 = {
		onGoBack = v49,
		onOpenItemPrompt = v50,
		onOpenPeekView = v51,
		onClosePeekView = v52,
		onOpenCatalogContextMenu = v53
	}

	local v56 = useTableWrappedCallbackRef((module36(ref2, v47, v54)))

	local v58 = useTableWrappedCallbackRef((module36(ref, v47, v54)))

	local v59 = useSignalState(module7.GetDisplayStore().getDeviceSafePadding)
	local v60

	if fFlagAppIaHomeShowCampaignTab then
		v60 = useSignalState(campaignEligibility.getIsEligible)
	end

	local v61

	if fFlagAppIaHomeShowCampaignTab then
		v61 = useSignalState(campaignEligibility.getCampaignLocalizations)
	end

	local v62

	if fFlagAppIaHomeShowCampaignTab then
		v62 = useSignalState(robloxSubscriptionSignals.get().getHasRobloxSubscription)
	end

	local v63 = if fFlagAppIaHomeShowCampaignTab then v60 == true and v61 ~= nil and not v62 else nil
	local join = Cryo.Dictionary.join
	local v64 = {
		actionBarContainerRef = v58,
		contentFrameRef = v56,
		overlayClosedCallback = v41,
		networking = v35,
		analytics = v36,
		appAnalytics = v37,
		itemDetailsExpanded = v31,
		localization = nil,
		deviceSafePadding = nil,
		shouldShowNewPlusBanner = nil,
		newPlusBannerLocalizations = nil,
		sduiAttributionPlayRef = nil,
		isInAvatarExperience = nil
	}

	if not fFlagAXDurablesForMIS then
		v40 = nil
	end

	v64.localization = v40
	v64.deviceSafePadding = v59

	if not fFlagAppIaHomeShowCampaignTab then
		v63 = nil
	end

	v64.shouldShowNewPlusBanner = v63

	if not fFlagAppIaHomeShowCampaignTab then
		v61 = nil
	end

	v64.newPlusBannerLocalizations = v61
	v64.sduiAttributionPlayRef = if fFlagAXItemDetailsSduiBodyActions then ref3 else nil

	if not fFlagAXItemDetailsSduiBodyActions then
		v38 = nil
	end

	v64.isInAvatarExperience = v38
	local v66 = join(p2, v64)

	local v67 = useNavigation()
	local v68 = useAvatarRoute()
	local v69 = v67.state.rnKey == v68.current.key or defineFastFlag and v67.state.key == v68.current.key

	local createElement = Roact.createElement
	local ref4 = Roact.Ref

	if defineFastFlag2 then
		v42 = nil
	end

	local v71 = {
		[ref4] = v42,
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
		SelectionGroup = true,
		Visible = v69
	}

	local v72 = { ItemDetails = React.createElement(v30, v66), SduiAttributionPlay = 0 }

	local v73 = if fFlagAXItemDetailsSdui and fFlagAXItemDetailsSduiBodyActions and v46 then React.createElement(module57, {
		universeId = v46,
		itemId = itemId,
		itemType = itemType,
		itemSubType = module41.GetItemSubType(itemType, v44),
		attributionPlayRef = ref3
	}) else nil
	v72.SduiAttributionPlay = v73
	return createElement("Frame", v71, v72)
end

return ItemDetailsPageContainer
