local useCallback = require("@luauforge/deferred/hoe").useCallback
local useDispatch = require("@luauforge/deferred/hor").Hooks.RoactRodux.useDispatch
local useRoactService = require("@luauforge/deferred/hos").useRoactService
local roactNetworking = require("@luauforge/deferred/hot").RoactNetworking
local appGuiService = require("@luauforge/deferred/hot").AppGuiService

local module = require("@luauforge/deferred/hou")
local usePreferredInput = module.usePreferredInput

local logoutReasonNames = require("@luauforge/deferred/hov").Enums.LogoutReasonNames
local consoleDisconnect = require("@luauforge/deferred/hov").Thunks.ConsoleDisconnect

local function useLogout(callback)
	local v5 = useDispatch()
	local v6 = useRoactService(roactNetworking)
	local v7 = useRoactService(appGuiService)
	local v8 = usePreferredInput() == module.Input.Directional

	return (useCallback(function()
		if v8 then
			v5(consoleDisconnect(v6, v7, callback))
		else
			v5(callback(v6, v7, logoutReasonNames.AccountLock))
		end
	end, { v5, v6, v7, callback, v8 }))
end

return useLogout
