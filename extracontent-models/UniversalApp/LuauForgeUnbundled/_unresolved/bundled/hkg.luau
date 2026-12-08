local CorePackages = game:GetService("CorePackages")
local isTenFootInterface = require("@game/CorePackages/Workspace/Packages/AppCommonLib").isTenFootInterface

local Cryo = require(CorePackages.Packages.Cryo)
local React = require(CorePackages.Packages.React)
local Roact = require(CorePackages.Packages.Roact)
local useEffectOnMount = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.useEffectOnMount
local RoactNavigation = require(CorePackages.Packages.RoactNavigation)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
require(CorePackages.Packages.RoactGamepad)
local Foundation = require(CorePackages.Packages.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Responsive = require("@game/CorePackages/Workspace/Packages/Responsive")
local module2 = require("@luauforge/bundled/hkh")
local module3 = require("@luauforge/bundled/hbv")
local module4 = require("@luauforge/bundled/eAm")
local useFocusNavigableSurfaceRegistryConnection = module4.useFocusNavigableSurfaceRegistryConnection
local focusNavigableSurfaceIdentifierEnum = module4.FocusNavigableSurfaceIdentifierEnum
local peekViewState = require("@luauforge/bundled/dMC").PeekViewState
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local AvatarExperienceCommon = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")
local tutils = require(CorePackages.Packages.tutils)

local UIBlox = require(CorePackages.Packages.UIBlox)

local AvatarExperienceNavigation = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation")
local useAvatarRoute = AvatarExperienceNavigation.AvatarRoute.Hooks.useAvatarRoute
local avatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local module8 = require("@luauforge/bundled/dJH")
local deviceOrientationMode = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").DeviceOrientationMode
local getSafeAreaSize = require("@luauforge/bundled/fQV").getSafeAreaSize
local springAnimatedItem = UIBlox.Utility.SpringAnimatedItem
local withStyle = UIBlox.Style.withStyle
local module9 = require("@luauforge/bundled/hch")
local useSelector = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useSelector
local insetBackground = require("@luauforge/bundled/euj").InsetBackground

local module10 = require("@luauforge/bundled/ehk")
local module11 = require("@luauforge/bundled/haP")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/SharedFlags")
local fFlagEnableSplitPane = SharedFlags.FFlagEnableSplitPane
local module13 = require("@luauforge/bundled/hki")

local module14 = require("@luauforge/bundled/hkj")

local v5 = if fFlagEnableSplitPane then require("@luauforge/bundled/fRe") else nil

local module15 = require("@luauforge/bundled/hcj")

local module16 = require("@luauforge/bundled/epp")

local module17 = require("@luauforge/bundled/hkk")
local module18 = require("@luauforge/bundled/hjY")
local module19 = require("@luauforge/bundled/hjR")
local module20 = require("@luauforge/bundled/hkm")
local module21 = require("@luauforge/bundled/hkn")
local module22 = require("@luauforge/bundled/hjT")
local module23 = require("@luauforge/bundled/hkt")
local module24 = require("@luauforge/bundled/hkv")
local module25 = require("@luauforge/bundled/hkw")
local module26 = require("@luauforge/bundled/hhz")
local module27 = require("@luauforge/bundled/haH")
local module28 = require("@luauforge/bundled/hkx")
local module29 = require("@luauforge/bundled/hkA")
local module30 = require("@luauforge/bundled/hhs")
local useNavigation = require("@game/CorePackages/Workspace/Packages/Navigation").useNavigation
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState
local timeoutBanner = AvatarExperienceCommon.Components.TimeoutBanner

local photoboothMomentsButton = require("@luauforge/bundled/hkB").Components.PhotoboothMomentsButton

local photoboothMomentsFullViewButton = require("@luauforge/bundled/hkB").Components.PhotoboothMomentsFullViewButton
local getTimeoutStatusStore = AvatarExperienceCommon.Stores.getTimeoutStatusStore

local checkoutActionBarContainer = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCatalog").Components.Checkout.CheckoutActionBarContainer

local module31 = require("@luauforge/bundled/hlv")

require("@luauforge/bundled/eaM")
local module32 = require("@luauforge/bundled/hlw")
local module33 = require("@luauforge/bundled/hlx")
local module34 = require("@luauforge/bundled/hlX")
local undoRedoBar = module2.UndoRedoBar
local saveButton = module3.Components.SaveButton
local module35 = require("@luauforge/bundled/hku")
local module36 = require("@luauforge/bundled/eho")
local isVRAppBuild = require("@game/CorePackages/Workspace/Packages/AppCommonLib").IsVRAppBuild
local appUserLayers = require("@luauforge/bundled/ehn").AppUserLayers

local getFFlagLuaAppEnableTopBanner = require("@game/CorePackages/Workspace/Packages/SharedFlags").GetFFlagLuaAppEnableTopBanner

local module37 = require("@luauforge/bundled/hkq")
local module38 = require("@luauforge/bundled/eiP")
local module39 = require("@luauforge/bundled/hkr")

local fFlagAXEnableManualSaving = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXEnableManualSaving
local getUseSelectorDeepEquals = AvatarExperienceCommon.Utils.getUseSelectorDeepEquals
local isVRHiddenRobuxBalanceScreen = AvatarExperienceCommon.Utils.isVRHiddenRobuxBalanceScreen

local v6 = module38() and game:DefineFastFlag("FFlagAXEnableFullSceneInteractionFrame3", false)

local module40 = require("@luauforge/bundled/ehp")

local defineFastFlag = game:DefineFastFlag("AXFixConsoleFullSceneViewPosition", false)
local defineFastFlag2 = game:DefineFastFlag("AXQuickButtonsFrameShouldAlwaysExist", false)
local defineFastFlag3 = game:DefineFastFlag("AXFixSheetHeightForDeviceSafeInsets", false)
local shouldUseDeviceSafeInsets = module16.shouldUseDeviceSafeInsets
local fFlagAXAvatarPreviewPhotoboothMomentsButton = AvatarExperienceFlags.FFlagAXAvatarPreviewPhotoboothMomentsButton

local fFlagAXPhotoboothMomentsButtonUnderRobuxBalance = AvatarExperienceFlags.FFlagAXPhotoboothMomentsButtonUnderRobuxBalance
local fFlagAXPhotoboothMomentsButtonsEditorOnly = AvatarExperienceFlags.FFlagAXPhotoboothMomentsButtonsEditorOnly

local fFlagAXHidePhotoboothMomentsFullViewButtonOnAvatarBackground = AvatarExperienceFlags.FFlagAXHidePhotoboothMomentsFullViewButtonOnAvatarBackground
local fFlagAXAvatarMomentsCreation = AvatarExperienceFlags.FFlagAXAvatarMomentsCreation

local v7 = if fFlagAXAvatarMomentsCreation then require("@luauforge/bundled/epb") else nil

local fFlagAXResetAvatarButton = AvatarExperienceFlags.FFlagAXResetAvatarButton
local fFlagAXFixControlBarSubMenuOverlap = AvatarExperienceFlags.FFlagAXFixControlBarSubMenuOverlap
local fFlagAXResetAvatarButtonExposureLogging = AvatarExperienceFlags.FFlagAXResetAvatarButtonExposureLogging
local fFlagQRCodePageVisualRefresh = SharedFlags.FFlagQRCodePageVisualRefresh
local fFlagEnableBottomNavOnMarketplace = SharedFlags.FFlagEnableBottomNavOnMarketplace
local fFlagAppIaScopedScrollAway = SharedFlags.FFlagAppIaScopedScrollAway
local fFlagStackedBottomNavMarketplaceCTA = SharedFlags.FFlagStackedBottomNavMarketplaceCTA
local visibilityControl = require("@luauforge/bundled/dZW").VisibilityControl
local defineFastFlag4 = game:DefineFastFlag("AXFixLightThemeBorder", false)
local defineFastFlag5 = game:DefineFastFlag("AXDeregisterSurfacesWhenNotVisible", false)
local fFlagAXOutfitPageRevamp = AvatarExperienceFlags.FFlagAXOutfitPageRevamp

local fFlagAXModeratedItemsFlow = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXModeratedItemsFlow
local useDispatch = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useDispatch
local module41 = require("@luauforge/bundled/hma")
local useAvatarSaveContext = require("@luauforge/bundled/hbv").Context.useAvatarSaveContext

local module42 = require("@luauforge/bundled/fRa")

local fFlagAXExpandPeekViewOnFirstScroll = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXExpandPeekViewOnFirstScroll
local fFlagAXHideMenuOnScroll = AvatarExperienceFlags.FFlagAXHideMenuOnScroll
local fFlagAXMoveCatalogFilterToL1Navigation = AvatarExperienceFlags.FFlagAXMoveCatalogFilterToL1Navigation
local fFlagAXCatalogOffersBannerEnabled = AvatarExperienceFlags.FFlagAXCatalogOffersBannerEnabled
local fFlagAXFixRobuxButtonShowingInFullView = AvatarExperienceFlags.FFlagAXFixRobuxButtonShowingInFullView
local fFlagAXHideRobuxBalanceInVR = AvatarExperienceFlags.FFlagAXHideRobuxBalanceInVR
local fFlagAXEnableInventorySearch = AvatarExperienceFlags.FFlagAXEnableInventorySearch

local module43 = require("@luauforge/bundled/hlY")
local set

if fFlagAXOutfitPageRevamp then
	set = {}
	set[avatarScreen.UpdateOutfitPage] = true
	set[avatarScreen.ManageOutfitPage] = true
else
	set = {}
	set[avatarScreen.UpdateOutfitPage] = true
	set[avatarScreen.ManageOutfitPage] = true
	set[avatarScreen.OutfitDetails] = true
end

local v8 = { dampingRatio = 1, frequency = 3.5 }

local v9 = module10.PeekHeaderHeight + (module38() and 0 or module10.MainNavHeight) + module10.SubNavHeight
local v10

if module40() or fFlagAXMoveCatalogFilterToL1Navigation then
	v10 = module10.PeekHeaderHeight + module10.CatalogMainNavHeight
else
	v10 = nil
end

local tenFootInterface = isTenFootInterface()

local function isPhotoboothMomentsButtonsPage(p2)
	return p2 == avatarScreen.AvatarEditor or module38() and p2 == avatarScreen.AvatarSwitcher
end

local function BottomCenterButtons(p2)
	local v11 = useTokens()
	local bottomOffset = p2.bottomOffset

	local v12 = React.useMemo(function()
		return UDim2.new(0.5, 0, 1, -(bottomOffset + v11.Size.Size_500))
	end, { bottomOffset, v11 })

	return React.createElement(Foundation.View, {
		tag = "auto-xy anchor-bottom-center",
		Position = v12
	}, {
		PhotoboothMomentsFullViewButton = React.createElement(photoboothMomentsFullViewButton)
	})
end

local function selectQuickItemsVisible(p2): boolean
	local itemDetailsPeekView = p2.AvatarExperience.Common.ItemDetailsPeekView
	local v11 = itemDetailsPeekView.viewState == peekViewState.Full
	local v12 = itemDetailsPeekView.tryOnViewState == peekViewState.Full

	return itemDetailsPeekView.tryOnManagerViewState ~= peekViewState.Full and not v11 and not v12
end

local extended = Roact.PureComponent:extend("AvatarExperienceView")

extended.defaultProps = {
	bottomBarEnabled = false,
	isDisabled = false,
	showRobuxBalance = true,
	showMultiTryOnBottomBar = true,
	showControlBar = true,
	itemDetailsPeekViewRefs = {}
}

local function mapStateToProps(data, p2)
	local v12 = (if fFlagEnableSplitPane then module11(data) else data.DeviceOrientation) == deviceOrientationMode.Portrait
	local topBarHeight = p2.topBar and data.TopBar.topBarHeight or 0
	local statusBarHeight = module37() and (p2.topBar and data.TopBar.statusBarHeight or 0) or nil

	local statusBarHeight2 = module14
		and p2.reserveTopBarOffset
		and module37()
		and (data.TopBar.statusBarHeight or 0)
		or statusBarHeight

	local v13 = {
		globalGuiInset = data.GlobalGuiInset,
		isPortrait = v12,
		screenSize = data.ScreenSize,
		topBarHeight = topBarHeight,
		storeTopBarHeight = data.TopBar.topBarHeight,
		tryOnItems = data.AvatarExperience.AvatarScene.OutfitTryOn.TryOnItems,
		lookId = data.AvatarExperience.AvatarScene.OutfitTryOn.LookId,
		statusBarHeight = 0
	}

	if not module37() then
		statusBarHeight2 = nil
	end

	v13.statusBarHeight = statusBarHeight2
	return v13
end

local function mapValuesToProps(p2)
	return {
		Size = UDim2.new(0, p2.width, 0, p2.height)
	}
end

function extended:init()
	local sceneSize, v11 = self:calculateSceneSize()

	self.state = {
		sceneShowing = true,
		isVerticallyOffscreen = false,
		animatedValues = { height = sceneSize, width = v11 },
		bottomBarHeight = 0
	}

	if fFlagAXCatalogOffersBannerEnabled then
		self.state = Cryo.Dictionary.join(self.state, {
			catalogOffersBannerPeekHeaderBackgroundActive = true
		})

		function self.onCatalogOffersBannerPeekHeaderBackgroundActiveChanged(p2)
			if self.state.catalogOffersBannerPeekHeaderBackgroundActive ~= p2 then
				self:setState({ catalogOffersBannerPeekHeaderBackgroundActive = p2 })
			end
		end
	end

	self.navItemsFrameRef = Roact.createRef()
	self.sceneFrameRef = Roact.createRef()
	local ref = if module39 then Roact.createRef() else nil
	self.robuxBalanceRef = ref

	if fFlagAppIaScopedScrollAway and fFlagEnableBottomNavOnMarketplace then
		function self.onSheetCanvasYDelta(p2)
			visibilityControl.onTouchMoved(-p2)
		end
		function self.onSheetScrollTouchEnded()
			visibilityControl.onTouchEnded()
		end
	end

	if fFlagStackedBottomNavMarketplaceCTA then
		self.ctaBottomNavOffsetBinding = visibilityControl.getFooterBinding()
	end

	if module38() then
		local binding, v12 = React.createBinding(nil)
		self.quickButtonsZIndexBinding = binding
		self.setQuickButtonsZIndexBinding = v12

		function self.onActiveControlBarMenuItemChanged(p2, p3)
			if p3 then
				self.setQuickButtonsZIndexBinding(3)
			else
				self.setQuickButtonsZIndexBinding(nil)
			end
		end
	end

	function self.onTransitionComplete()
		local props = self.props
		local name = props.avatarRoute.current.name
		local isPortrait = props.isPortrait
		local isSceneFullView = props.isSceneFullView
		local isUIFullView = props.isUIFullView
		local sceneShowing = self.state.sceneShowing

		if isUIFullView and isPortrait and sceneShowing then
			self:setState({ sceneShowing = false })
		end

		if isPortrait or not isSceneFullView or name ~= avatarScreen.AvatarExperienceLandingPage then
			if self.state.isVerticallyOffscreen then
				self:setState({ isVerticallyOffscreen = false })
			end
		elseif not self.state.isVerticallyOffscreen then
			self:setState({ isVerticallyOffscreen = true })
		end
	end

	function self.onNavItemsFrameResized(p2)
		if self.sceneFrameRef.current then
			self.onSceneResized(self.sceneFrameRef.current)
		end
	end

	function self.onSceneResized(p2)
		local current = self.navItemsFrameRef.current

		if not current then
			return
		end

		local props = self.props
		local name = props.avatarRoute.current.name
		local isDisabled = props.isDisabled
		local isPortrait = props.isPortrait
		local screenSize = props.screenSize
		local allowAdaptiveScrolling = props.allowAdaptiveScrolling
		local topBarHeight = self:getTopBarHeight()

		local isVerticallyOffscreen = self.state.isVerticallyOffscreen
			or name == avatarScreen.AvatarExperienceLandingPage

		if isPortrait then
			if allowAdaptiveScrolling then
				current.Position = UDim2.new(0, 0, 0, topBarHeight)
				current.Size = UDim2.new(1, 0, 1, -topBarHeight)
			else
				current.Position = UDim2.new(0, 0, 0, p2.AbsoluteSize.Y + topBarHeight)
				current.Size = UDim2.new(1, 0, 1, -p2.AbsoluteSize.Y - topBarHeight)
			end
		else
			local v12 = if fFlagEnableSplitPane then v5.getLandscapeNavWidth() else module10.LandscapeNavWidth

			current.Size = UDim2.fromScale(isDisabled and 1 or v12, 1)

			local v13 = props.globalGuiInset.left + props.deviceSafePadding.left
			local x = current.AbsoluteSize.X
			local v14 = screenSize.X - p2.AbsoluteSize.X - v13

			local v15 = if v14 < x then (if defineFastFlag then v14 - x - topBarHeight else v14 - x) else 0

			if isVerticallyOffscreen then
				current.Position = UDim2.fromOffset(0, screenSize.Y * (-v15 / x))
			else
				current.Position = UDim2.fromOffset(v15, 0)
			end
		end
	end

	function self.onBottomBarAbsoluteSizeChanged(p2)
		self:setState({ bottomBarHeight = p2.AbsoluteSize.Y })
	end
end

function extended.getTopBarHeight(p2)
	return p2.props.topBarHeight
end

function extended:instantResize()
	local current = self.sceneFrameRef.current

	if not current then
		return
	end

	local sceneSize, v11 = self:calculateSceneSize()
	current.Size = UDim2.new(0, v11, 0, sceneSize)

	self.onSceneResized(current)
end

function extended:calculatePortraitSceneHeight()
	local props = self.props
	local globalGuiInset = props.globalGuiInset
	local screenSize = props.screenSize
	local isLandingPage = props.isLandingPage
	local offset = getSafeAreaSize(screenSize, globalGuiInset).Y.Offset

	local portraitSceneHeight = offset * module10.PortraitSceneHeight

	if isLandingPage then
		portraitSceneHeight = offset * module10.LandingPagePortraitSceneHeight

		if offset - portraitSceneHeight < module10.LandingPagePortraitMinItemsHeightPix then
			portraitSceneHeight = offset - module10.LandingPagePortraitMinItemsHeightPix
		end
	end

	return portraitSceneHeight
end

function extended:calculateFullHeight()
	local props = self.props
	local globalGuiInset = props.globalGuiInset
	local isPortrait = props.isPortrait
	local screenSize = props.screenSize
	local bottom = globalGuiInset.bottom
	local topBarHeight = self:getTopBarHeight()
	local v11 = isPortrait and topBarHeight or 0

	if defineFastFlag3 and shouldUseDeviceSafeInsets then
		return module29(screenSize.Y, props.deviceSafePadding, v11)
	end

	return screenSize.Y - bottom - v11
end

function extended:calculateSceneSize()
	local props = self.props
	local globalGuiInset = props.globalGuiInset
	local isDisabled = props.isDisabled
	local isSceneFullView = props.isSceneFullView
	local isPortrait = props.isPortrait
	local isUIFullView = props.isUIFullView
	local screenSize = props.screenSize
	local topBarHeight = self:getTopBarHeight()

	local bottom = globalGuiInset.bottom
	local left = globalGuiInset.left
	local v11 = isPortrait and topBarHeight or 0
	local v12 = screenSize.Y - bottom
	local v13 = screenSize.X - left
	local v14 = if fFlagEnableSplitPane then v5.getLandscapeSceneWidth() else module10.LandscapeSceneWidth
	local v15 = v13 * v14

	local v16 = screenSize.X - left
	local portraitSceneHeight = self:calculatePortraitSceneHeight()
	v12 = isPortrait and portraitSceneHeight or v12
	v15 = isPortrait and v16 or v15

	if isUIFullView and isPortrait then
		v12 = 0
	elseif isSceneFullView then
		v15 = screenSize.X
		v12 = screenSize.Y - bottom - v11
	end

	if isDisabled then
		v12 = 0
		v15 = 0
	end

	return v12, v15
end

function extended:isConsoleWithGamepad()
	local props = self.props
	return tenFootInterface and props.lastInputGroup == module8.InputType.Gamepad
end

function extended:renderSceneFrame()
	local props2 = self.props
	local isDisabled = props2.isDisabled
	local isSceneFullView = props2.isSceneFullView
	local isUIFullView = props2.isUIFullView
	local isPortrait = props2.isPortrait
	local topBarHeight = self:getTopBarHeight()
	local name = props2.avatarRoute.opaque.name

	local v11 = self.state.sceneShowing or not isPortrait

	if isDisabled then
		v11 = false
	end

	local forwardRef = props2.forwardRef
	local v12 = not (isSceneFullView or isUIFullView)

	if isVRAppBuild() then
		v12 = v12 and name ~= avatarScreen.LayeredClothingSort
	end

	local createElement = Roact.createElement
	local animatedFrame = springAnimatedItem.AnimatedFrame
	local v13 = {
		regularProps = {
			AnchorPoint = Vector2.new(1, 0),
			BackgroundTransparency = 1,
			Position = UDim2.new(1, 0, 0, isPortrait and topBarHeight or 0),
			ZIndex = -1,
			[Roact.Change.AbsoluteSize] = self.onSceneResized,
			[Roact.Event.AncestryChanged] = self.onSceneResized,
			[Roact.Ref] = self.sceneFrameRef
		},
		animatedValues = self.state.animatedValues,
		mapValuesToProps = mapValuesToProps,
		springOptions = v8,
		onComplete = function()
			self.onTransitionComplete()
		end
	}

	local createElement2 = Roact.createElement
	local forwardRefsByRef = {}

	forwardRefsByRef.globalGuiInset = self.props.globalGuiInset
	local v17 = if module37() then self.props.statusBarHeight else nil
	forwardRefsByRef.statusBarHeight = v17

	forwardRefsByRef.changeViewFunction = props2.changeViewFunction
	forwardRefsByRef.isVisible = v11
	forwardRefsByRef.row1ChildrenVisible = v12
	forwardRefsByRef.showRobuxBalance = props2.showRobuxBalance
	forwardRefsByRef[Roact.Ref] = forwardRef
	local v15 = {
		SceneUIContainer = createElement2(module21, forwardRefsByRef),
		SceneInteractionFrame = 0,
		AvatarLoadingSpinner = 0,
		VRAvatarEditorNavBar = 0,
		SceneUi = 0
	}

	local v18 = if not (v6 or isVRAppBuild()) then Roact.createElement(module19) else nil
	v15.SceneInteractionFrame = v18

	local v19 = if not isVRAppBuild() then Roact.createElement(module20) else nil
	v15.AvatarLoadingSpinner = v19
	local v20 = if isVRAppBuild() then Roact.createElement(module25, {
		currentPage = name,
		navigation = props2.navigation
	}) else nil
	v15.VRAvatarEditorNavBar = v20

	v15.SceneUi = props2.sceneUi
	return createElement(animatedFrame, v13, v15)
end

function extended:renderWithStyle(p2)
	local props2 = self.props
	local allowAdaptiveScrolling = props2.allowAdaptiveScrolling
	local bottomBarEnabled = props2.bottomBarEnabled
	local globalGuiInset = props2.globalGuiInset
	local isPortrait = props2.isPortrait
	local topBarHeight = self:getTopBarHeight()
	local tokens = props2.tokens
	local isTimedOut = props2.isTimedOut
	local showUndoRedo = if module38() then props2.showUndoRedo else nil
	local showSaveButton = if module38() and fFlagAXEnableManualSaving then props2.showSaveButton else nil

	local v11 = not bottomBarEnabled and globalGuiInset.bottom > 0
	local sceneSize = self:calculateSceneSize()

	local avatarRoute = props2.avatarRoute
	local v12 = avatarRoute.opaque.name == avatarScreen.CatalogSearchLanding
		or fFlagAXEnableInventorySearch and avatarRoute.opaque.name == avatarScreen.InventorySearchLanding
	local v13

	if module40() then
		v13 = if props2.avatarRoute.opaque.name == avatarScreen.Catalog then v10 else v9
	end

	local v14, v15

	if fFlagAXCatalogOffersBannerEnabled then
		local name = avatarRoute.opaque.name

		v14 = name == avatarScreen.Catalog or name == avatarScreen.CatalogSearch

		local v16 = if module40() then (if name == avatarScreen.Catalog then v10 else v9) else v9

		v15 = v16 + (not (v14 and self.state.catalogOffersBannerPeekHeaderBackgroundActive) and 0 or module10.CatalogOffersBannerPeekClosedExtraHeight)
	end

	local v16 = not (fFlagEnableBottomNavOnMarketplace and isPortrait and tokens) and 0
		or tokens.Size.Size_1600
	local v17 = fFlagAXAvatarPreviewPhotoboothMomentsButton and 0 or nil

	if fFlagAXAvatarPreviewPhotoboothMomentsButton then
		local v18 = if fFlagAXCatalogOffersBannerEnabled then v15 elseif module40() then v13 else v9

		v17 = v18 + (not fFlagEnableBottomNavOnMarketplace and 0 or v16)
	end

	local v18 = not Cryo.isEmpty(props2.tryOnItems) and (not props2.isSceneFullView or false)

	if props2.lookId ~= nil and avatarRoute.opaque.name == avatarScreen.MySharedAvatars then
		v18 = false
	end

	if not props2.showMultiTryOnBottomBar then
		v18 = false
	end

	local v19, v20

	if allowAdaptiveScrolling then
		v19 = self:calculateFullHeight()
		v20 = v19 - self:calculatePortraitSceneHeight()
	end

	local v21 = {
		TopBar = not isPortrait and props2.topBar,
		Items = 0,
		InsetBackground = 0
	}

	local createElement = Roact.createElement

	local v23 = {
		AnchorPoint = Vector2.new(0, 1),
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 0, 1, 0),
		Size = UDim2.new(1, 0, 1, isPortrait and 0 or -topBarHeight),
		ZIndex = 2
	}
	local children

	if allowAdaptiveScrolling and isPortrait then
		children = { AdaptiveScrollingView = 0 }
		local createElement2 = Roact.createElement
		local v26

		if fFlagAXAvatarPreviewPhotoboothMomentsButton then
			v26 = v17
		else
			if fFlagAXCatalogOffersBannerEnabled then
				v13 = v15
			elseif not module40() then
				v13 = v9
			end

			v26 = v13 + (not fFlagEnableBottomNavOnMarketplace and 0 or v16)
		end

		local v25 = {
			fullHeight = v19,
			midHeight = v20,
			alwaysShowingHeight = v26,
			topBarHeight = props2.topBarHeight,
			fullHeightOptions = 0,
			enableExpandPeekViewOnUpwardScroll = 0,
			disableViewChangeByScroll = 0,
			enableAnimatedVisibility = 0,
			peekHeaderUsesElevatedBackground = 0,
			peekHeaderBackgroundActive = 0,
			onPeekHeaderBackgroundActiveChanged = 0,
			banner = 0,
			onCanvasYDelta = 0,
			onScrollTouchEnded = 0
		}
		local v27 = if props2.adaptiveScrollingProps then props2.adaptiveScrollingProps.fullHeightOptions else nil
		v25.fullHeightOptions = v27

		local v28 = if fFlagAXExpandPeekViewOnFirstScroll and props2.adaptiveScrollingProps then props2.adaptiveScrollingProps.enableExpandPeekViewOnUpwardScroll else nil
		v25.enableExpandPeekViewOnUpwardScroll = v28

		v25.disableViewChangeByScroll = props2.disableScrollViewBindings
		local v29 = if fFlagAXHideMenuOnScroll and props2.adaptiveScrollingProps then props2.adaptiveScrollingProps.enableAnimatedVisibility else nil
		v25.enableAnimatedVisibility = v29
		local v30 = if fFlagAXCatalogOffersBannerEnabled then v14 or isTimedOut == true else nil
		v25.peekHeaderUsesElevatedBackground = v30

		local v31 = if fFlagAXCatalogOffersBannerEnabled and v14 then self.state.catalogOffersBannerPeekHeaderBackgroundActive else nil
		v25.peekHeaderBackgroundActive = v31

		local v32 = if fFlagAXCatalogOffersBannerEnabled and v14 then self.onCatalogOffersBannerPeekHeaderBackgroundActiveChanged else nil
		v25.onPeekHeaderBackgroundActiveChanged = v32

		local v33 = if isTimedOut then React.createElement(timeoutBanner) else nil
		v25.banner = v33

		local v34 = if fFlagAppIaScopedScrollAway and fFlagEnableBottomNavOnMarketplace then self.onSheetCanvasYDelta else nil
		v25.onCanvasYDelta = v34

		local v35 = if fFlagAppIaScopedScrollAway and fFlagEnableBottomNavOnMarketplace then self.onSheetScrollTouchEnded else nil
		v25.onScrollTouchEnded = v35
		children.AdaptiveScrollingView = createElement2(module28, v25, props2.children)
	elseif props2.tokens then
		children = { ScrollingView = 0 }
		local createElement2 = Roact.createElement
		local v25 = {
			Size = UDim2.new(1, 0, 1, props2.deviceSafePadding.bottom),
			BorderSizePixel = defineFastFlag4 and 0 or nil,
			BackgroundColor3 = props2.tokens.Color.Surface.Surface_100.Color3,
			BackgroundTransparency = props2.tokens.Color.Surface.Surface_100.Transparency
		}
		local v26 = {
			Layout = Roact.createElement("UIListLayout", {
				FillDirection = Enum.FillDirection.Vertical,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder
			}),
			Banner = 0,
			Content = 0
		}

		local v27 = if isTimedOut then React.createElement(timeoutBanner) else nil
		v26.Banner = v27
		v26.Content = Roact.createElement(
			Foundation.View,
			{ tag = "size-full-full", LayoutOrder = 1 },
			props2.children
		)
		children.ScrollingView = createElement2("Frame", v25, v26)
	else
		children = props2.children
	end

	v21.Items = createElement("Frame", v23, children)

	local v24 = if not isPortrait then React.createElement(insetBackground, {
		directions = { top = true }
	}) else nil
	v21.InsetBackground = v24

	local sceneFrame = self:renderSceneFrame()
	local v25

	if fFlagAXPhotoboothMomentsButtonsEditorOnly then
		local name = avatarRoute.opaque.name
		v25 = name == avatarScreen.AvatarEditor or module38() and name == avatarScreen.AvatarSwitcher
	else
		v25 = true
	end

	if fFlagAXAvatarMomentsCreation then
		v25 = v25 and props2.canCreateAvatarMoments == true
	end

	local v26

	if module38() and tokens then
		local portraitSceneHeight = self:calculatePortraitSceneHeight()

		local udim = UDim2.new(
			1,
			-tokens.Size.Size_500,
			0,
			portraitSceneHeight + topBarHeight - tokens.Size.Size_400
		)

		if not isPortrait then
			local size_500 = tokens.Size.Size_500
			local bottomBarHeight = self.state.bottomBarHeight

			if props2.isTryingOnItems and bottomBarHeight then
				size_500 += bottomBarHeight
			end

			udim = UDim2.new(1, -tokens.Size.Size_500, 1, -size_500)
		end

		local createElement2 = Roact.createElement
		local view = Foundation.View

		local v29 = if showSaveButton and not props2.isSceneFullView then Roact.createElement(saveButton, {}) else nil

		local v30 = if props2.isSceneFullView and not isPortrait and (not fFlagQRCodePageVisualRefresh or props2.changeViewFunction ~= nil) then React.createElement(module35, {
			isUIFullView = props2.isUIFullView,
			isSceneFullView = props2.isSceneFullView,
			changeViewFunction = props2.changeViewFunction
		}) else nil

		local v31 = if fFlagAXAvatarPreviewPhotoboothMomentsButton and v25 and not props2.isSceneFullView and not props2.isUIFullView and (not fFlagAXPhotoboothMomentsButtonUnderRobuxBalance or isPortrait or not (module39 and props2.showRobuxBalance)) then React.createElement(photoboothMomentsButton, {
			LayoutOrder = 2
		}) else nil
		v26 = createElement2(view, {
			tag = "auto-xy anchor-bottom-right row",
			Position = udim
		}, {
			SaveButton = v29,
			FullViewEntryButton = v30,
			PhotoboothMomentsButton = v31
		})
	elseif not (allowAdaptiveScrolling and isPortrait) then
		v26 = Roact.createElement(module23, {
			sceneHeight = sceneSize,
			isUIFullView = props2.isUIFullView,
			isSceneFullView = props2.isSceneFullView,
			changeViewFunction = props2.changeViewFunction,
			ZIndex = 3
		})
	end

	local v27

	if module38() and tokens then
		local createElement2 = React.createElement
		local view = Foundation.View
		local udim

		if isPortrait then
			local fromOffset = UDim2.fromOffset
			local size_500 = tokens.Size.Size_500

			local v29 = if v12 then props2.storeTopBarHeight else topBarHeight
			udim = fromOffset(size_500, v29)
		else
			local newUDim2 = UDim2.new
			local v29 = if fFlagEnableSplitPane then v5.getLandscapeNavWidth() else module10.LandscapeNavWidth
			local size_700 = tokens.Size.Size_700
			local v31

			if module13 then
				v31 = tokens.Size.Size_400
			elseif v12 then
				v31 = props2.storeTopBarHeight
			else
				v31 = if module14 and props2.reserveTopBarOffset then props2.storeTopBarHeight else topBarHeight
			end

			udim = newUDim2(v29, size_700, 0, v31)
		end

		v27 = createElement2(view, {
			tag = "auto-xy col gap-small",
			SelectionGroup = true,
			Position = udim,
			Visible = not props2.isSceneFullView,
			ZIndex = self.quickButtonsZIndexBinding
		}, {
			ControlBar = React.createElement(module34, {
				isUIFullView = props2.isUIFullView,
				isSceneFullView = props2.isSceneFullView,
				showControlBar = props2.showControlBar,
				showUndoRedo = showUndoRedo and (fFlagAXResetAvatarButton and true or not isPortrait),
				onActiveMenuItemChanged = self.onActiveControlBarMenuItemChanged,
				NextSelectionLeft = props2.defaultChildRef,
				LayoutOrder = 1
			})
		})
	else
		v27 = Roact.createElement(module33, {
			isUIFullView = props2.isUIFullView,
			isSceneFullView = props2.isSceneFullView
		})
	end

	local v28

	if module39 and self.props.showRobuxBalance and self.props.tokens then
		local v29 = fFlagAXHideRobuxBalanceInVR
			and self.props.isSpatial
			and isVRHiddenRobuxBalanceScreen(avatarRoute.current.name)

		local v30 = self.props.tokens.Size.Size_700

		if isPortrait then
			v30 = self.props.tokens.Size.Size_500
		elseif self.props.preferredInput == Responsive.Input.Directional then
			v30 = self.props.tokens.Size.Size_200
		end

		local createElement2 = React.createElement
		local view = Foundation.View

		local newUDim2 = UDim2.new

		local v33 = -v30
		local v35

		if self.props.isSpatial then
			v35 = 0
		elseif module13 and not isPortrait then
			v35 = self.props.tokens.Size.Size_400
		elseif v12 then
			v35 = self.props.storeTopBarHeight
		elseif module14 and self.props.reserveTopBarOffset then
			v35 = self.props.storeTopBarHeight
		else
			v35 = self.props.topBarHeight
		end

		local v31 = {
			tag = "col align-x-right gap-small anchor-top-right auto-xy",
			Position = newUDim2(1, v33, 0, v35)
		}
		local v37

		if not v29 then
			local v38

			if fFlagAXFixRobuxButtonShowingInFullView then
				local isSceneFullView = props2.isSceneFullView or props2.isUIFullView
				v38 = not isSceneFullView
			else
				v38 = not props2.isSceneFullView
			end

			if v38 then
				v37 = React.createElement(module30, { ref = self.robuxBalanceRef })
			end
		end

		local v38 = if fFlagAXPhotoboothMomentsButtonUnderRobuxBalance and not isPortrait and v25 and not (props2.isSceneFullView or props2.isUIFullView) then React.createElement(photoboothMomentsButton, {
			LayoutOrder = 4
		}) else nil
		v28 = createElement2(view, v31, {
			RobuxBalance = v37,
			PhotoboothMomentsButton = v38
		})
	end

	local v29

	if tokens then
		local v30 = self:calculatePortraitSceneHeight() / 2 + topBarHeight

		local createElement2 = React.createElement
		local view = Foundation.View
		local v31 = {
			tag = "auto-xy anchor-center-right",
			Position = UDim2.new(1, -tokens.Size.Size_500, 0, v30),
			Visible = not (props2.isSceneFullView or props2.isUIFullView)
		}

		local v33 = if self.props.isPortrait then React.createElement(module43, {
			LayoutOrder = 1
		}) else nil
		v29 = createElement2(view, v31, { ContextualActions = v33 })
	end

	local v30

	if module38() and tokens then
		local v31 = showUndoRedo
			and not props2.isSceneFullView
			and isPortrait
			and not fFlagAXResetAvatarButton

		if v31 then
			local isUIFullView = fFlagAXFixControlBarSubMenuOverlap and props2.isUIFullView
			v31 = not isUIFullView
		end

		local portraitSceneHeight = self:calculatePortraitSceneHeight()

		local udim = UDim2.fromOffset(
			tokens.Size.Size_500,
			portraitSceneHeight + topBarHeight - tokens.Size.Size_400
		)

		if not isPortrait then
			local size_500 = tokens.Size.Size_500
			local bottomBarHeight = self.state.bottomBarHeight

			if props2.isTryingOnItems and bottomBarHeight then
				size_500 += bottomBarHeight
			end

			local newUDim2 = UDim2.new
			local v32 = if fFlagEnableSplitPane then v5.getLandscapeNavWidth() else module10.LandscapeNavWidth
			udim = newUDim2(v32, tokens.Size.Size_500, 1, -size_500)
		end

		local createElement2 = React.createElement
		local view = Foundation.View

		local v34 = if v31 then React.createElement(undoRedoBar) else nil
		v30 = createElement2(view, {
			tag = "auto-xy anchor-bottom-left",
			Position = udim
		}, {
			UndoRedoBarPortrait = v34
		})
	end

	local v31 = nil

	if fFlagAXAvatarPreviewPhotoboothMomentsButton then
		local name = avatarRoute.opaque.name

		local v32 = name == avatarScreen.PhotoboothMomentsPage

		if
			v25
			and props2.isSceneFullView
			and not v32
			and (not fFlagAXHidePhotoboothMomentsFullViewButtonOnAvatarBackground or name ~= avatarScreen.AvatarBackground)
		then
			local v33

			if allowAdaptiveScrolling and isPortrait then
				v33 = math.max(v17 or 0, globalGuiInset.bottom)
			else
				v33 = globalGuiInset.bottom
			end

			v31 = React.createElement(BottomCenterButtons, { bottomOffset = v33 })
		end
	end

	local v32

	if isVRAppBuild() then
		local createElement2 = Roact.createElement

		local v36 = if avatarRoute.current.name ~= avatarScreen.LayeredClothingSort then Roact.createElement(module18) else nil

		if not module39 then
			v28 = nil
		end

		if not module38() then
			v30 = nil
		end

		if not fFlagAXAvatarPreviewPhotoboothMomentsButton then
			v31 = nil
		end

		v32 = createElement2(module27, {
			roundedCornersFrame = false,
			panelPlacement = "Center"
		}, {
			SceneFrame = sceneFrame,
			QuickButtons = v27,
			BottomRightButtons = v26,
			GamepadHandler = v36,
			TopRightButtons = v28,
			MiddleRightButtons = v29,
			BottomLeftButtons = v30,
			BottomCenterButtons = v31
		})
	else
		local createFragment = Roact.createFragment

		if not module39 then
			v28 = nil
		end

		if not module38() then
			v30 = nil
		end

		if not fFlagAXAvatarPreviewPhotoboothMomentsButton then
			v31 = nil
		end

		v32 = createFragment({
			SceneFrame = sceneFrame,
			QuickButtons = v27,
			BottomRightButtons = v26,
			TopRightButtons = v28,
			MiddleRightButtons = v29,
			BottomLeftButtons = v30,
			BottomCenterButtons = v31
		})
	end

	local v33 = tutils.fieldCount(props2.tryOnItems) > 1

	local createElement2 = Roact.createElement
	local v35 = {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(
			0,
			not getFFlagLuaAppEnableTopBanner() and 0 or -props2.globalGuiInset.top
		),
		Size = UDim2.fromScale(1, 1),
		ZIndex = props2.ZIndex,
		ref = props2.itemFrameRef
	}
	local v36 = {
		TopBar = isPortrait and props2.topBar,
		ItemsFrame = 0,
		OverlayedUI = 0,
		BottomInsetBackground = 0,
		MultiTryOnBottomBar = 0,
		CheckoutActionBar = 0,
		FullSceneInteractionFrame = 0,
		OnFocusExperimentExposureLogger = 0
	}
	local v37

	if isVRAppBuild() then
		v37 = Roact.createElement(module27, {
			visible = avatarRoute.current.name ~= avatarScreen.LayeredClothingSort,
			roundedCornersFrame = true,
			panelPlacement = "Left"
		}, v21)
	else
		v37 = Roact.createElement("Frame", {
			BackgroundTransparency = 1,
			ZIndex = (not isPortrait or allowAdaptiveScrolling) and 2 or nil,
			[Roact.Change.AbsoluteSize] = self.onNavItemsFrameResized,
			[Roact.Ref] = self.navItemsFrameRef,
			Visible = self.props.isItemFrameVisible
		}, v21)
	end

	v36.ItemsFrame = v37
	local v38

	if defineFastFlag2 then
		v38 = React.createElement("Frame", {
			ref = props2.quickButtonsRef,
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			Visible = props2.isQuickButtonsVisible,
			SelectionGroup = true,
			ZIndex = fFlagAXFixControlBarSubMenuOverlap and 3 or nil
		}, v32)
	elseif props2.isQuickButtonsVisible then
		v38 = React.createElement("Frame", {
			ref = props2.quickButtonsRef,
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			ZIndex = fFlagAXFixControlBarSubMenuOverlap and 3 or nil
		}, v32)
	end

	v36.OverlayedUI = v38

	local v39 = if v11 then Roact.createElement(module24, {
		globalGuiInset = globalGuiInset
	}) else nil
	v36.BottomInsetBackground = v39
	local v40

	if not v33 then
		local createElement3 = Roact.createElement
		local v42 = {
			bottomBarRef = props2.multiTryOnBottomBarRef,
			NextSelectionLeft = props2.namedRefs[props2.avatarRoute.opaque.name .. module15.ItemsList],
			Visible = props2.isOpaqueRouteMatchingCurrentRoute and v18,
			isConsoleWithGamepad = self:isConsoleWithGamepad(),
			itemDetailsPeekViewRefs = props2.itemDetailsPeekViewRefs,
			onAbsoluteSizeChanged = self.onBottomBarAbsoluteSizeChanged,
			footerVisibilityBinding = 0
		}

		local v43 = if fFlagStackedBottomNavMarketplaceCTA then self.ctaBottomNavOffsetBinding else nil
		v42.footerVisibilityBinding = v43
		v40 = createElement3(module32, v42)
	end

	v36.MultiTryOnBottomBar = v40
	local v41

	if props2.isOpaqueRouteMatchingCurrentRoute and v33 then
		local createElement3 = React.createElement
		local v43 = {
			ref = props2.multiTryOnBottomBarRef,
			onAbsoluteSizeChanged = self.onBottomBarAbsoluteSizeChanged,
			Visible = v18,
			footerVisibilityBinding = 0
		}

		local v44 = if fFlagStackedBottomNavMarketplaceCTA then self.ctaBottomNavOffsetBinding else nil
		v43.footerVisibilityBinding = v44
		v41 = createElement3(checkoutActionBarContainer, v43)
	end

	v36.CheckoutActionBar = v41

	local v42 = if v6 and not self.props.isSpatial then Roact.createElement(
		"Frame",
		{ BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = -2 },
		{ SceneInteractionFrame = Roact.createElement(module19) }
	) else nil
	v36.FullSceneInteractionFrame = v42
	local v43

	if fFlagAXResetAvatarButtonExposureLogging then
		v43 = Roact.createElement(module31, {
			ixpTests = {},
			flagIXPTestLayers = { if fFlagAXResetAvatarButtonExposureLogging then appUserLayers.AvatarExperienceUAAllViews else nil }
		})
	end

	v36.OnFocusExperimentExposureLogger = v43
	return createElement2("Frame", v35, v36)
