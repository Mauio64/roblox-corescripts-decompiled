local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/React")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/Groups/Signals")

local function useFocusReturn(current)
	local ref = React.useRef(current)

	local v5 = React.useState(function()
		local signal, v6 = Signals.createSignal(0)
		return { get = signal, set = v6 }
	end)

	React.useEffect(function()
		if current == true and ref.current == false then
			v5.set(v5.get(false) + 1)
		end

		ref.current = current
	end, { current, v5 })
	return v5.get
end

return useFocusReturn
