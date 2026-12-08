local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local RoactGamepad = require(CorePackages.Packages.RoactGamepad)
local module = require("@luauforge/bundled/fNp")
local AvatarExperienceCommon = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")
require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation")
local module3 = require("@luauforge/bundled/fRd")
local deviceOrientationMode = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePromptLite/RobloxAppEnums").DeviceOrientationMode
local useSelector = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useSelector

local module4 = require("@luauforge/bundled/hkg")
local module5 = require("@luauforge/bundled/haO")

local module6 = require("@luauforge/bundled/him")

local module7 = require("@luauforge/bundled/haD")
local module8 = require("@luauforge/bundled/hkr")

local focusable = RoactGamepad.Focusable
local inventorySearchLandingPage = module.Features.InventorySearchLandingPage
local useAvatarEditorStores = module3.Context.useAvatarEditorStores
local getUseSelectorDeepEquals = AvatarExperienceCommon.Utils.getUseSelectorDeepEquals

local function InventorySearchLandingPage(p2)
	local inventorySearchStore = useAvatarEditorStores().inventorySearchStore

	local v5 = useSelector(function(p3)
		return p3.TopBar.statusBarHeight
	end, getUseSelectorDeepEquals())
	local v6 = useSelector(function(p3)
		return p3.DeviceOrientation
	end, getUseSelectorDeepEquals())
	local v7 = useSelector(module5, getUseSelectorDeepEquals())

	local v8 = React.useCallback(function(p3)
		if inventorySearchStore then
			inventorySearchStore.setQuery(p3)
		end

		p2.navigation.goBack()
	end, { inventorySearchStore, p2.navigation })

	local v9 = React.useCallback(function()
		p2.navigation.goBack()
	end, { p2.navigation })

	local useViewModel = inventorySearchLandingPage.useViewModel
	local v11 = if inventorySearchStore then inventorySearchStore.getQuery(false) else nil
	local v12 = useViewModel({
		initialQuery = v11,
		statusBarHeight = v5,
		onSubmitQuery = v8,
		onCancel = v9
	})

	return React.createElement(
		focusable.Frame,
		{
			defaultChild = v12.searchBarRef,
			restorePreviousChildFocus = true,
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1)
		},
		{
			AvatarExperienceView = React.createElement(module4, {
				defaultChildRef = v12.searchBarRef,
				avatarRoute = p2.avatarRoute,
				allowAdaptiveScrolling = false,
				isSceneFullView = false,
				isUIFullView = v6 == deviceOrientationMode.Portrait,
				NextSelectionDown = v12.searchBarRef,
				showMultiTryOnBottomBar = false,
				showRobuxBalance = if module8 then not v7 else nil
			}, {
				InventorySearchLandingPage = React.createElement(inventorySearchLandingPage.View, v12)
			})
		}
	)
end

return module7(module6(InventorySearchLandingPage))
