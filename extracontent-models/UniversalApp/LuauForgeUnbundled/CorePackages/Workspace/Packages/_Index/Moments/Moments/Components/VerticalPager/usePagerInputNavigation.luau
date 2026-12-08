local UserInputService = game:GetService("UserInputService")

local InputHandlers = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/InputHandlers")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local ReactFocusNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/ReactFocusNavigation")
local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/FocusNavigationUtils")
local focusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useDescendantHasFocus = FocusNavigationUtils.useDescendantHasFocus
local useAutoFocus = FocusNavigationUtils.useAutoFocus
local useLastInputMode = FocusNavigationUtils.useLastInputMode

local Constants = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/VerticalPager/Constants")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/VerticalPager/Types")
local pagerNavigation = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/VerticalPager/pagerNavigation")
local FFlagMomentsContextualMenuFocusNavigation = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsContextualMenuFocusNavigation")

local PREVIOUS_EVENT = pagerNavigation.PREVIOUS_EVENT
local NEXT_EVENT = pagerNavigation.NEXT_EVENT
local KEYBOARD_KEY_EVENTS = pagerNavigation.KEYBOARD_KEY_EVENTS

local function isBlockingOverlay(ancestor, instance): boolean
	if ancestor == nil then
		return false
	end

	if instance == nil then
		return true
	end

	return ancestor ~= instance and not instance:IsDescendantOf(ancestor)
end

local function useHasBlockingOverlaySurface(state)
	local useRegistryEntry = FocusNavigationUtils.FocusNavigableSurfaceRegistry.useRegistryEntry
	local v5 = useRegistryEntry(focusNavigableSurfaceIdentifierEnum.ModerationOverlay)
	local v6 = useRegistryEntry(focusNavigableSurfaceIdentifierEnum.CentralOverlay)
	local v7 = useRegistryEntry(focusNavigableSurfaceIdentifierEnum.ContextualMenu)
	local v8 = useRegistryEntry(focusNavigableSurfaceIdentifierEnum.PopUp)
	local v9 = useRegistryEntry(focusNavigableSurfaceIdentifierEnum.PeekView)
	local v10 = not (v5 == nil) and (state == nil or not (v5 == state) and not state:IsDescendantOf(v5))

	if v10 then
		return v10
	end

	v10 = not (v6 == nil) and (state == nil or not (v6 == state) and not state:IsDescendantOf(v6))

	if v10 then
		return v10
	end

	v10 = not (v7 == nil) and (state == nil or not (v7 == state) and not state:IsDescendantOf(v7))

	if v10 then
		return v10
	end

	v10 = not (v8 == nil) and (state == nil or not (v8 == state) and not state:IsDescendantOf(v8))

	if v10 then
		return v10
	end

	if v9 == nil then
		return false
	end

	if state == nil then
		return true
	end

	v10 = not (v9 == state) and not state:IsDescendantOf(v9)
	return v10
end

local function usePagerInputNavigation(data)
	local active = data.active
	local keyboardNavigation = data.keyboardNavigation

	local ref = React.useRef(data.goNext)
	ref.current = data.goNext
	local ref2 = React.useRef(data.goPrevious)
	ref2.current = data.goPrevious

	local state, setState = React.useState(nil)
	local v5 = useDescendantHasFocus(state)

	local v6 = if FFlagMomentsContextualMenuFocusNavigation then useHasBlockingOverlaySurface(state) else false

	local v7 = useAutoFocus({ state }, 0.1)

	local v8 = useLastInputMode() == "Focus"
	local v9 = if active then not (state == nil) and (not v5 and v8 and not (FFlagMomentsContextualMenuFocusNavigation and v6)) else active

	React.useEffect(function()
		local v10 = if v9 then v7() else nil

		return function()
			if v10 then
				v10.cancel()
			end
		end
	end, { v9, v7 })

	local v10 = React.useMemo(function()
		return pagerNavigation.buildEventMap(active, keyboardNavigation)
	end, { active, keyboardNavigation })

	local v11 = React.useMemo(function()
		return {
			[PREVIOUS_EVENT] = {
				handler = InputHandlers.onRelease(function()
					ref2.current()
				end)
			},
			[NEXT_EVENT] = {
				handler = InputHandlers.onRelease(function()
					ref.current()
				end)
			}
		}
	end, {})

	local v12 = ReactFocusNavigation.useEventMap(v10)
	local v13 = ReactFocusNavigation.useEventHandlerMap(v11, v12)

	React.useEffect(function()
		if active and v5 then
			local v14 = 0
			local inputChangedConnection = UserInputService.InputChanged:Connect(function(input)
				if input.KeyCode ~= Enum.KeyCode.Thumbstick1 then
					return
				end

				local thumbstickDirection = pagerNavigation.thumbstickDirection(
					input.Position.Y,
					Constants.THUMBSTICK_THRESHOLD
				)

				if thumbstickDirection == nil then
					return
				end

				local now = os.clock()

				if now - v14 < Constants.THUMBSTICK_COOLDOWN_SECONDS then
					return
				end

				v14 = now

				if thumbstickDirection == "previous" then
					ref2.current()
				else
					ref.current()
				end
			end)
			return function()
				inputChangedConnection:Disconnect()
			end
		end
	end, { active, v5 })

	React.useEffect(function()
		if not active or keyboardNavigation ~= "global" or FFlagMomentsContextualMenuFocusNavigation and v6 then
			return
		end

		local inputBeganConnection = UserInputService.InputBegan:Connect(function(input, gameProcessed)
			if gameProcessed then
				return
			end

			local v14 = KEYBOARD_KEY_EVENTS[input.KeyCode]

			if v14 == PREVIOUS_EVENT then
				ref2.current()
			elseif v14 == NEXT_EVENT then
				ref.current()
			end
		end)
		return function()
			inputBeganConnection:Disconnect()
		end
	end, { active, keyboardNavigation, v6 })

	return React.useCallback(function(p2)
		v13(p2)
		setState(p2)
	end, { v13 })
end

return usePagerInputNavigation
