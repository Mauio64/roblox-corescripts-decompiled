local module = require("@luauforge/bundled/int")
local module2 = require("@luauforge/bundled/imO")
local useSelector = require("@luauforge/bundled/imQ").Hooks.RoactRodux.useSelector
local useSignalState = require("@luauforge/bundled/inu").useSignalState
local loginStatus = require("@luauforge/bundled/inv").LoginStatus

local fFlagUseSignalsForAuthenticationStatus = require("@luauforge/bundled/inw").FFlagUseSignalsForAuthenticationStatus
local getAuthenticationStatusStore

if fFlagUseSignalsForAuthenticationStatus then
	getAuthenticationStatusStore = require("@luauforge/bundled/inx").GetAuthenticationStatusStore
else
	getAuthenticationStatusStore = nil
end

local module3 = require("@luauforge/bundled/imR")
local ThirdPartyUserService = game:GetService("ThirdPartyUserService")
local useProperty = require("@luauforge/bundled/iny").useProperty

local fFlagUseSignalsForStartup = require("@luauforge/bundled/inw").FFlagUseSignalsForStartup

local getStartupStore = if fFlagUseSignalsForStartup then require("@luauforge/bundled/inz").GetStartupStore else nil

local function useInitializeCrossPlaySettings()
	local v5 = module3()

	local v6 = useSelector(function(p2)
		local v7 = {
			authenticationStatus = p2.AuthenticationStatus.status,
			preloading = 0
		}
		local v8 = if not fFlagUseSignalsForStartup then p2.Startup.Preloading else nil
		v7.preloading = v8
		return v7
	end)
	local v7

	if fFlagUseSignalsForAuthenticationStatus then
		v7 = useSignalState(getAuthenticationStatusStore(false).getStatus)
	else
		v7 = v6.authenticationStatus
	end

	local state, setState = module2.useState(false)
	local v8

	if fFlagUseSignalsForStartup then
		v8 = useSignalState(getStartupStore(false).getPreloading)
	else
		v8 = v6.preloading
	end

	local v9 = useProperty(ThirdPartyUserService, "HasActiveUser") and v7 == loginStatus.LOGGED_IN

	module2.useEffect(function()
		if v9 == state then
			return
		end

		if v9 and v8 then
			v5.fetch()
		elseif not v9 then
			v5.reset()
		end

		setState(v9)
	end, { v5, v9, state, v8 })

	module2.useEffect(function()
		local onBecomeActiveConnection = module.OnBecomeActive:connect(function()
			v5.fetch()
		end)

		return function()
			onBecomeActiveConnection:disconnect()
		end
	end, { v5 })
end

return useInitializeCrossPlaySettings
