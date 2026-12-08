local RunService = game:GetService("RunService")

local module = require("@luauforge/bundled/dPk")

local defineFastInt = game:DefineFastInt("AXPreloadModulesFramesBetweenPieces", 2)

local v5 = {
	function()
		require("@luauforge/deferred/hbr")
	end,
	function()
		require("@luauforge/deferred/fRE")
	end,
	function()
		require("@luauforge/bundled/hkB")
	end,
	function()
		require("@luauforge/bundled/hfJ")
	end,
	function()
		require("@luauforge/bundled/hxM")
	end,
	function()
		require("@luauforge/bundled/hrh")
	end,
	function()
		require("@luauforge/bundled/hrg")
	end,
	function()
		require("@luauforge/bundled/hau")
	end,
	function()
		require("@luauforge/deferred/hqj")
	end
}

local function preloadAvatarExperienceModules(duration)
	local flag = false

	task.delay(duration, function()
		for k, callback in v5 do
			if flag then
				break
			end

			if pcall(callback) then
				for i = 1, defineFastInt do
					RunService.Heartbeat:Wait()
				end
			else
				module("Avatar Experience preload stopped")
				break
			end
		end
	end)

	return function()
		flag = true
	end
end

return preloadAvatarExperienceModules
