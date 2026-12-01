local parent = script.Parent.Parent.Parent
local parent2 = parent.Parent

local React = require(parent2.React)

local FocusNavigationUtils = require(parent2.FocusNavigationUtils)
local InputHandlers = require(parent2.InputHandlers)
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local ReactFocusNavigation = require(parent2.ReactFocusNavigation)
local useDefaultFocusBehavior = ReactFocusNavigation.useDefaultFocusBehavior

local FFlagPurchasePromptVLOPUpsellSettingsEntryPoint = require(parent.Flags.FFlagPurchasePromptVLOPUpsellSettingsEntryPoint)

local FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint = require(parent.Flags.FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint)

local function mergeRefs(callback, callback2) -- 2 equivalent calls inferred from this helper
	return function(current)
		if type(callback) == "function" then
			callback(current)
		elseif callback ~= nil then
			callback.current = current
		end

		if type(callback2) == "function" then
			callback2(current)
		elseif callback2 ~= nil then
			callback2.current = current
		end
	end
end

local function useFocusNavigationRefs(p, callback, isFocusable: boolean?)
	local v, v2 = useDefaultFocusBehavior()
	local v3 = {
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
		customEventHandlers = {
			[FocusNavigationEventNameEnum.NavigateBack] = { handler = InputHandlers.onRelease(p) }
		},
		isAutoFocusRoot = true,
		isFocusable = 0
	}

	if not (FFlagPurchasePromptVLOPUpsellSettingsEntryPoint or FFlagPurchasePromptVLOPAppUpsellSettingsEntryPoint) then
		isFocusable = nil
	end

	v3.isFocusable = isFocusable
	local v4 = useFocusRoot(v3)

	local v5 = React.useMemo(function()
		return mergeRefs(v4, v2) -- inferred equivalent call
	end, { v4, v2 })

	local ref = React.useRef(nil)
	local v6 = React.useMemo(function()
		return mergeRefs(ref, v) -- inferred equivalent call
	end, { v })

	local ref2 = React.useRef(false)
	React.useEffect(function()
		local current = ref.current

		if current and not ref2.current then
			ref2.current = true

			if callback then
				callback(current)
			end
		end
	end, { ref.current, callback })

	return v5, v6
end

return useFocusNavigationRefs
