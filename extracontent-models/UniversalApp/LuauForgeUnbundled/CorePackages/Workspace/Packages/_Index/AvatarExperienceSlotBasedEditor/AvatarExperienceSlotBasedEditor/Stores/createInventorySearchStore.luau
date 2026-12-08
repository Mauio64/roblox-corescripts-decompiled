local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSlotBasedEditor/Signals")

local function createInventorySearchStore(callback)
	local signal, v5 = Signals.createSignal("")
	return {
		getQuery = signal,
		getIsSearchActive = Signals.createComputed(function(p2): boolean
			return signal(p2) ~= ""
		end),
		setQuery = function(p2)
			if callback and p2 ~= signal(false) then
				callback()
			end

			v5(p2)
		end,
		clearQuery = function()
			if callback and signal(false) ~= "" then
				callback()
			end

			v5("")
		end
	}
end

return createInventorySearchStore
