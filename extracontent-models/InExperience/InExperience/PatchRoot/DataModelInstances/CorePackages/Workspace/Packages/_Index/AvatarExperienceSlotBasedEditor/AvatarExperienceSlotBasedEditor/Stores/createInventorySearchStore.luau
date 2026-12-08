local parent = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent

local Signals = require(parent.Signals)

local function createInventorySearchStore(callback)
	local signal, v = Signals.createSignal("")
	return {
		getQuery = signal,
		getIsSearchActive = Signals.createComputed(function(p): boolean
			return signal(p) ~= ""
		end),
		setQuery = function(p: string)
			if callback and p ~= signal(false) then
				callback()
			end

			v(p)
		end,
		clearQuery = function()
			if callback and signal(false) ~= "" then
				callback()
			end

			v("")
		end
	}
end

return createInventorySearchStore
