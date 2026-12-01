local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/IAPExperience/Signals")

local signal, v5 = Signals.createSignal(nil)
local signal2, v6 = Signals.createSignal(false)

return {
	setTrigger = function(p2)
		v5(p2)
	end,
	setActive = function(p2)
		v6(p2)
	end,
	reset = function()
		v5(nil)
		v6(false)
	end,
	isOpen = function()
		return signal2(false)
	end,
	ownsInput = function(instance)
		if signal2(false) then
			return true
		end

		local v7 = signal(false)

		if v7 == nil or instance == nil then
			return false
		end

		return instance == v7 or instance:IsDescendantOf(v7)
	end
}
