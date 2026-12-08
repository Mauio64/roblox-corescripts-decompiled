local module = require("@luauforge/bundled/iGj")
local setCentralOverlay = require("@luauforge/bundled/iGk").Actions.SetCentralOverlay
local centralOverlayType = require("@luauforge/bundled/iGl").CentralOverlayType
local useDispatch = require("@luauforge/bundled/iGm").Hooks.RoactRodux.useDispatch
local useRoactService = require("@luauforge/bundled/iGn").useRoactService
local appEventIngestService = require("@luauforge/bundled/iGo").AppEventIngestService
local useGamepadDisconnectOverlayEffect = require("@luauforge/bundled/iGp").Gamepad.useGamepadDisconnectOverlayEffect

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
