local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local UserInputService = game:GetService("UserInputService")

local InputHandlers = require(parent.InputHandlers)
local React = require(parent.React)
local ReactFocusNavigation = require(parent.ReactFocusNavigation)
local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useDescendantHasFocus = FocusNavigationUtils.useDescendantHasFocus
local useAutoFocus = FocusNavigationUtils.useAutoFocus
local useLastInputMode = FocusNavigationUtils.useLastInputMode

local Constants = require(script.Parent.Constants)
require(script.Parent.Types)
local pagerNavigation = require(script.Parent.pagerNavigation)
local FFlagMomentsContextualMenuFocusNavigation = require(Moments.Flags.FFlagMomentsContextualMenuFocusNavigation)

local PREVIOUS_EVENT = pagerNavigation.PREVIOUS_EVENT
local NEXT_EVENT = pagerNavigation.NEXT_EVENT
local KEYBOARD_KEY_EVENTS = pagerNavigation.KEYBOARD_KEY_EVENTS

local function isBlockingOverlay(ancestor, instance): boolean
	if ancestor == nil then
		return false
	end

	return instance == nil or ancestor ~= instance and not instance:IsDescendantOf(ancestor)
end

local function useHasBlockingOverlaySurface(state)
	local useRegistryEntry = FocusNavigationUtils.FocusNavigableSurfaceRegistry.useRegistryEntry
	local v = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.ModerationOverlay)
	local v2 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.CentralOverlay)
	local v3 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.ContextualMenu)
	local v4 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.PopUp)
	local v5 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.PeekView)
	local v6

	if v == nil then
		v6 = false
	elseif state == nil then
		v6 = true
	elseif v == state then
		v6 = false
	else
		v6 = not state:IsDescendantOf(v)
	end

	if v6 then
		return v6
	end

	if v2 == nil then
		v6 = false
	elseif state == nil then
		v6 = true
	elseif v2 == state then
		v6 = false
	else
		v6 = not state:IsDescendantOf(v2)
	end

	if v6 then
		return v6
	end

	if v3 == nil then
		v6 = false
	elseif state == nil then
		v6 = true
	elseif v3 == state then
		v6 = false
	else
		v6 = not state:IsDescendantOf(v3)
	end

	if v6 then
		return v6
	end

	if v4 == nil then
		v6 = false
	elseif state == nil then
		v6 = true
	elseif v4 == state then
		v6 = false
	else
		v6 = not state:IsDescendantOf(v4)
	end

	return v6 or v5 ~= nil and (state == nil or v5 ~= state and not state:IsDescendantOf(v5))
end

local function usePagerInputNavigation(data)
	local active = data.active
	local keyboardNavigation = data.keyboardNavigation

	local ref = React.useRef(data.goNext)
	ref.current = data.goNext
	local ref2 = React.useRef(data.goPrevious)
	ref2.current = data.goPrevious

	local state, setState = React.useState(nil)
	local v = useDescendantHasFocus(state)
	local v2

	if FFlagMomentsContextualMenuFocusNavigation then
		v2 = useHasBlockingOverlaySurface(state)
	else
		v2 = false
	end

	local v3 = useAutoFocus({ state }, 0.1)

	local v4 = useLastInputMode() == "Focus"
	local v5

	if active then
		if state == nil then
			v5 = false
		else
			v5 = not v and v4 and not (FFlagMomentsContextualMenuFocusNavigation and v2)
		end
	else
		v5 = active
	end

	React.useEffect(function()
		local v6

		if v5 then
			v6 = v3()
		else
			v6 = nil
		end

		return function()
			if v6 then
				v6.cancel()
			end
		end
	end, { v5, v3 })

	local v6 = React.useMemo(function()
		return pagerNavigation.buildEventMap(active, keyboardNavigation)
	end, { active, keyboardNavigation })

	local v7 = React.useMemo(function()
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

	local v8 = ReactFocusNavigation.useEventMap(v6)
	local v9 = ReactFocusNavigation.useEventHandlerMap(v7, v8)

	React.useEffect(function()
		if active and v then
			local v10 = 0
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

				if now - v10 < Constants.THUMBSTICK_COOLDOWN_SECONDS then
					return
				end

				v10 = now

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
	end, { active, v })

	React.useEffect(function()
		if not active or keyboardNavigation ~= "global" or FFlagMomentsContextualMenuFocusNavigation and v2 then
			return
		end

		local inputBeganConnection = UserInputService.InputBegan:Connect(function(input, gameProcessed: boolean)
			if gameProcessed then
				return
			end

			local v10 = KEYBOARD_KEY_EVENTS[input.KeyCode]

			if v10 == PREVIOUS_EVENT then
				ref2.current()
			elseif v10 == NEXT_EVENT then
				ref.current()
			end
		end)
		return function()
			inputBeganConnection:Disconnect()
		end
	end, { active, keyboardNavigation, v2 })

	return React.useCallback(function(p)
		v9(p)
		setState(p)
	end, { v9 })
end

return usePagerInputNavigation
