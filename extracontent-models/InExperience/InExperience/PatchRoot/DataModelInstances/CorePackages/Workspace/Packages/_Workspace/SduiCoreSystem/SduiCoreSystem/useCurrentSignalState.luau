local parent = script:FindFirstAncestor("SduiCoreSystem").Parent

local React = require(parent.React)
local Signals = require(parent.Signals)

local function useCurrentSignalState(current)
	local state, setState = React.useState(function()
		return current(false)
	end)

	local ref = React.useRef(current)

	React.useLayoutEffect(function()
		ref.current = current
		setState(current(false))
		return Signals.createEffect(function(p)
			setState(current(p))
		end)
	end, { current })

	if ref.current == current then
		return state
	end

	return current(false)
end

return useCurrentSignalState
