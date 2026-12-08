local module = require("@luauforge/deferred/eGc")
local useDispatch = require("@luauforge/deferred/eHi").Hooks.RoactRodux.useDispatch
local useNavigation = require("@luauforge/deferred/eHj").useNavigation
local openGameDetails = require("@luauforge/deferred/eHk").OpenGameDetails
local useRoactService = require("@luauforge/deferred/eHl").useRoactService
local roactNetworking = require("@luauforge/deferred/eHm").RoactNetworking

local fFlagLuaAppSduiEdpEnabled = require("@luauforge/deferred/eGT").FFlagLuaAppSduiEdpEnabled

local module2 = require("@luauforge/deferred/eHn")

local function useOpenExperienceDetails()
	local v5 = useDispatch()
	local v6 = useNavigation()

	local v7 = if fFlagLuaAppSduiEdpEnabled then useRoactService(roactNetworking) else nil

	local function fn(p2)
		if p2 == nil or p2 == 0 then
			return
		end

		v5(openGameDetails(
			p2,
			v6,
			{ referralSource = module2.ReferralSource },
			if fFlagLuaAppSduiEdpEnabled then v7 else nil
		))
	end

	return module.useCallback(fn, { v5, v6, if fFlagLuaAppSduiEdpEnabled then v7 else nil })
end

return useOpenExperienceDetails
