local parent = script.Parent.Parent
local parent2 = parent.Parent

local React = require(parent2.React)
local Foundation = require(parent2.Foundation)
local InputTypesEnum = require(parent.Enums.InputTypesEnum)
local Responsive = require(parent2.Responsive)
local KeyboardHelpPage = require(parent.Components.Keyboard.KeyboardHelpPage)
local GamepadHelpPage = require(parent.Components.Gamepad.GamepadHelpPage)
local TouchHelpPage = require(parent.Components.Touch.TouchHelpPage)
local CCLTouchHelpPageContainer = require(parent.Components.Touch.CCLTouchHelpPage.CCLTouchHelpPageContainer)
local HelpPageInteractionLogger = require(parent.Components.HelpPageInteractionLogger)
local FFlagHelpPageCCL = require(parent.Flags.FFlagHelpPageCCL)
local HelpPageTelemetry = require(parent.Telemetry.HelpPageTelemetry)
local RobloxAppHooks = require(parent2.RobloxAppHooks)
require(parent2.RobloxAppEnums)

local View = Foundation.View
local useDeviceOrientation = RobloxAppHooks.useDeviceOrientation

local function HelpPageContainer()
	local v = Responsive.useLastInput()
	local v2 = Responsive.useIsSpatial()
	local v3 = Responsive.usePreferredInput()
	local v4

	if v2 then
		v4 = InputTypesEnum.InputType.SPATIAL_GAMEPAD
	else
		if v ~= nil then
			v3 = v
		end

		if v3 == Responsive.Input.Pointer then
			v4 = InputTypesEnum.InputType.KEYBOARD
		elseif v3 == Responsive.Input.Directional then
			v4 = InputTypesEnum.InputType.GAMEPAD
		elseif v3 == Responsive.Input.Touch then
			v4 = InputTypesEnum.InputType.TOUCH
		else
			v4 = InputTypesEnum.InputType.KEYBOARD
		end
	end

	if not FFlagHelpPageCCL then
		local orientation = useDeviceOrientation()

		React.useEffect(function()
			HelpPageTelemetry.default:logHelpPageInteraction("Help_Interaction", {
				orientation = orientation,
				last_input_type = v4
			})
		end, { orientation, v4 })
	end

	local page

	if v4 == InputTypesEnum.InputType.KEYBOARD then
		page = React.createElement(KeyboardHelpPage)
	elseif v4 == InputTypesEnum.InputType.GAMEPAD or v4 == InputTypesEnum.InputType.SPATIAL_GAMEPAD then
		page = React.createElement(GamepadHelpPage, {
			isSpatial = v4 == InputTypesEnum.InputType.SPATIAL_GAMEPAD
		})
	elseif v4 == InputTypesEnum.InputType.TOUCH then
		if FFlagHelpPageCCL then
			page = React.createElement(CCLTouchHelpPageContainer)
		else
			page = React.createElement(TouchHelpPage)
		end
	else
		page = React.createElement(View)
	end

	local createElement = React.createElement
	local fragment = React.Fragment
	local telemetry

	if FFlagHelpPageCCL then
		telemetry = React.createElement(HelpPageInteractionLogger, { lastInputType = v4 })
	end

	return createElement(fragment, nil, { Telemetry = telemetry, Page = page })
end

return React.memo(HelpPageContainer)
