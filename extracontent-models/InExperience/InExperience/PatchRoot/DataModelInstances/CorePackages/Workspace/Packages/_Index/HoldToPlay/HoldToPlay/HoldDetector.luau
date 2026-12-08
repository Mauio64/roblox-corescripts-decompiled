local HoldToPlay = script:FindFirstAncestor("HoldToPlay")
local parent = HoldToPlay.Parent

local React = require(parent.React)
local GuiObjectUtils = require(parent.GuiObjectUtils)
local useSelected = GuiObjectUtils.useSelected
local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local ReactFocusNavigation = require(parent.ReactFocusNavigation)
local AppShortcutBar = require(parent.AppShortcutBar)
local AppShortcutBarContext = AppShortcutBar.AppShortcutBarContext
local useButtonHold = FocusNavigationUtils.useButtonHold
local ButtonHoldStateEnum = FocusNavigationUtils.ButtonHoldStateEnum
local Constants = require(HoldToPlay.Constants)

local function HoldDetectorForSelectedObject(data): nil
	local state, setState = React.useState(nil)

	local state2, setState2 = React.useState(nil)
	local v = state or data.keyCode

	local v2 = state2 or data.focusNavigationEventName

	local ref = React.useRef(false)
	local ref2 = React.useRef(false)

	local v3 = useButtonHold(Constants.SIGNAL_HOLD_INTENT_SECONDS, Constants.SIGNAL_HOLD_COMPLETE_SECONDS, true)
	local v4 = AppShortcutBarContext.useDispatchButtonHoldStarted()
	local v5 = AppShortcutBarContext.useDispatchButtonHoldEnded()

	local v6 = v3.holdState == ButtonHoldStateEnum.HOLDING
		or v3.holdState == ButtonHoldStateEnum.JUST_PRESSED
		or v3.holdState == ButtonHoldStateEnum.COMPLETED

	local v7 = v3.holdState == ButtonHoldStateEnum.HOLDING or v3.holdState == ButtonHoldStateEnum.COMPLETED

	local disableRegularActionOnHoldIntent = data.disableRegularActionOnHoldIntent == true

	local useEffect = React.useEffect
	local function fn()
		if disableRegularActionOnHoldIntent then
			if data.setDisabledForHold then
				data.setDisabledForHold(v7)
			end
		elseif not v6 and data.setDisabledForHold then
			data.setDisabledForHold(false)
		end

		return function()
			if data.setDisabledForHold and not (disableRegularActionOnHoldIntent and v7) then
				data.setDisabledForHold(false)
			end
		end
	end

	local setDisabledForHold = data.setDisabledForHold
	local v8 = if disableRegularActionOnHoldIntent then v7 else false
	useEffect(fn, { v6, setDisabledForHold, v8 })

	React.useEffect(function()
		if ref.current or not v6 then
			if ref.current and not v6 then
				if v2 then
					v5(v2)
				end

				setState(nil)
				setState2(nil)

				ref.current = false

				if ref2.current then
					ref2.current = false
				end
			end
		else
			ref.current = true

			if data.focusNavigationEventName then
				v4(data.focusNavigationEventName, v3.holdProgress)
			end

			setState(data.keyCode)
			setState2(data.focusNavigationEventName)
		end
	end, { v6, v3.holdProgress, v4, v5, data.focusNavigationEventName, data.keyCode, v2, v })
	local v9

	if v3.holdState == ButtonHoldStateEnum.COMPLETED then
		v9 = ref2.current == false
	else
		v9 = false
	end

	React.useEffect(function()
		if v9 and data.onHoldDetected then
			ref2.current = true

			if data.setDisabledForHold and not disableRegularActionOnHoldIntent then
				data.setDisabledForHold(true)
			end

			data.onHoldDetected(data.guiObject)
		end
	end, {
		v9,
		data.onHoldDetected,
		data.guiObject,
		data.setDisabledForHold,
		disableRegularActionOnHoldIntent
	})

	local v10 = React.useMemo(function()
		if v and v2 then
			return { [v] = v2 }
		end

		return {}
	end, { v, v2 })

	local v11 = React.useMemo(function()
		if v2 then
			return {
				[v2] = { handler = v3.eventHandler }
			}
		end

		return {}
	end, { v3.eventHandler, v2 })

	local v12 = ReactFocusNavigation.useEventMap(v10)

	local v13 = ReactFocusNavigation.useEventHandlerMap(v11, v12)

	React.useEffect(function()
		if v13 then
			v13(data.guiObject)
		end

		return function()
			v13(nil)
		end
	end, { v13, data.guiObject })

	return nil
end

local function HoldDetector(p)
	if useSelected({ current = p.guiObject }) then
		return React.createElement(HoldDetectorForSelectedObject, p)
	end

	return nil
end

return React.memo(HoldDetector)
