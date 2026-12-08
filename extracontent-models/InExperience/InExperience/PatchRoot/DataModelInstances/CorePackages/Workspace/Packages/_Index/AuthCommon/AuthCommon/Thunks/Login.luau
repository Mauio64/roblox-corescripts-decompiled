local AuthCommon = script:FindFirstAncestor("AuthCommon")

local LoginByEmail = require(AuthCommon.Thunks.LoginByEmail)
local LoginByPhone = require(AuthCommon.Thunks.LoginByPhone)
local LoginByUsername = require(AuthCommon.Thunks.LoginByUsername)

local isStringEmail = require(AuthCommon.Utils.isStringEmail)
local isStringPhone = require(AuthCommon.Utils.isStringPhone)

local FFlagEnableCrossDeviceMagicSignIn = require(AuthCommon.Parent.SharedFlags.FFlagEnableCrossDeviceMagicSignIn)

local AppCommonLib = require(AuthCommon.Parent.AppCommonLib)
local v = not AppCommonLib.isTenFootInterface() or FFlagEnableCrossDeviceMagicSignIn

return function(p, p2, p3, p4, p5, p6, p7, p8, p9, flag: boolean?)
	return function(object)
		if isStringEmail(p2) and not p9 and v then
			return object:dispatch(LoginByEmail(p, p2, p3, p4, p5, p6, p7, p8, flag))
		end

		if isStringPhone(p2) and not p9 and v then
			return object:dispatch(LoginByPhone(p, p2, p3, p4, p5, p6, p7, p8, flag))
		end

		return object:dispatch(LoginByUsername(p, p2, p3, p4, p5, p6, p7))
	end
end