end

function extended:render()
	return withStyle(function(p2)
		return Roact.createElement(module17, nil, {
			AvatarExperienceView = self:renderWithStyle(p2)
		})
	end)
end

function extended:didUpdate(data)
	local props = self.props
	local isUIFullView = props.isUIFullView
	local sceneShowing = self.state.sceneShowing

	if not (isUIFullView or sceneShowing) then
		self:setState({ sceneShowing = true })
	end

	local isPortrait = data.isPortrait
	local isPortrait2 = props.isPortrait

	if isPortrait2 ~= isPortrait then
		if isPortrait2 and isUIFullView then
			self:setState({ sceneShowing = false })
		elseif not isPortrait and isUIFullView then
			self:setState({ sceneShowing = true })
		end

		self:instantResize()
	end

	if props.isDisabled then
		self:instantResize()
	end

	if props.screenSize ~= data.screenSize then
		self:instantResize()
	end

	if props.topBarHeight ~= data.topBarHeight then
		self:instantResize()
	end

	local sceneSize, v11 = self:calculateSceneSize()

	if sceneSize ~= self.state.animatedValues.height or v11 ~= self.state.animatedValues.width then
		self:setState({
			animatedValues = { height = sceneSize, width = v11 }
		})
	end
end

function extended:didMount()
	self:instantResize()

	local sceneSize, v11 = self:calculateSceneSize()

	self:setState({
		animatedValues = { height = sceneSize, width = v11 }
	})
