local module = require("@luauforge/bundled/ezM")
local module2 = require("@luauforge/bundled/ezN")
local module3 = require("@luauforge/bundled/fRC")

return function(p2, p3)
	return function(object)
		local flag = false
		local fn = nil

		local function answer(callback): boolean
			if flag then
				return false
			end

			flag = true

			if fn then
				fn()
				fn = nil
			end

			callback()
			return true
		end

		local v5 = {
			continueFunc = function()
				local v6 = p2
				local flag2

				if flag then
					flag2 = false
				else
					flag = true

					if fn then
						fn()
						fn = nil
					end

					v6()
					flag2 = true
				end

				if flag2 then
					object:dispatch(module3())
				end
			end
		}

		object:dispatch(module2(module.LeaveRobloxAlert, v5))

		local changedConnection = object.changed:connect(function(p4)
			if p4.CentralOverlay.Arguments ~= v5 then
				if flag then
					return
				end

				flag = true

				if fn then
					fn()
					fn = nil
				end

				p3()
			end
		end)
		fn = function()
			changedConnection:disconnect()
		end
	end
end
