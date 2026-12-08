local parent = script:FindFirstAncestor("AppAttention").Parent
local Signals = require(parent.Signals)

local function observeAway(callback, p)
	local v = callback(false)
	return Signals.createEffect(function(p2)
		local v2 = callback(p2)

		if v2 == v then
			return
		end

		v = v2

		if v2 then
			p.onLeave()
		else
			p.onReturn()
		end
	end)
end

return observeAway
