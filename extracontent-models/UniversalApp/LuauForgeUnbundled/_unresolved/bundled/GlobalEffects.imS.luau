local module = require("@luauforge/bundled/imT")
local setCentralOverlay = require("@luauforge/bundled/imU").Actions.SetCentralOverlay
local useDispatch = require("@luauforge/bundled/imV").Hooks.RoactRodux.useDispatch
local useRoactService = require("@luauforge/bundled/imW").useRoactService
local centralOverlayType = require("@luauforge/bundled/imX").CentralOverlayType
local module2 = require("@luauforge/bundled/imY")
local module3 = require("@luauforge/bundled/ina")
local useGamepadDisconnectOverlayEffect = require("@luauforge/bundled/ind").Gamepad.useGamepadDisconnectOverlayEffect

local fFlagMoveGamepadDisconnectHandlerToUniversalApp = require("@luauforge/bundled/ine").FFlagMoveGamepadDisconnectHandlerToUniversalApp
local appEventIngestService = require("@luauforge/bundled/inf").AppEventIngestService

local fFlagMoveForceThemeToThemeChangeEventReceiver = require("@luauforge/bundled/ine").FFlagMoveForceThemeToThemeChangeEventReceiver
local defineFastFlag = game:DefineFastFlag("CleanupTenFootUiCursorEffect", false)

local function useAppGamepadDisconnectListener()
	local v5 = useDispatch()

	local v6 = module.useCallback(function()
		v5(setCentralOverlay())
	end, { v5 })

	useGamepadDisconnectOverlayEffect(module.useCallback(function()
		v5(setCentralOverlay(centralOverlayType.GamepadDisconnected))
	end, { v5 }), v6, useRoactService(appEventIngestService), "InApp")
end

local function GlobalEffects(p2)
	if not fFlagMoveForceThemeToThemeChangeEventReceiver then
		module3()
	end

	if not defineFastFlag then
		module2()
	end

	if not fFlagMoveGamepadDisconnectHandlerToUniversalApp then
		useAppGamepadDisconnectListener()
	end

	return module.createElement(module.Fragment, nil, p2.children)
end

return GlobalEffects
