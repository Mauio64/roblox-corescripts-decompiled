local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiCoreSystem/React")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/SduiCoreSystem/Signals")

local function useCurrentSignalState(current)
	local state, setState = React.useState(function()
		return current(false)
	end)

	local ref = React.useRef(current)

	React.useLayoutEffect(function()
		ref.current = current
		setState(current(false))
		return Signals.createEffect(function(p2)
			setState(current(p2))
		end)
	end, { current })

	if ref.current == current then
		return state
	end

	return current(false)
end

return useCurrentSignalState