end

local v11 = module26((RoactRodux.connect(mapStateToProps, nil)(extended)))

local v12 = module9((module22((RoactNavigation.withNavigation(v11)))))

local v13 = module36.connectTestVariables({
	universalAppCameraEnabled = module42.EnabledForUser
})(v12)

local function selectTryingOnItems(p2): boolean
	return not Cryo.isEmpty(p2.AvatarExperience.AvatarScene.OutfitTryOn.TryOnItems)
end

return Roact.forwardRef(function(p2, p3)
	local v14 = useNavigation()
	local v15 = useTokens()
	local timeoutStatusStore = getTimeoutStatusStore(false)
	local v16 = if timeoutStatusStore then useSignalState(timeoutStatusStore.getIsTimedOut) else nil
	local v17

	if fFlagAXAvatarMomentsCreation then
		v17 = useSignalState(v7(false).getCanCreateAvatarMoments)
	end

	local v18 = if module39 then Responsive.useIsSpatial() else nil
	local v19 = if module39 then Responsive.usePreferredInput() else nil
	local v20 = if module38() then useSelector(selectTryingOnItems, getUseSelectorDeepEquals()) else nil

	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)
	local quickButtonsRef = p2.quickButtonsRef or ref2
	local v21 = useAvatarRoute()
	local routeName = if v14 and v14.state then v14.state.routeName else nil
	local name = v21.opaque.name
	local name2 = v21.current.name
	local v22 = not defineFastFlag5 or v21.isVisible

	if v22 then
		v22 = routeName == name and not set[name2]
	end

	local v23 = useSelector(selectQuickItemsVisible)

	if defineFastFlag5 then
		v23 = v21.isVisible and v23
	end

	local v24 = routeName == name2
	useFocusNavigableSurfaceRegistryConnection(
		ref.current,
		focusNavigableSurfaceIdentifierEnum.SubRouterView,
		v22
	)

	useFocusNavigableSurfaceRegistryConnection(
		quickButtonsRef.current,
		focusNavigableSurfaceIdentifierEnum.Auxiliary,
		v23
	)
	local v25 = routeName and routeName == name2

	if fFlagAXModeratedItemsFlow then
		local v26 = useDispatch()
		local v27 = useAvatarSaveContext()

		useEffectOnMount(function()
			v26(module41(v14, v27.trySaveAvatar))
		end)
	end

	local v26 = useSignalState(module16.GetDisplayStore().getDeviceSafePadding)

	return Roact.createElement(v13, Cryo.Dictionary.join(p2, {
		forwardRef = p3,
		tokens = v15,
		isSpatial = v18,
		navigation = v14,
		preferredInput = v19,
		isTryingOnItems = v20,
		controlBarFocusAnimation = nil,
		itemFrameRef = ref,
		quickButtonsRef = quickButtonsRef,
		isQuickButtonsVisible = v23,
		isOpaqueRouteMatchingCurrentRoute = v25,
		isItemFrameVisible = v22,
		isTimedOut = v16,
		canCreateAvatarMoments = v17,
		deviceSafePadding = v26
	}))
end)
