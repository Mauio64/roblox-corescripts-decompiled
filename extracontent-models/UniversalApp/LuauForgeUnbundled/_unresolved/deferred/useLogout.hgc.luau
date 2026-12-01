local useCallback = require("@luauforge/deferred/hfQ").useCallback
local useDispatch = require("@luauforge/deferred/hgd").Hooks.RoactRodux.useDispatch
local useRoactService = require("@luauforge/deferred/hge").useRoactService
local roactNetworking = require("@luauforge/deferred/hgf").RoactNetworking
local appGuiService = require("@luauforge/deferred/hgf").AppGuiService

local module = require("@luauforge/deferred/hgg")
local usePreferredInput = module.usePreferredInput

local logoutReasonNames = require("@luauforge/deferred/hgh").Enums.LogoutReasonNames
local consoleDisconnect = require("@luauforge/deferred/hgh").Thunks.ConsoleDisconnect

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
