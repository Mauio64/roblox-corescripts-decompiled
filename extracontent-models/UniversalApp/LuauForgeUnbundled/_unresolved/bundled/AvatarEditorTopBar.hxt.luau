local CorePackages = game:GetService("CorePackages")

local AppCommonLib = require("@game/CorePackages/Workspace/Packages/AppCommonLib")
local deviceOrientationMode = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").DeviceOrientationMode
local isVRAppBuild = AppCommonLib.IsVRAppBuild
local module2 = require("@luauforge/bundled/dPm")
local React = require(CorePackages.Packages.React)

local compositionTags = require("@luauforge/bundled/hiI").CompositionTags

local useSelector = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useSelector
local useLocalization = require("@game/CorePackages/Workspace/Packages/Localization").Hooks.useLocalization

local usePrevious = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.usePrevious

local module3 = require("@luauforge/bundled/fMK")
local module4 = require("@luauforge/bundled/fMF")

local v5 = if require("@luauforge/bundled/hxu")() then require("@luauforge/bundled/hxv") else require("@luauforge/bundled/hxx")
local module5 = require("@luauforge/bundled/hxy")
local module6 = require("@luauforge/bundled/hxz")
local module7 = require("@luauforge/bundled/hxA")

local module8 = require("@luauforge/bundled/hio")

local module9 = require("@luauforge/bundled/hxC")

local fFlagAXAvatarSharingEntryPoint = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXAvatarSharingEntryPoint

local fFlagAXEnableInventorySearch = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXEnableInventorySearch
local fFlagAXMeTabTopScrim = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXMeTabTopScrim

local fFlagFlyoutNavigationInMarketplace = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagFlyoutNavigationInMarketplace
local module10 = require("@luauforge/bundled/eai")

local v6 = if fFlagFlyoutNavigationInMarketplace and module10 then require("@luauforge/bundled/hxD") else nil

local v7 = if fFlagAXEnableInventorySearch then require("@luauforge/bundled/hxE") else nil
local inventorySearchTopBar

if fFlagAXEnableInventorySearch then
	inventorySearchTopBar = require("@luauforge/bundled/fRd").Components.InventorySearchTopBar
else
	inventorySearchTopBar = nil
end

local fFlagAXAvatarEditorStoresContext = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags").FFlagAXAvatarEditorStoresContext
local useAvatarEditorStores

if fFlagAXEnableInventorySearch then
	useAvatarEditorStores = require("@luauforge/bundled/fRd").Context.useAvatarEditorStores
else
	useAvatarEditorStores = nil
end

local function selectIsPortrait(p2): boolean
	return p2.DeviceOrientation == deviceOrientationMode.Portrait
end

local function selectIsCurrentUserAllowedToCreateShares(p2)
	return p2.AvatarExperience.Catalog.Metadata.isCurrentUserAllowedToCreateShares
end

local function AvatarEditorTopBar(props)
	local v8 = useSelector(selectIsPortrait)
	local v9 = useSelector(selectIsCurrentUserAllowedToCreateShares)

	local navigation = props.navigation
	local v10 = useLocalization({ title = "Feature.Catalog.Action.Customize" })

	local current = React.useRef(module4()).current
	local showManageOutfitButton = props.showManageOutfitButton
	local inventorySearchStore

	if fFlagAXEnableInventorySearch and fFlagAXAvatarEditorStoresContext then
		inventorySearchStore = useAvatarEditorStores().inventorySearchStore
	else
		inventorySearchStore = nil
	end

	local isInventorySearchActive = if fFlagAXEnableInventorySearch then props.isInventorySearchActive else nil

	local v11 = React.useCallback(function()
		if fFlagAXEnableInventorySearch and isInventorySearchActive and inventorySearchStore then
			inventorySearchStore.clearQuery()
		else
			navigation.navigate(module2.Home)
		end
	end, { navigation, isInventorySearchActive, inventorySearchStore })

	React.useEffect(function()
		if module8(props) then
			current.connect(v11)
		end

		return function()
			current.disconnect()
		end
	end, { props.navigation, props.avatarRoute, current, v11 })

	local v12 = usePrevious(props)
	React.useEffect(function()
		if not v12 then
			return
		end

		if module8(v12) or not module8(props) then
			if module8(v12) and not module8(props) then
				current.disconnect()
			end
		else
			current.connect(v11)
		end
	end, { props.navigation, props.avatarRoute, v12, current })

	local v13 = module5(v11)
	local v14

	if isVRAppBuild() then
		v13 = nil
	else
		if fFlagFlyoutNavigationInMarketplace and module10 then
			v13 = v6
		end

		v14 = v5

		if showManageOutfitButton then
			local v15 = { module6 }
		end
	end

	local v15 = (v9 or module9()) and not fFlagAXAvatarSharingEntryPoint and { module7 } or {}

	if fFlagAXEnableInventorySearch and props.showInventorySearchButton and not isVRAppBuild() then
		if props.isInventorySearchActive then
			v14 = inventorySearchTopBar
			v13 = nil
			v15 = {}
		else
			table.insert(v15, v7)
		end
	end

	return React.createElement(module3.Container, {
		transparentBackground = v8,
		showTopScrim = if fFlagAXMeTabTopScrim then v8 else nil,
		tag = compositionTags.ContentRegion.Header,
		sideMarginOverride = 0,
		hideSiteMessageBanner = v8,
		ref = props.topBarRef,
		NextSelectionDown = props.NextSelectionDown,
		NextSelectionRight = props.NextSelectionRight,
		titleText = v10.title,
		leftItem = v13,
		centerItem = v14,
		rightItems = v15,
		useParentSizeForCenterItem = true
	})
end

return AvatarEditorTopBar
