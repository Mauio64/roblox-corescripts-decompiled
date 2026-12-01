local module = require("@luauforge/bundled/iyf")
local setCentralOverlay = require("@luauforge/bundled/iyg").Actions.SetCentralOverlay
local centralOverlayType = require("@luauforge/bundled/iyh").CentralOverlayType
local useDispatch = require("@luauforge/bundled/iyi").Hooks.RoactRodux.useDispatch
local useRoactService = require("@luauforge/bundled/iyj").useRoactService
local appEventIngestService = require("@luauforge/bundled/iyk").AppEventIngestService
local useGamepadDisconnectOverlayEffect = require("@luauforge/bundled/iyl").Gamepad.useGamepadDisconnectOverlayEffect

local function AppGamepadDisconnectHandler(): nil
	local v5 = useDispatch()
	useGamepadDisconnectOverlayEffect(module.useCallback(function()
		v5(setCentralOverlay(centralOverlayType.GamepadDisconnected))
	end, { v5 }), module.useCallback(function()
		v5(setCentralOverlay())
	end, { v5 }), useRoactService(appEventIngestService), "InApp")
	return nil
end

return AppGamepadDisconnectHandler
