local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Signals")

local function useFocusSignal(p2)
	local v5 = React.useState(function()
		local signal, v6 = Signals.createSignal(p2 ~= false)
		return { get = signal, set = v6 }
	end)

	React.useEffect(function()
		v5.set(p2 ~= false)
	end, { p2, v5 })
	return v5.get
end

return useFocusSignal
