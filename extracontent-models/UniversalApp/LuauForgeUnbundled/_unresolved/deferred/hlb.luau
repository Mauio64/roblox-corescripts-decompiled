local CorePackages = game:GetService("CorePackages")
local RunService = game:GetService("RunService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")

local Signals = require(CorePackages.Packages.Signals)
local Responsive = require("@game/CorePackages/Workspace/Packages/Responsive")
require("@game/CorePackages/Workspace/Packages/AvatarExperienceCatalog")

return {
	getInputMode = function()
		return Responsive.GetInputModeStore(false).getLastInputType(false) or "Pointer"
	end,
	isReducedMotion = function()
		return UserGameSettings.ReducedMotion
	end,
	connect = function(callback, p2)
		local heartbeatConnection = nil
		local function disconnectHeartbeat()
			if heartbeatConnection then
				heartbeatConnection:Disconnect()
				heartbeatConnection = nil
			end
		end
		local effect = Signals.createEffect(function(p3)
			local v5 = Responsive.GetInputModeStore(false).getLastInputType(p3) == "Touch"

			if v5 and heartbeatConnection == nil then
				local total = 0
				heartbeatConnection = RunService.Heartbeat:Connect(function(dt)
					total += dt

					if p2 <= total then
						total = 0
						callback()
					end
				end)
			elseif not v5 and heartbeatConnection then
				heartbeatConnection:Disconnect()
				heartbeatConnection = nil
			end

			callback()
		end)
		return function()
			if heartbeatConnection then
				heartbeatConnection:Disconnect()
				heartbeatConnection = nil
			end

			effect()
		end
	end
}
