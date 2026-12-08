local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/AppAttention/Signals")

local function observeAway(callback, p2)
	local v5 = callback(false)
	return Signals.createEffect(function(p3)
		local v6 = callback(p3)

		if v6 == v5 then
			return
		end

		v5 = v6

		if v6 then
			p2.onLeave()
		else
			p2.onReturn()
		end
	end)
end

return observeAway
