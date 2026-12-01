local GuiService = game:GetService("GuiService")
local HttpService = game:GetService("HttpService")

local parent = script:FindFirstAncestor("CollectionViews").Parent

local React = require(parent.React)
local AppBlox = require(parent.AppBlox)
require(parent.Foundation)
local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local InputHandlers = require(parent.InputHandlers)
local ReactFocusNavigation = require(parent.ReactFocusNavigation)
local Responsive = require(parent.Responsive)

local SharedFlags = require(parent.SharedFlags)
local FFlagLuaAppCollectionHeaderMenuFocusFix = SharedFlags.FFlagLuaAppCollectionHeaderMenuFocusFix

local NavigateBack = FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack
local navigateBacks = {
	[Enum.KeyCode.ButtonB] = NavigateBack,
	[Enum.KeyCode.Escape] = NavigateBack
}

local function useMenuKey()
	return (React.useState(function()
		return `collection-header-menu-{HttpService:GenerateGUID(false)}`
	end))
end

local function useMenuFocusNavigation(p: string)
	local setState, state, v

	if FFlagLuaAppCollectionHeaderMenuFocusFix then
		setState = nil
		state = nil
		v = nil
	else
		state, setState = React.useState(nil)
		v = Responsive.useLastInput()
	end

	local v2 = React.useCallback(function()
		AppBlox.getOverflowMenuSignalStore().closeMenu(p)
	end, { p })

	React.useEffect(function()
		return v2
	end, { v2 })

	local v3 = ReactFocusNavigation.useEventMap(navigateBacks)
	local v4 = React.useMemo(function()
		local onRelease = InputHandlers.onRelease
		local v4

		if FFlagLuaAppCollectionHeaderMenuFocusFix then
			v4 = function(object)
				object:cancel()
				v2()
			end
		else
			v4 = v2
		end

		return {
			[NavigateBack] = { handler = onRelease(v4) }
		}
	end, { v2 })
	local v5 = ReactFocusNavigation.useEventHandlerMap(v4, v3)

	if not FFlagLuaAppCollectionHeaderMenuFocusFix then
		React.useEffect(function()
			if state and v == Responsive.Input.Directional then
				GuiService:Select(state)
			end
		end, { state, v })

		React.useEffect(function()
			if not state then
				return nil
			end

			local flag = false
			local function onSelectionChanged() -- 1 equivalent call inferred from this helper
				local selectedCoreObject = GuiService.SelectedCoreObject

				if selectedCoreObject and selectedCoreObject:IsDescendantOf(state) then
					flag = true
				elseif flag then
					v2()
				end
			end

			onSelectionChanged() -- inferred equivalent call
			local selectedCoreObjectChangedConnection = GuiService:GetPropertyChangedSignal("SelectedCoreObject"):Connect(onSelectionChanged)
			return function()
				selectedCoreObjectChangedConnection:Disconnect()
			end
		end, { state, v2 })
	end

	return React.useCallback(function(p2)
		if type(v5) == "function" then
			v5(p2)
		end

		if not FFlagLuaAppCollectionHeaderMenuFocusFix then
			setState(p2)
		end
	end, { v5 })
end

local function CollectionHeaderMenu(p)
	local menuKey = React.useState(function()
		return `collection-header-menu-{HttpService:GenerateGUID(false)}`
	end)

	local setFocusRef = useMenuFocusNavigation(menuKey)

	return React.createElement(AppBlox.OverflowMenu, {
		anchorPoint = p.anchorPoint,
		menuKey = menuKey,
		menuItems = p.menuItems,
		setFocusRef = setFocusRef,
		hasOverflowButton = true,
		shouldShowAnchor = true,
		buttonTag = "auto-xy"
	})
end

return React.memo(CollectionHeaderMenu)
