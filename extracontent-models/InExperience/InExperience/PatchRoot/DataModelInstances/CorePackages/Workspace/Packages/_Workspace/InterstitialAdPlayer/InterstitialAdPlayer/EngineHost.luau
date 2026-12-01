local parent = script.Parent

local AdSession = require(parent.AdSession)
require(parent.types)

return {
	createEngineHost = function(data)
		local v = nil

		local v2 = true
		local v3 = nil
		data.visibilityChanged.Event:Connect(function(flag: boolean)
			v2 = flag

			if v3 then
				v3(flag)
			end
		end)

		return {
			config = data.ad,
			userId = data.userId,
			experience = data.experience,
			reportResult = function(p)
				v = p

				if p == AdSession.Result.Cancelled then
					data.finished:Fire(p)
				end
			end,
			reportReadyToEnter = function()
				data.finished:Fire(v)
			end,
			requestScreenOrientation = function(p)
				if data.screenOrientationRequested then
					data.screenOrientationRequested:Fire(p)
				end
			end,
			subscribeVisibility = function(callback)
				v3 = callback

				if not v2 then
					callback(false)
				end

				return function()
					if v3 == callback then
						v3 = nil
					end
				end
			end
		}
	end
}
