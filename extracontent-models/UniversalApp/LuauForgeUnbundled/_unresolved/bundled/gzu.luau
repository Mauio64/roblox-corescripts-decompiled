local module = require("@luauforge/bundled/eyT")
local module2 = require("@luauforge/bundled/gxw")
local module3 = require("@luauforge/bundled/gzv")
local module4 = require("@luauforge/bundled/fOK")
local authOperationTiming = module4.Events.authOperationTiming
local eventStreamConstants = module4.EventStreamConstants

game:DefineFastInt("LuaAppSsoAccessCheckTimeoutMs", 3000)

return function(p2)
	return function(object)
		local lastTime = os.clock()

		return module.new(function(callback)
			local flag = false
			local function settle(p3, p4)
				if flag then
					return
				end

				flag = true
				authOperationTiming(
					eventStreamConstants.Context.SsoAccessCheckBeforeRoute,
					math.round((os.clock() - lastTime) * 1000),
					p4
				)

				callback(p3)
			end

			object:dispatch(module3(p2)):andThen(function(p3)
				if p3 == nil or p3.source ~= module2.BirthdayCompliance then
					local birthdayComplianceNotFound = eventStreamConstants.State.BirthdayComplianceNotFound

					if flag then
						return
					end

					flag = true
					authOperationTiming(
						eventStreamConstants.Context.SsoAccessCheckBeforeRoute,
						math.round((os.clock() - lastTime) * 1000),
						birthdayComplianceNotFound
					)

					callback(false)
				else
					local birthdayComplianceFound = eventStreamConstants.State.BirthdayComplianceFound

					if flag then
						return
					end

					flag = true
					authOperationTiming(
						eventStreamConstants.Context.SsoAccessCheckBeforeRoute,
						math.round((os.clock() - lastTime) * 1000),
						birthdayComplianceFound
					)

					callback(true)
				end
			end, function()
				local fetchAccessStatusError = eventStreamConstants.State.FetchAccessStatusError

				if flag then
					return
				end

				flag = true
				authOperationTiming(
					eventStreamConstants.Context.SsoAccessCheckBeforeRoute,
					math.round((os.clock() - lastTime) * 1000),
					fetchAccessStatusError
				)

				callback(false)
			end)

			module.delay(game:GetFastInt("LuaAppSsoAccessCheckTimeoutMs") / 1000):andThen(function()
				local accessCheckTimeout = eventStreamConstants.State.AccessCheckTimeout

				if flag then
					return
				end

				flag = true
				authOperationTiming(
					eventStreamConstants.Context.SsoAccessCheckBeforeRoute,
					math.round((os.clock() - lastTime) * 1000),
					accessCheckTimeout
				)

				callback(false)
			end)
		end)
	end
end
