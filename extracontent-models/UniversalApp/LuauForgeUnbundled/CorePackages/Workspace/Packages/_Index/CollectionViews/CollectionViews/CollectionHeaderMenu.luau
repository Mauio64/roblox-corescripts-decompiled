local GuiService = game:GetService("GuiService")
local HttpService = game:GetService("HttpService")

local React = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/React")
local AppBlox = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/AppBlox")
require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/Foundation")
local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/FocusNavigationUtils")
local InputHandlers = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/InputHandlers")
local ReactFocusNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/ReactFocusNavigation")
local Responsive = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/Responsive")

local fFlagLuaAppCollectionHeaderMenuFocusFix = require("@game/CorePackages/Workspace/Packages/_Workspace/CollectionViews/SharedFlags").FFlagLuaAppCollectionHeaderMenuFocusFix

local navigateBack = FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack
local navigateBacks = {
	[Enum.KeyCode.ButtonB] = navigateBack,
	[Enum.KeyCode.Escape] = navigateBack
}

local function useMenuKey()
	return (React.useState(function()
		return `collection-header-menu-{HttpService:GenerateGUID(false)}`
	end))
end

local function useMenuFocusNavigation(p2)
	local setState, state, v5

	if fFlagLuaAppCollectionHeaderMenuFocusFix then
		setState = nil
		state = nil
		v5 = nil
	else
		state, setState = React.useState(nil)
		v5 = Responsive.useLastInput()
	end

	local v6 = React.useCallback(function()
		AppBlox.getOverflowMenuSignalStore().closeMenu(p2)
	end, { p2 })

	React.useEffect(function()
		return v6
	end, { v6 })

	local v7 = ReactFocusNavigation.useEventMap(navigateBacks)
	local v8 = React.useMemo(function()
		local onRelease = InputHandlers.onRelease
		local v12

		if fFlagLuaAppCollectionHeaderMenuFocusFix then
			v12 = function(object)
				object:cancel()
				v6()
			end
		else
			v12 = v6
		end

		return {
			[navigateBack] = { handler = onRelease(v12) }
		}
	end, { v6 })
	local v9 = ReactFocusNavigation.useEventHandlerMap(v8, v7)

	if not fFlagLuaAppCollectionHeaderMenuFocusFix then
		React.useEffect(function()
			if state and v5 == Responsive.Input.Directional then
				GuiService:Select(state)
			end
		end, { state, v5 })

		React.useEffect(function()
			if not state then
				return nil
			end

			local flag = false
			local function onSelectionChanged()
				local selectedCoreObject = GuiService.SelectedCoreObject

				if selectedCoreObject and selectedCoreObject:IsDescendantOf(state) then
					flag = true
				elseif flag then
					v6()
				end
			end

			local selectedCoreObject = GuiService.SelectedCoreObject

			if selectedCoreObject and selectedCoreObject:IsDescendantOf(state) then
				flag = true
			elseif flag then
				v6()
			end

			local selectedCoreObjectChangedConnection = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(onSelectionChanged)
			return function()
				selectedCoreObjectChangedConnection:Disconnect()
			end
		end, { state, v6 })
	end

	return React.useCallback(function(p3)
		if type(v9) == "function" then
			v9(p3)
		end

		if not fFlagLuaAppCollectionHeaderMenuFocusFix then
			setState(p3)
		end
	end, { v9 })
end

local function CollectionHeaderMenu(p2)
	local v5 = React.useState(function()
		return `collection-header-menu-{HttpService:GenerateGUID(false)}`
	end)

	local v6 = useMenuFocusNavigation(v5)

	return React.createElement(AppBlox.OverflowMenu, {
		anchorPoint = p2.anchorPoint,
		menuKey = v5,
		menuItems = p2.menuItems,
		setFocusRef = v6,
		hasOverflowButton = true,
		shouldShowAnchor = true,
		buttonTag = "auto-xy"
	})
end

return React.memo(CollectionHeaderMenu)
